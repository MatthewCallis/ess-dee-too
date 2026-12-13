; Generated bank 00D.

org $CD0000

; som.md ROM Map 0D0000-0D0005: Maps / Comparative Map ID for Changing Bank / バンク変更用 マップID比較; [2
; bytes * 3]
dataStructs MapBankThresholds
  ; First layout ID backed by bank $CE.
  [0] = { first_map_in_next_bank = $00A3 }
  ; First layout ID backed by bank $CF.
  [1] = { first_map_in_next_bank = $0206 }
  ; First layout ID backed by bank $CC. Layout ID zero aliases this word and points into the CD
  ; layout directory at $CD0300.
  [2] = { first_map_in_next_bank = $0300 }
endDataStructs

; som.md ROM Map 0D0006-0D0803: Maps / Map Offset / マップオフセット; [2 bytes * 1023]
dataStructs MapLayoutOffsets
  ; 16x14-metatile layout at $CD0804. Landing transition BG1 origin (0,0) and layout $001. Used by 2
  ; typed room placements.
  [1] = { offset = (RoomMapPiece001Opening & $FFFF) }
  ; 24x20-metatile layout at $CD080B. Opening bridge and waterfall BG1 origin (0,0) and layout $002.
  ; Used by 2 typed room placements.
  [2] = { offset = (MapPiece0002Opening & $FFFF) }
  ; 2x4-metatile layout at $CD085C. Opening bridge and waterfall BG2 layout $003 at metatile (3,0).
  ; Used by 25 typed room placements.
  [3] = { offset = (MapPiece0003Opening & $FFFF) }
  ; 20x58-metatile layout at $CD0864. Sword clearing BG1 layout $004 at metatile (36,14). Used by 2
  ; typed room placements.
  [4] = { offset = (MapPiece0004Opening & $FFFF) }
  ; 20x58-metatile layout at $CD0AB7. Sword clearing BG2 layout $005 at metatile (36,14). Used by 2
  ; typed room placements.
  [5] = { offset = (MapPiece0005Opening & $FFFF) }
  ; 2x2-metatile layout at $CD0C92. Sword clearing BG1 layout $006 at metatile (47,50). Used by 2
  ; typed room placements.
  [6] = { offset = (MapPiece0006Opening & $FFFF) }
  ; 56x82-metatile layout at $CD0C97. Sword clearing BG1 origin (0,0) and layout $007.
  [7] = { offset = (MapPiece0007Opening & $FFFF) }
  ; 56x82-metatile layout at $CD11BF. Sword clearing BG2 origin (0,0) and layout $008.
  [8] = { offset = (MapPiece0008Opening & $FFFF) }
  ; 64x72-metatile layout at $CD15F9. First Rabite room BG1 origin (0,0) and layout $009.
  [9] = { offset = (MapPiece0009Potos & $FFFF) }
  ; 64x72-metatile layout at $CD1A9F. First Rabite room BG2 origin (0,0) and layout $00A.
  [10] = { offset = (MapPiece000APotos & $FFFF) }
  ; 40x48-metatile layout at $CD1DF6. A header flag enables motif definitions. Sign room BG1 origin
  ; (0,0) and layout $00B.
  [11] = { offset = (MapPiece000BPotos & $FFFF) }
  ; 40x48-metatile layout at $CD217B. Sign room BG2 origin (0,0) and layout $00C.
  [12] = { offset = (MapPiece000CPotos & $FFFF) }
  ; 3x2-metatile layout at $CD23D2. Potos village BG1 layout $00D at metatile (29,28).
  [13] = { offset = (MapPiece000DPotosPit & $FFFF) }
  ; 52x52-metatile layout at $CD23D6. Potos village BG1 origin (0,0) and layout $00E.
  [14] = { offset = (MapPiece000EPotos & $FFFF) }
  ; 52x52-metatile layout at $CD2712. Potos village BG2 origin (0,0) and layout $00F.
  [15] = { offset = (MapPiece000FPotos & $FFFF) }
  ; 64x40-metatile layout at $CD2AC8. Potos shared interior BG1 origin (0,0) and layout $010. Used
  ; by 3 typed room placements.
  [16] = { offset = (MapPiece0010Potos & $FFFF) }
  ; 64x40-metatile layout at $CD2C23. Potos shared interior BG2 origin (0,0) and layout $011. Used
  ; by 3 typed room placements.
  [17] = { offset = (MapPiece0011Potos & $FFFF) }
  ; 32x24-metatile layout at $CD2E81. Potos inn BG1 origin (0,0) and layout $012. Used by 7 typed
  ; room placements.
  [18] = { offset = (MapPiece0012Potos & $FFFF) }
  ; 32x24-metatile layout at $CD2EF7. Potos inn BG2 origin (0,0) and layout $013. Used by 7 typed
  ; room placements.
  [19] = { offset = (MapPiece0013Potos & $FFFF) }
  ; 30x30-metatile layout at $CD2FAC. Mantis Ant pit BG1 origin (0,0) and layout $014.
  [20] = { offset = (MapPiece0014PotosPit & $FFFF) }
  ; 30x30-metatile layout at $CD3154. Mantis Ant pit BG2 origin (0,0) and layout $015.
  [21] = { offset = (MapPiece0015PotosPit & $FFFF) }
  ; 70x116-metatile layout at $CD3182. Potos south route BG1 origin (0,0) and layout $016.
  [22] = { offset = (MapPiece0016Potos & $FFFF) }
  ; 70x116-metatile layout at $CD3CDA. Potos south route BG2 origin (0,0) and layout $017.
  [23] = { offset = (MapPiece0017Potos & $FFFF) }
  ; 48x44-metatile layout at $CD4949. Water Palace cannon clearing BG1 origin (0,0) and layout $018.
  [24] = { offset = (RoomMapPiece018 & $FFFF) }
  ; 48x44-metatile layout at $CD4AAF. Water Palace cannon clearing BG2 origin (0,0) and layout $019.
  [25] = { offset = (RoomMapPiece019 & $FFFF) }
  ; 24x24-metatile layout at $CD4C15. Potos cannon clearing BG1 origin (0,0) and layout $01A. Used
  ; by 7 typed room placements.
  [26] = { offset = (MapPiece001APotos & $FFFF) }
  ; 24x24-metatile layout at $CD4CFA. Potos cannon clearing BG2 origin (0,0) and layout $01B. Used
  ; by 7 typed room placements.
  [27] = { offset = (MapPiece001BPotos & $FFFF) }
  ; 48x40-metatile layout at $CD4D46. Neko's house exterior BG1 origin (0,0) and layout $01C.
  [28] = { offset = (RoomMapPiece01C & $FFFF) }
  ; 48x40-metatile layout at $CD4ED7. Neko's house exterior BG2 origin (0,0) and layout $01D.
  [29] = { offset = (RoomMapPiece01D & $FFFF) }
  ; 26x28-metatile layout at $CD50EB. A header flag enables motif definitions. Goblin rescue camp
  ; BG1 origin (0,0) and layout $01E.
  [30] = { offset = (RoomMapPiece01E & $FFFF) }
  ; 26x28-metatile layout at $CD5204. A header flag enables motif definitions. Goblin rescue camp
  ; BG2 origin (0,0) and layout $01F.
  [31] = { offset = (RoomMapPiece01F & $FFFF) }
  ; 4x5-metatile layout at $CD52E3.
  [32] = { offset = (RoomMapPiece020 & $FFFF) }
  ; 3x6-metatile layout at $CD52F4. Water Palace seed chamber after Jabberwocky BG1 layout $021 at
  ; metatile (15,48). Used by 3 typed room placements.
  [33] = { offset = (RoomMapPiece021 & $FFFF) }
  ; 3x6-metatile layout at $CD5301. Water Palace seed chamber after Jabberwocky BG1 layout $022 at
  ; metatile (12,26). Used by 6 typed room placements.
  [34] = { offset = (RoomMapPiece022 & $FFFF) }
  ; 28x32-metatile layout at $CD530E. A header flag enables motif definitions. Water Palace corridor
  ; BG1 origin (0,0) and layout $023. Used by 2 typed room placements.
  [35] = { offset = (RoomMapPiece023 & $FFFF) }
  ; 28x32-metatile layout at $CD53CB. Water Palace corridor BG2 origin (0,0) and layout $024. Used
  ; by 2 typed room placements.
  [36] = { offset = (RoomMapPiece024 & $FFFF) }
  ; 40x72-metatile layout at $CD5465. A header flag enables motif definitions. Water Palace seed
  ; chamber after Jabberwocky BG1 origin (0,0) and layout $025. Used by 3 typed room placements.
  [37] = { offset = (RoomMapPiece025WaterPalace & $FFFF) }
  ; 40x72-metatile layout at $CD56E6. Water Palace seed chamber after Jabberwocky BG2 origin (0,0)
  ; and layout $026. Used by 3 typed room placements.
  [38] = { offset = (RoomMapPiece026 & $FFFF) }
  ; 28x40-metatile layout at $CD59AD.
  [39] = { offset = (RoomMapPiece027 & $FFFF) }
  ; 28x40-metatile layout at $CD5ADF.
  [40] = { offset = (RoomMapPiece028 & $FFFF) }
  ; 60x64-metatile layout at $CD5B6B. Water Palace exterior BG1 origin (0,0) and layout $029.
  [41] = { offset = (RoomMapPiece029 & $FFFF) }
  ; 60x64-metatile layout at $CD5E97. Water Palace exterior BG2 origin (0,0) and layout $02A.
  [42] = { offset = (RoomMapPiece02A & $FFFF) }
  ; 2x2-metatile layout at $CD618C.
  [43] = { offset = (RoomMapPiece02B & $FFFF) }
  ; 2x3-metatile layout at $CD6192. Undine cave - Iffish room BG1 layout $02C at metatile (10,7).
  ; Used by 5 typed room placements.
  [44] = { offset = (MapPiece44 & $FFFF) }
  ; 2x3-metatile layout at $CD619A. Undine cave - Iffish room BG2 layout $02D at metatile (10,7).
  [45] = { offset = (MapPiece45 & $FFFF) }
  ; 30x30-metatile layout at $CD61A2. Magic Rope cave BG1 origin (0,0) and layout $02E. Used by 2
  ; typed room placements.
  [46] = { offset = (MapPiece002ERopeLayer1 & $FFFF) }
  ; 30x30-metatile layout at $CD627F. Magic Rope cave BG2 origin (0,0) and layout $02F. Used by 2
  ; typed room placements.
  [47] = { offset = (MapPiece002FRopeLayer2 & $FFFF) }
  ; 2x3-metatile layout at $CD62D4. Waterfall cave Tonpole encounter room BG1 layout $030 at
  ; metatile (22,5).
  [48] = { offset = (RoomMapPiece030 & $FFFF) }
  ; 3x3-metatile layout at $CD62DC.
  [49] = { offset = (RoomMapPiece031 & $FFFF) }
  ; 40x40-metatile layout at $CD62E6. Waterfall cave Tonpole encounter room BG1 origin (0,0) and
  ; layout $032.
  [50] = { offset = (RoomMapPiece032 & $FFFF) }
  ; 40x40-metatile layout at $CD63E4. Waterfall cave Tonpole encounter room BG2 origin (0,0) and
  ; layout $033.
  [51] = { offset = (RoomMapPiece033 & $FFFF) }
  ; 40x50-metatile layout at $CD643F. Undine chamber BG1 origin (0,0) and layout $034.
  [52] = { offset = (UndineMapPiece34 & $FFFF) }
  ; 40x50-metatile layout at $CD65A5. Undine chamber BG2 origin (0,0) and layout $035.
  [53] = { offset = (UndineMapPiece35 & $FFFF) }
  ; 64x72-metatile layout at $CD667E. Pandora town BG1 origin (0,0) and layout $036.
  [54] = { offset = (RoomMapPiece036 & $FFFF) }
  ; 64x72-metatile layout at $CD6C7E. Pandora town BG2 origin (0,0) and layout $037.
  [55] = { offset = (RoomMapPiece037 & $FFFF) }
  ; 56x24-metatile layout at $CD72FC. Girl's house BG1 origin (0,0) and layout $038.
  [56] = { offset = (RoomMapPiece038 & $FFFF) }
  ; 56x24-metatile layout at $CD73B1. Girl's house BG2 origin (0,0) and layout $039.
  [57] = { offset = (RoomMapPiece039 & $FFFF) }
  ; 80x92-metatile layout at $CD74F7. Pandora shared house and shop interiors BG1 origin (0,0) and
  ; layout $03A. Used by 2 typed room placements.
  [58] = { offset = (RoomMapPiece03A & $FFFF) }
  ; 80x92-metatile layout at $CD7708. Pandora shared house and shop interiors BG2 origin (0,0) and
  ; layout $03B. Used by 2 typed room placements.
  [59] = { offset = (RoomMapPiece03B & $FFFF) }
  ; 48x56-metatile layout at $CD7AE7. Pandora castle approach BG1 origin (0,0) and layout $03C.
  [60] = { offset = (RoomMapPiece03C & $FFFF) }
  ; 48x56-metatile layout at $CD7E8B. Pandora castle approach BG2 origin (0,0) and layout $03D.
  [61] = { offset = (RoomMapPiece03D & $FFFF) }
  ; 87x48-metatile layout at $CD80B4. Pandora castle corridors BG1 origin (0,0) and layout $03E.
  ; Used by 2 typed room placements.
  [62] = { offset = (RoomMapPiece03E & $FFFF) }
  ; 87x48-metatile layout at $CD839F. Pandora castle corridors BG2 origin (0,0) and layout $03F.
  ; Used by 2 typed room placements.
  [63] = { offset = (RoomMapPiece03F & $FFFF) }
  ; 43x35-metatile layout at $CD852F. Pandora castle entrance hall BG1 origin (0,0) and layout $040.
  [64] = { offset = (RoomMapPiece040 & $FFFF) }
  ; 43x35-metatile layout at $CD86E9. Pandora castle entrance hall BG2 origin (0,0) and layout $041.
  [65] = { offset = (RoomMapPiece041 & $FFFF) }
  ; 19x25-metatile layout at $CD87A2. Pandora castle side chamber BG1 origin (0,0) and layout $042.
  [66] = { offset = (RoomMapPiece042 & $FFFF) }
  ; 19x25-metatile layout at $CD8802. Pandora castle side chamber BG2 origin (0,0) and layout $043.
  [67] = { offset = (RoomMapPiece043 & $FFFF) }
  ; 24x31-metatile layout at $CD8832. Pandora castle noble quarters BG1 origin (0,0) and layout
  ; $044. Used by 2 typed room placements.
  [68] = { offset = (RoomMapPiece044 & $FFFF) }
  ; 24x31-metatile layout at $CD88C1. Pandora castle noble quarters BG2 origin (0,0) and layout
  ; $045. Used by 2 typed room placements.
  [69] = { offset = (RoomMapPiece045 & $FFFF) }
  ; 4x12-metatile layout at $CD8922. Pandora castle noble quarters BG1 layout $046 at metatile
  ; (2,3).
  [70] = { offset = (RoomMapPiece046 & $FFFF) }
  ; 4x12-metatile layout at $CD8947. Pandora castle noble quarters BG2 layout $047 at metatile
  ; (2,3).
  [71] = { offset = (RoomMapPiece047 & $FFFF) }
  ; 3x2-metatile layout at $CD8956. Pandora castle corridors BG1 layout $048 at metatile (32,12).
  ; Used by 2 typed room placements.
  [72] = { offset = (RoomMapPiece048 & $FFFF) }
  ; 96x104-metatile layout at $CD895A. Pandora-Gaia Navel route BG1 origin (0,0) and layout $049.
  [73] = { offset = (RoomMapPiece049 & $FFFF) }
  ; 96x104-metatile layout at $CD9308. Pandora-Gaia Navel route BG2 origin (0,0) and layout $04A.
  [74] = { offset = (RoomMapPiece04A & $FFFF) }
  ; 96x96-metatile layout at $CD9DE3. Gaia Navel exterior BG1 origin (0,0) and layout $04B.
  [75] = { offset = (MapPiece004B & $FFFF) }
  ; 96x96-metatile layout at $CDACD9. Gaia Navel exterior BG2 origin (0,0) and layout $04C.
  [76] = { offset = (MapPiece004C & $FFFF) }
  ; 40x48-metatile layout at $CDB5CF. Kippo Village BG1 origin (0,0) and layout $04D.
  [77] = { offset = (RoomMapPiece04D & $FFFF) }
  ; 40x48-metatile layout at $CDB849. Kippo Village BG2 origin (0,0) and layout $04E.
  [78] = { offset = (RoomMapPiece04E & $FFFF) }
  ; 64x48-metatile layout at $CDBAE0. Post boss village route, room 014F BG1 layout $04F at metatile
  ; (32,48). Used by 2 typed room placements.
  [79] = { offset = (RoomMapPiece04F & $FFFF) }
  ; 64x48-metatile layout at $CDBC1E. Post boss village route, room 014F BG2 layout $050 at metatile
  ; (32,48). Used by 2 typed room placements.
  [80] = { offset = (RoomMapPiece050 & $FFFF) }
  ; 4x3-metatile layout at $CDBE28. Sleeping goblins cave BG1 layout $051 at metatile (42,62). Used
  ; by 2 typed room placements.
  [81] = { offset = (MapPiece0051Goblin & $FFFF) }
  ; 50x80-metatile layout at $CDBE36. Sleeping goblins cave BG1 origin (0,0) and layout $052. Used
  ; by 2 typed room placements.
  [82] = { offset = (MapPiece0052Goblin & $FFFF) }
  ; 50x80-metatile layout at $CDC27B. Sleeping goblins cave BG2 origin (0,0) and layout $053. Used
  ; by 2 typed room placements.
  [83] = { offset = (MapPiece0053Goblin & $FFFF) }
  ; 40x95-metatile layout at $CDC320. Gaia Navel chest and switch BG1 origin (0,0) and layout $054.
  [84] = { offset = (RoomMapPiece054 & $FFFF) }
  ; 40x95-metatile layout at $CDC832. Gaia Navel chest and switch BG2 origin (0,0) and layout $055.
  [85] = { offset = (RoomMapPiece055 & $FFFF) }
  ; 23x12-metatile layout at $CDC8B5. Gaia Navel chest and switch BG1 layout $056 at metatile
  ; (13,51).
  [86] = { offset = (RoomMapPiece056 & $FFFF) }
  ; 23x12-metatile layout at $CDC979. Gaia Navel chest and switch BG2 layout $057 at metatile
  ; (13,51).
  [87] = { offset = (RoomMapPiece057 & $FFFF) }
  ; 2x3-metatile layout at $CDC9C8. Gaia Navel chest and switch BG1 layout $058 at metatile (8,64).
  ; Used by 7 typed room placements.
  [88] = { offset = (MapPiece0058 & $FFFF) }
  ; 4x5-metatile layout at $CDC9D0. Gaia Navel chest and switch BG1 layout $059 at metatile (20,44).
  [89] = { offset = (RoomMapPiece059 & $FFFF) }
  ; 7x6-metatile layout at $CDC9E6. Gaia Navel chest and switch BG2 layout $05A at metatile (19,39).
  [90] = { offset = (RoomMapPiece05A & $FFFF) }
  ; 3x6-metatile layout at $CDC9EE. Gaia Navel bomb chest and switch BG1 layout $05B at metatile
  ; (44,32).
  [91] = { offset = (RoomMapPiece05B & $FFFF) }
  ; 3x6-metatile layout at $CDC9FE. Gaia Navel bomb chest and switch BG1 layout $05C at metatile
  ; (44,32).
  [92] = { offset = (RoomMapPiece05C & $FFFF) }
  ; 3x6-metatile layout at $CDCA10. Gaia Navel bomb chest and switch BG1 layout $05D at metatile
  ; (44,32).
  [93] = { offset = (RoomMapPiece05D & $FFFF) }
  ; 60x100-metatile layout at $CDCA23. Gaia Navel bomb chest and switch BG1 origin (0,0) and layout
  ; $05E.
  [94] = { offset = (RoomMapPiece05E & $FFFF) }
  ; 60x100-metatile layout at $CDCF16. Gaia Navel bomb chest and switch BG2 origin (0,0) and layout
  ; $05F.
  [95] = { offset = (RoomMapPiece05F & $FFFF) }
  ; 3x6-metatile layout at $CDD026. Dwarf village BG1 layout $060 at metatile (23,62).
  [96] = { offset = (MapPiece0060 & $FFFF) }
  ; 3x2-metatile layout at $CDD032. Mandala-6 route, room 0012 BG1 layout $061 at metatile (14,12).
  [97] = { offset = (RoomMapPiece061 & $FFFF) }
  ; 3x2-metatile layout at $CDD03A. Mandala-6 route, room 0012 BG1 layout $062 at metatile (14,12).
  [98] = { offset = (RoomMapPiece062 & $FFFF) }
  ; 3x2-metatile layout at $CDD041. Watts forge BG1 layout $063 at metatile (19,10). Used by 2 typed
  ; room placements.
  [99] = { offset = (MapPiece0063 & $FFFF) }
  ; 3x5-metatile layout at $CDD045.
  [100] = { offset = (RoomMapPiece064 & $FFFF) }
  ; 3x6-metatile layout at $CDD051.
  [101] = { offset = (RoomMapPiece065 & $FFFF) }
  ; 50x80-metatile layout at $CDD05A. Dwarf village BG1 origin (0,0) and layout $066. Used by 2
  ; typed room placements.
  [102] = { offset = (MapPiece0066 & $FFFF) }
  ; 50x80-metatile layout at $CDD533. Dwarf village BG2 origin (0,0) and layout $067. Used by 2
  ; typed room placements.
  [103] = { offset = (MapPiece0067 & $FFFF) }
  ; 20x30-metatile layout at $CDD5BD. Watts shortcut staircase BG1 origin (0,0) and layout $068.
  [104] = { offset = (MapPiece0068 & $FFFF) }
  ; 22x13-metatile layout at $CDD62C.
  [105] = { offset = (MapPiece006A & $FFFF) }
  ; 22x13-metatile layout at $CDD62C. Tropicallo arena BG1 layout $06A at metatile (14,32).
  [106] = { offset = (MapPiece006A & $FFFF) }
  ; 2x7-metatile layout at $CDD6E3. Gnome dungeon - bridge room BG1 layout $06B at metatile (40,9).
  ; Used by 10 typed room placements.
  [107] = { offset = (MapPiece006B & $FFFF) }
  ; 40x40-metatile layout at $CDD6F2. Dwarf inn BG1 origin (0,0) and layout $06C.
  [108] = { offset = (MapPiece006C & $FFFF) }
  ; 40x40-metatile layout at $CDD868. Dwarf inn BG2 origin (0,0) and layout $06D.
  [109] = { offset = (MapPiece006D & $FFFF) }
  ; 30x30-metatile layout at $CDD8B3. Dwarf shop BG1 origin (0,0) and layout $06E.
  [110] = { offset = (MapPiece006E & $FFFF) }
  ; 30x30-metatile layout at $CDD937. Dwarf shop BG2 origin (0,0) and layout $06F.
  [111] = { offset = (MapPiece006F & $FFFF) }
  ; 40x30-metatile layout at $CDD97E. Watts forge BG1 origin (0,0) and layout $070.
  [112] = { offset = (MapPiece0070 & $FFFF) }
  ; 40x30-metatile layout at $CDDA71. Watts forge BG2 origin (0,0) and layout $071.
  [113] = { offset = (MapPiece0071 & $FFFF) }
  ; 2x4-metatile layout at $CDDAB8.
  [114] = { offset = (RoomMapPiece072 & $FFFF) }
  ; 7x3-metatile layout at $CDDAC2.
  [115] = { offset = (RoomMapPiece073 & $FFFF) }
  ; 32x30-metatile layout at $CDDAD2. Sprite show back room BG1 origin (0,0) and layout $074.
  [116] = { offset = (MapPiece0074 & $FFFF) }
  ; 32x30-metatile layout at $CDDBC9. Sprite show back room BG2 origin (0,0) and layout $075.
  [117] = { offset = (MapPiece0075 & $FFFF) }
  ; 2x3-metatile layout at $CDDC2D.
  [118] = { offset = (RoomMapPiece076 & $FFFF) }
  ; 30x30-metatile layout at $CDDC33. Sprite showroom BG1 origin (0,0) and layout $077.
  [119] = { offset = (MapPiece0077 & $FFFF) }
  ; 30x30-metatile layout at $CDDCFD. Sprite showroom BG2 origin (0,0) and layout $078.
  [120] = { offset = (MapPiece0078 & $FFFF) }
  ; 40x40-metatile layout at $CDDD2C. Sprite show entrance BG1 origin (0,0) and layout $079. Used by
  ; 2 typed room placements.
  [121] = { offset = (MapPiece0079 & $FFFF) }
  ; 11x8-metatile layout at $CDDEF7. Gnome dungeon - entrance orb room BG1 layout $07A at metatile
  ; (6,8).
  [122] = { offset = (MapPiece007A & $FFFF) }
  ; 11x8-metatile layout at $CDDF26. Gnome dungeon - entrance orb room BG2 layout $07B at metatile
  ; (6,8).
  [123] = { offset = (MapPiece007B & $FFFF) }
  ; 30x30-metatile layout at $CDDF4C. Gnome dungeon - entrance orb room BG1 origin (0,0) and layout
  ; $07C.
  [124] = { offset = (MapPiece007C & $FFFF) }
  ; 30x30-metatile layout at $CDE037. Gnome dungeon - entrance orb room BG2 origin (0,0) and layout
  ; $07D. Used by 2 typed room placements.
  [125] = { offset = (MapPiece007D & $FFFF) }
  ; 48x48-metatile layout at $CDE058. Gnome dungeon - two-switch room BG1 origin (0,0) and layout
  ; $07E.
  [126] = { offset = (MapPiece007E & $FFFF) }
  ; 48x48-metatile layout at $CDE306. Gnome dungeon - two-switch room BG2 origin (0,0) and layout
  ; $07F.
  [127] = { offset = (MapPiece007F & $FFFF) }
  ; 48x48-metatile layout at $CDE51B. Gnome dungeon - bridge room BG1 origin (0,0) and layout $080.
  [128] = { offset = (MapPiece0080 & $FFFF) }
  ; 48x48-metatile layout at $CDE7F2. Gnome dungeon - bridge room BG2 origin (0,0) and layout $081.
  [129] = { offset = (MapPiece0081 & $FFFF) }
  ; 32x52-metatile layout at $CDE9C7. Gnome dungeon - boss approach BG1 origin (0,0) and layout
  ; $082. Used by 3 typed room placements.
  [130] = { offset = (RoomMapPiece082 & $FFFF) }
  ; 32x52-metatile layout at $CDEB08. Gnome dungeon - boss approach BG2 origin (0,0) and layout
  ; $083. Used by 2 typed room placements.
  [131] = { offset = (RoomMapPiece083 & $FFFF) }
  ; 4x3-metatile layout at $CDEC1B. Gnome dungeon - two-switch room BG1 layout $084 at metatile
  ; (22,24). Used by 6 typed room placements.
  [132] = { offset = (MapPiece0084 & $FFFF) }
  ; 2x6-metatile layout at $CDEC29. Gnome dungeon - two-switch room BG1 layout $085 at metatile
  ; (36,22). Used by 30 typed room placements.
  [133] = { offset = (MapPiece0085 & $FFFF) }
  ; 4x3-metatile layout at $CDEC32. Gnome dungeon - two-switch room BG1 layout $086 at metatile
  ; (22,38). Used by 5 typed room placements.
  [134] = { offset = (MapPiece0086 & $FFFF) }
  ; 2x3-metatile layout at $CDEC40. Gnome dungeon - lava room BG1 layout $087 at metatile (40,7).
  ; Used by 2 typed room placements.
  [135] = { offset = (RoomMapPiece087 & $FFFF) }
  ; 4x6-metatile layout at $CDEC48. Gnome dungeon - bridge room BG1 layout $088 at metatile (37,32).
  [136] = { offset = (MapPiece0088 & $FFFF) }
  ; 64x64-metatile layout at $CDEC5C. Pandora ruins side rooms BG1 layout $089 at metatile (0,0).
  ; Used by 2 typed room placements.
  [137] = { offset = (RoomMapPiece089 & $FFFF) }
  ; 3x8-metatile layout at $CDEC9F. Gnome dungeon - Fire Gigas arena BG1 layout $08A at metatile
  ; (14,6).
  [138] = { offset = (RoomMapPiece08A & $FFFF) }
  ; 3x8-metatile layout at $CDECAD. Gnome dungeon - Fire Gigas arena BG2 layout $08B at metatile
  ; (14,6).
  [139] = { offset = (RoomMapPiece08B & $FFFF) }
  ; 2x2-metatile layout at $CDECC1. Gaia Navel chest and switch BG2 layout $08C at metatile (14,4).
  ; Used by 2 typed room placements.
  [140] = { offset = (RoomMapPiece08C & $FFFF) }
  ; 40x50-metatile layout at $CDECC6. Scorpion ship entrance BG1 origin (0,0) and layout $08D.
  [141] = { offset = (RoomMapPiece08D & $FFFF) }
  ; 40x50-metatile layout at $CDEE28. Scorpion ship entrance BG2 origin (0,0) and layout $08E.
  [142] = { offset = (RoomMapPiece08E & $FFFF) }
  ; 40x40-metatile layout at $CDEE63. Scorpion ship chest chamber BG1 origin (0,0) and layout $08F.
  ; Used by 2 typed room placements.
  [143] = { offset = (RoomMapPiece08F & $FFFF) }
  ; 40x40-metatile layout at $CDEF9C. Scorpion ship chest chamber BG2 origin (0,0) and layout $090.
  ; Used by 2 typed room placements.
  [144] = { offset = (RoomMapPiece090 & $FFFF) }
  ; 40x40-metatile layout at $CDEFCB.
  [145] = { offset = (RoomMapPiece091 & $FFFF) }
  ; 40x40-metatile layout at $CDF149.
  [146] = { offset = (RoomMapPiece092 & $FFFF) }
  ; 12x4-metatile layout at $CDF176.
  [147] = { offset = (RoomMapPiece093 & $FFFF) }
  ; 12x4-metatile layout at $CDF19C.
  [148] = { offset = (RoomMapPiece094 & $FFFF) }
  ; 12x4-metatile layout at $CDF1C0.
  [149] = { offset = (RoomMapPiece095 & $FFFF) }
  ; 14x11-metatile layout at $CDF1DF. Scorpion army chamber BG1 layout $096 at metatile (12,18).
  [150] = { offset = (RoomMapPiece096 & $FFFF) }
  ; 4x3-metatile layout at $CDF209. Scorpion army chamber BG1 layout $097 at metatile (17,29).
  [151] = { offset = (RoomMapPiece097 & $FFFF) }
  ; 32x54-metatile layout at $CDF217.
  [152] = { offset = (MapPiece0098WoodsCDF217 & $FFFF) }
  ; 32x54-metatile layout at $CDF47E.
  [153] = { offset = (MapPiece0099WoodsCDF47E & $FFFF) }
  ; 5x8-metatile layout at $CDF681.
  [154] = { offset = (MapPiece009AWoodsCDF681 & $FFFF) }
  ; 5x8-metatile layout at $CDF6A5.
  [155] = { offset = (MapPiece009BWoodsCDF6A5 & $FFFF) }
  ; 5x8-metatile layout at $CDF6CB.
  [156] = { offset = (MapPiece009CWoodsCDF6CB & $FFFF) }
  ; 32x32-metatile layout at $CDF6E8. Girl recruitment area BG1 origin (0,0) and layout $09D.
  [157] = { offset = (RoomMapPiece09D & $FFFF) }
  ; 32x32-metatile layout at $CDF7D4. Girl recruitment area BG2 origin (0,0) and layout $09E.
  [158] = { offset = (RoomMapPiece09E & $FFFF) }
  ; 2x2-metatile layout at $CDF9A0.
  [159] = { offset = (MapPiece009FWoodsCDF9A0 & $FFFF) }
  ; 48x48-metatile layout at $CDF9A6. A header flag enables motif definitions.
  [160] = { offset = (MapPiece00A0WoodsCDF9A6 & $FFFF) }
  ; 48x48-metatile layout at $CDFC6F. A header flag enables motif definitions.
  [161] = { offset = (MapPiece00A1WoodsCDFC6F & $FFFF) }
  ; 48x48-metatile layout at $CDFF1A. A header flag enables motif definitions.
  [162] = { offset = (MapPiece00A2WoodsCDFF1A & $FFFF) }
  ; 48x48-metatile layout at $CE0249. A header flag enables motif definitions.
  [163] = { offset = (MapPiece00A3WoodsCE0249 & $FFFF) }
  ; 48x48-metatile layout at $CE0596.
  [164] = { offset = (MapPiece00A4WoodsCE0596 & $FFFF) }
  ; 48x56-metatile layout at $CE0ABD.
  [165] = { offset = (MapPiece00A5WoodsCE0ABD & $FFFF) }
  ; 48x56-metatile layout at $CE0F06.
  [166] = { offset = (MapPiece00A6WoodsCE0F06 & $FFFF) }
  ; 20x40-metatile layout at $CE1112. Emporer-castle-2 route, room 017E BG1 origin (0,0) and layout
  ; $0A7.
  [167] = { offset = (MapLayout0A7Header & $FFFF) }
  ; 20x40-metatile layout at $CE11D7. Emporer-castle-2 route, room 017E BG2 origin (0,0) and layout
  ; $0A8.
  [168] = { offset = (MapLayout0A8Header & $FFFF) }
  ; 2x5-metatile layout at $CE121B. Emporer-castle-2 route, room 017E BG1 layout $0A9 at metatile
  ; (8,15). Used by 2 typed room placements.
  [169] = { offset = (MapLayout0A9Header & $FFFF) }
  ; 2x5-metatile layout at $CE1221. Emporer-castle-2 route, room 017E BG2 layout $0AA at metatile
  ; (8,15). Used by 2 typed room placements.
  [170] = { offset = (MapLayout0AAHeader & $FFFF) }
  ; 24x24-metatile layout at $CE1229. Ice palace room 1 route, room 0161 BG1 origin (0,0) and layout
  ; $0AB. Used by 4 typed room placements.
  [171] = { offset = (MapLayout0ABHeader & $FFFF) }
  ; 24x24-metatile layout at $CE12A0. Ice palace room 1 route, room 0161 BG2 origin (0,0) and layout
  ; $0AC. Used by 4 typed room placements.
  [172] = { offset = (MapLayout0ACHeader & $FFFF) }
  ; 24x24-metatile layout at $CE12CD. Emporer-castle-2 route, room 017D BG1 origin (0,0) and layout
  ; $0AD.
  [173] = { offset = (MapLayout0ADHeader & $FFFF) }
  ; 24x24-metatile layout at $CE133E. Emporer-castle-2 route, room 017D BG2 origin (0,0) and layout
  ; $0AE.
  [174] = { offset = (MapLayout0AEHeader & $FFFF) }
  ; 5x5-metatile layout at $CE136C. Ice palace room 1 route, room 0161 BG1 layout $0AF at metatile
  ; (8,17). Used by 2 typed room placements.
  [175] = { offset = (MapLayout0AFHeader & $FFFF) }
  ; 5x5-metatile layout at $CE1380. Ice palace room 1 route, room 0161 BG2 layout $0B0 at metatile
  ; (8,17). Used by 2 typed room placements.
  [176] = { offset = (MapLayout0B0Header & $FFFF) }
  ; 32x32-metatile layout at $CE138A.
  [177] = { offset = (MapLayout0B1Header & $FFFF) }
  ; 32x32-metatile layout at $CE14A8.
  [178] = { offset = (MapLayout0B2Header & $FFFF) }
  ; 16x22-metatile layout at $CE14FA. Ice palace room 1 route, room 0164 BG1 origin (0,0) and layout
  ; $0B3. Used by 4 typed room placements.
  [179] = { offset = (MapLayout0B3Header & $FFFF) }
  ; 16x22-metatile layout at $CE153D. Ice palace room 1 route, room 0164 BG2 origin (0,0) and layout
  ; $0B4. Used by 4 typed room placements.
  [180] = { offset = (MapLayout0B4Header & $FFFF) }
  ; 32x32-metatile layout at $CE1553.
  [181] = { offset = (MapLayout0B5Header & $FFFF) }
  ; 32x32-metatile layout at $CE165F.
  [182] = { offset = (MapLayout0B6Header & $FFFF) }
  ; 5x6-metatile layout at $CE16C2. Ice palace room 1 route, room 0163 BG1 layout $0B7 at metatile
  ; (9,19). Used by 2 typed room placements.
  [183] = { offset = (MapLayout0B7Header & $FFFF) }
  ; 28x32-metatile layout at $CE16CA.
  [184] = { offset = (MapLayout0B8Header & $FFFF) }
  ; 28x32-metatile layout at $CE1772.
  [185] = { offset = (MapLayout0B9Header & $FFFF) }
  ; 36x32-metatile layout at $CE17C8.
  [186] = { offset = (MapLayout0BAHeader & $FFFF) }
  ; 36x32-metatile layout at $CE18AE.
  [187] = { offset = (MapLayout0BBHeader & $FFFF) }
  ; 32x32-metatile layout at $CE191C.
  [188] = { offset = (MapLayout0BCHeader & $FFFF) }
  ; 32x32-metatile layout at $CE1A04.
  [189] = { offset = (MapLayout0BDHeader & $FFFF) }
  ; 2x13-metatile layout at $CE1A80.
  [190] = { offset = (MapLayout0BEHeader & $FFFF) }
  ; 2x13-metatile layout at $CE1A93.
  [191] = { offset = (MapLayout0BFHeader & $FFFF) }
  ; 2x12-metatile layout at $CE1AA8.
  [192] = { offset = (MapLayout0C0Header & $FFFF) }
  ; 2x12-metatile layout at $CE1ABA.
  [193] = { offset = (MapLayout0C1Header & $FFFF) }
  ; 2x10-metatile layout at $CE1ACC.
  [194] = { offset = (MapLayout0C2Header & $FFFF) }
  ; 2x11-metatile layout at $CE1ADC.
  [195] = { offset = (MapLayout0C3Header & $FFFF) }
  ; 24x38-metatile layout at $CE1AEE.
  [196] = { offset = (MapLayout0C4Header & $FFFF) }
  ; 24x38-metatile layout at $CE1BDB.
  [197] = { offset = (MapLayout0C5Header & $FFFF) }
  ; 4x4-metatile layout at $CE1C81.
  [198] = { offset = (MapLayout0C6Header & $FFFF) }
  ; 4x4-metatile layout at $CE1C89.
  [199] = { offset = (MapLayout0C7Header & $FFFF) }
  ; 4x4-metatile layout at $CE1C91.
  [200] = { offset = (MapLayout0C8Header & $FFFF) }
  ; 26x34-metatile layout at $CE1C98.
  [201] = { offset = (MapLayout0C9Header & $FFFF) }
  ; 26x34-metatile layout at $CE1D4E.
  [202] = { offset = (MapLayout0CAHeader & $FFFF) }
  ; 7x7-metatile layout at $CE1DE9. Dwarf village BG1 layout $0CB at metatile (21,34).
  [203] = { offset = (MapPiece00CB & $FFFF) }
  ; 3x2-metatile layout at $CE1E11.
  [204] = { offset = (MapLayout0CCHeader & $FFFF) }
  ; 3x2-metatile layout at $CE1E18.
  [205] = { offset = (MapLayout0CDHeader & $FFFF) }
  ; 3x6-metatile layout at $CE1E1E.
  [206] = { offset = (MapLayout0CEHeader & $FFFF) }
  ; 3x6-metatile layout at $CE1E2D.
  [207] = { offset = (MapLayout0CFHeader & $FFFF) }
  ; 3x6-metatile layout at $CE1E3A.
  [208] = { offset = (MapLayout0D0Header & $FFFF) }
  ; 31x54-metatile layout at $CE1E44. Pandora ruins entrance hall BG1 origin (0,0) and layout $0D1.
  [209] = { offset = (MapLayout0D1Header & $FFFF) }
  ; 31x54-metatile layout at $CE2091. Pandora ruins entrance hall BG2 origin (0,0) and layout $0D2.
  [210] = { offset = (MapLayout0D2Header & $FFFF) }
  ; 33x64-metatile layout at $CE2291. Pandora ruins first enemy hall BG1 origin (0,0) and layout
  ; $0D3.
  [211] = { offset = (MapLayout0D3Header & $FFFF) }
  ; 33x64-metatile layout at $CE22F1. Pandora ruins first enemy hall BG2 origin (0,0) and layout
  ; $0D4.
  [212] = { offset = (MapLayout0D4Header & $FFFF) }
  ; 30x30-metatile layout at $CE24B8. Pandora ruins inner passages BG1 layout $0D5 at metatile
  ; (0,0). Used by 129 typed room placements.
  [213] = { offset = (MapLayout0D5Header & $FFFF) }
  ; 64x64-metatile layout at $CE2689. Pandora ruins inner passages BG2 origin (0,0) and layout $0D6.
  [214] = { offset = (MapLayout0D6Header & $FFFF) }
  ; 14x26-metatile layout at $CE27A1. Pandora ruins inner passages BG2 layout $0D7 at metatile
  ; (34,13). Used by 2 typed room placements.
  [215] = { offset = (MapLayout0D7Header & $FFFF) }
  ; 15x26-metatile layout at $CE2816. Pandora ruins inner passages BG2 layout $0D8 at metatile
  ; (19,13). Used by 3 typed room placements.
  [216] = { offset = (MapLayout0D8Header & $FFFF) }
  ; 64x64-metatile layout at $CE2879. Pandora ruins final passages BG2 origin (0,0) and layout $0D9.
  [217] = { offset = (MapLayout0D9Header & $FFFF) }
  ; 41x56-metatile layout at $CE29A5. Pandora ruins pre-boss hall BG2 origin (0,0) and layout $0DA.
  [218] = { offset = (MapLayout0DAHeader & $FFFF) }
  ; 4x2-metatile layout at $CE2B1F. Pandora ruins pre-boss hall BG2 layout $0DB at metatile (17,10).
  ; Used by 2 typed room placements.
  [219] = { offset = (MapLayout0DBHeader & $FFFF) }
  ; 12x12-metatile layout at $CE2B23. Pandora ruins pre-boss hall BG2 layout $0DC at metatile
  ; (13,8).
  [220] = { offset = (MapLayout0DCHeader & $FFFF) }
  ; 22x30-metatile layout at $CE2B8D.
  [221] = { offset = (MapLayout0DDHeader & $FFFF) }
  ; 10x19-metatile layout at $CE2C03. Pandora ruins inner passages BG2 layout $0DE at metatile
  ; (6,23). Used by 2 typed room placements.
  [222] = { offset = (MapLayout0DEHeader & $FFFF) }
  ; 24x30-metatile layout at $CE2C69.
  [223] = { offset = (MapLayout0DFHeader & $FFFF) }
  [224] = { offset = (MapLayout0DFHeader & $FFFF) }
  ; 24x30-metatile layout at $CE2C69. Pandora ruins side rooms BG2 layout $0E1 at metatile (0,0).
  ; Used by 8 typed room placements.
  [225] = { offset = (MapLayout0DFHeader & $FFFF) }
  ; 14x12-metatile layout at $CE2CEC. Pandora ruins side rooms BG1 layout $0E2 at metatile (41,10).
  ; Used by 2 typed room placements.
  [226] = { offset = (MapLayout0E2Header & $FFFF) }
  ; 6x5-metatile layout at $CE2D31. Pandora ruins side rooms BG1 layout $0E3 at metatile (13,11).
  ; Used by 4 typed room placements.
  [227] = { offset = (MapLayout0E3Header & $FFFF) }
  ; 12x5-metatile layout at $CE2D46. Pandora ruins side rooms BG1 layout $0E4 at metatile (42,43).
  ; Used by 2 typed room placements.
  [228] = { offset = (MapLayout0E4Header & $FFFF) }
  ; 10x5-metatile layout at $CE2D67. Pandora ruins side rooms BG1 layout $0E5 at metatile (11,21).
  ; Used by 6 typed room placements.
  [229] = { offset = (MapLayout0E5Header & $FFFF) }
  ; 14x8-metatile layout at $CE2D7E. Pandora ruins side rooms BG2 layout $0E6 at metatile (9,10).
  ; Used by 4 typed room placements.
  [230] = { offset = (MapLayout0E6Header & $FFFF) }
  ; 14x12-metatile layout at $CE2DC0. Pandora ruins side rooms BG2 layout $0E7 at metatile (41,10).
  ; Used by 2 typed room placements.
  [231] = { offset = (MapLayout0E7Header & $FFFF) }
  ; 6x6-metatile layout at $CE2E03.
  [232] = { offset = (MapLayout0E8Header & $FFFF) }
  ; 120x120-metatile layout at $CE2E21. Watts shortcut staircase BG2 origin (0,0) and layout $0E9.
  ; Used by 28 typed room placements.
  [233] = { offset = (MapPiece00E9 & $FFFF) }
  ; 2x5-metatile layout at $CE2F06. Gnome dungeon - two-switch room BG1 layout $0EA at metatile
  ; (14,32). Used by 36 typed room placements.
  [234] = { offset = (MapPiece00EA & $FFFF) }
  ; 2x5-metatile layout at $CE2F12. Gnome dungeon - two-switch room BG1 layout $0EB at metatile
  ; (12,35). Used by 13 typed room placements.
  [235] = { offset = (MapPiece00EB & $FFFF) }
  ; 2x5-metatile layout at $CE2F1E. Water Palace seed chamber after Jabberwocky BG1 layout $0EC at
  ; metatile (5,41). Used by 22 typed room placements.
  [236] = { offset = (MapLayout0ECHeader & $FFFF) }
  ; 2x7-metatile layout at $CE2F2A. Gnome dungeon - boss approach BG1 layout $0ED at metatile
  ; (8,35). Used by 6 typed room placements.
  [237] = { offset = (MapLayout0EDHeader & $FFFF) }
  ; 2x3-metatile layout at $CE2F39. Gnome dungeon - two-switch room BG1 layout $0EE at metatile
  ; (17,37). Used by 72 typed room placements.
  [238] = { offset = (MapPiece00EE & $FFFF) }
  ; 2x5-metatile layout at $CE2F41. Water Palace exterior BG1 layout $0EF at metatile (15,33). Used
  ; by 4 typed room placements.
  [239] = { offset = (MapLayout0EFHeader & $FFFF) }
  ; 3x5-metatile layout at $CE2F4D. Water Palace exterior BG1 layout $0F0 at metatile (16,26). Used
  ; by 4 typed room placements.
  [240] = { offset = (MapLayout0F0Header & $FFFF) }
  ; 3x3-metatile layout at $CE2F5A. Water Palace exterior BG1 layout $0F1 at metatile (16,23). Used
  ; by 6 typed room placements.
  [241] = { offset = (MapLayout0F1Header & $FFFF) }
  ; 4x2-metatile layout at $CE2F63. Sprite show entrance BG1 layout $0F2 at metatile (18,31). Used
  ; by 3 typed room placements.
  [242] = { offset = (MapPiece00F2 & $FFFF) }
  ; 3x4-metatile layout at $CE2F6D.
  [243] = { offset = (MapLayout0F3Header & $FFFF) }
  ; 3x4-metatile layout at $CE2F77.
  [244] = { offset = (MapLayout0F4Header & $FFFF) }
  ; 2x2-metatile layout at $CE2F81.
  [245] = { offset = (MapLayout0F5Header & $FFFF) }
  ; 32x40-metatile layout at $CE2F87. Water Palace east route to waterfall cave BG1 origin (0,0) and
  ; layout $0F6.
  [246] = { offset = (MapLayout0F6Header & $FFFF) }
  ; 32x40-metatile layout at $CE312A. Water Palace east route to waterfall cave BG2 origin (0,0) and
  ; layout $0F7.
  [247] = { offset = (MapLayout0F7Header & $FFFF) }
  ; 2x3-metatile layout at $CE3234. Gnome dungeon - two-switch room BG1 layout $0F8 at metatile
  ; (8,22). Used by 6 typed room placements.
  [248] = { offset = (MapPiece00F8 & $FFFF) }
  ; 40x40-metatile layout at $CE323C. Earth Seed and Gnome chamber BG1 origin (0,0) and layout $0F9.
  ; Used by 3 typed room placements.
  [249] = { offset = (MapLayout0F9Header & $FFFF) }
  ; 40x40-metatile layout at $CE33DD. Earth Seed and Gnome chamber BG2 origin (0,0) and layout $0FA.
  ; Used by 3 typed room placements.
  [250] = { offset = (MapLayout0FAHeader & $FFFF) }
  ; 16x24-metatile layout at $CE34D6. Pandora castle treasury BG1 origin (0,0) and layout $0FB.
  [251] = { offset = (MapLayout0FBHeader & $FFFF) }
  ; 16x24-metatile layout at $CE3530. Pandora castle treasury BG2 origin (0,0) and layout $0FC.
  [252] = { offset = (MapLayout0FCHeader & $FFFF) }
  ; 52x32-metatile layout at $CE3561. Gnome dungeon - lava room BG1 origin (0,0) and layout $0FD.
  [253] = { offset = (MapLayout0FDHeader & $FFFF) }
  ; 52x32-metatile layout at $CE3673. Gnome dungeon - lava room BG2 origin (0,0) and layout $0FE.
  [254] = { offset = (MapLayout0FEHeader & $FFFF) }
  ; 2x2-metatile layout at $CE371B. Pandora ruins side rooms BG2 layout $0FF at metatile (47,28).
  ; Used by 8 typed room placements.
  [255] = { offset = (MapLayout0FFHeader & $FFFF) }
  ; 7x25-metatile layout at $CE3721. Upper Lands summer BG1 layout $100 at metatile (8,0). Used by 2
  ; typed room placements.
  [256] = { offset = (MapLayout100Header & $FFFF) }
  ; 15x12-metatile layout at $CE3761. Upper Lands autumn BG1 layout $101 at metatile (0,18).
  [257] = { offset = (MapLayout101Header & $FFFF) }
  ; 10x14-metatile layout at $CE37C8. Upper Lands summer BG1 layout $102 at metatile (38,34). Used
  ; by 2 typed room placements.
  [258] = { offset = (MapLayout102Header & $FFFF) }
  ; 8x24-metatile layout at $CE3811. Upper Lands summer BG1 layout $103 at metatile (28,0). Used by
  ; 2 typed room placements.
  [259] = { offset = (MapLayout103Header & $FFFF) }
  ; 13x9-metatile layout at $CE3846. Upper Lands autumn BG1 layout $104 at metatile (27,47).
  [260] = { offset = (MapLayout104Header & $FFFF) }
  ; 12x14-metatile layout at $CE3884. Upper Lands summer BG1 layout $105 at metatile (0,34). Used by
  ; 2 typed room placements.
  [261] = { offset = (MapLayout105Header & $FFFF) }
  ; 3x3-metatile layout at $CE38C4. Upper Lands landing and Moogle camp BG1 layout $106 at metatile
  ; (17,35). Used by 9 typed room placements.
  [262] = { offset = (MapLayout106Header & $FFFF) }
  ; 11x8-metatile layout at $CE38CE. Upper Lands autumn BG1 layout $107 at metatile (28,24). Used by
  ; 2 typed room placements.
  [263] = { offset = (MapLayout107Header & $FFFF) }
  ; 13x11-metatile layout at $CE3911. Upper Lands landing and Moogle camp BG1 layout $108 at
  ; metatile (7,45). Used by 2 typed room placements.
  [264] = { offset = (MapLayout108Header & $FFFF) }
  ; 16x13-metatile layout at $CE3959. Upper Lands landing and Moogle camp BG1 layout $109 at
  ; metatile (32,14). Used by 2 typed room placements.
  [265] = { offset = (MapLayout109Header & $FFFF) }
  ; 8x24-metatile layout at $CE39CC. Upper Lands summer BG2 layout $10A at metatile (8,0). Used by 2
  ; typed room placements.
  [266] = { offset = (MapLayout10AHeader & $FFFF) }
  ; 16x16-metatile layout at $CE3A29. Upper Lands autumn BG2 layout $10B at metatile (0,14).
  [267] = { offset = (MapLayout10BHeader & $FFFF) }
  ; 12x13-metatile layout at $CE3AC4. Upper Lands summer BG2 layout $10C at metatile (36,35). Used
  ; by 2 typed room placements.
  [268] = { offset = (MapLayout10CHeader & $FFFF) }
  ; 7x20-metatile layout at $CE3B1E. Upper Lands summer BG2 layout $10D at metatile (28,0). Used by
  ; 2 typed room placements.
  [269] = { offset = (MapLayout10DHeader & $FFFF) }
  ; 14x9-metatile layout at $CE3B40. Upper Lands autumn BG2 layout $10E at metatile (26,47).
  [270] = { offset = (MapLayout10EHeader & $FFFF) }
  ; 12x15-metatile layout at $CE3B85. Upper Lands summer BG2 layout $10F at metatile (0,33). Used by
  ; 2 typed room placements.
  [271] = { offset = (MapLayout10FHeader & $FFFF) }
  ; 8x6-metatile layout at $CE3BDC. Upper Lands autumn BG2 layout $110 at metatile (29,25). Used by
  ; 2 typed room placements.
  [272] = { offset = (MapLayout110Header & $FFFF) }
  ; 13x10-metatile layout at $CE3BFB. Upper Lands landing and Moogle camp BG2 layout $111 at
  ; metatile (7,46). Used by 2 typed room placements.
  [273] = { offset = (MapLayout111Header & $FFFF) }
  ; 16x16-metatile layout at $CE3C4F. Upper Lands landing and Moogle camp BG2 layout $112 at
  ; metatile (32,10). Used by 2 typed room placements.
  [274] = { offset = (MapLayout112Header & $FFFF) }
  ; 48x56-metatile layout at $CE3CE3. Upper Lands landing and Moogle camp BG1 origin (0,0) and
  ; layout $113. Used by 5 typed room placements.
  [275] = { offset = (MapLayout113Header & $FFFF) }
  ; 48x56-metatile layout at $CE3F5B. Upper Lands landing and Moogle camp BG2 origin (0,0) and
  ; layout $114. Used by 5 typed room placements.
  [276] = { offset = (MapLayout114Header & $FFFF) }
  ; 48x72-metatile layout at $CE424E. Great Forest approach BG1 origin (0,0) and layout $115. Used
  ; by 3 typed room placements.
  [277] = { offset = (MapLayout115Header & $FFFF) }
  ; 48x72-metatile layout at $CE465F. Great Forest approach BG2 origin (0,0) and layout $116. Used
  ; by 3 typed room placements.
  [278] = { offset = (MapLayout116Header & $FFFF) }
  ; 48x26-metatile layout at $CE4AF0. Matango-path. Scene research route, room 0027 BG1 layout $117
  ; at metatile (0,0).
  [279] = { offset = (MapLayout117Header & $FFFF) }
  ; 13x8-metatile layout at $CE4BD3. Matango-path. Scene research route, room 0027 BG1 layout $118
  ; at metatile (13,64).
  [280] = { offset = (MapLayout118Header & $FFFF) }
  ; 8x8-metatile layout at $CE4C18. Great Forest approach BG1 layout $119 at metatile (40,46). Used
  ; by 3 typed room placements.
  [281] = { offset = (MapLayout119Header & $FFFF) }
  ; 9x8-metatile layout at $CE4C48. Great Forest approach BG1 layout $11A at metatile (21,57).
  [282] = { offset = (MapLayout11AHeader & $FFFF) }
  ; 19x15-metatile layout at $CE4C74. Upper Lands landing and Moogle camp BG1 layout $11B at
  ; metatile (18,32). Used by 3 typed room placements.
  [283] = { offset = (MapLayout11BHeader & $FFFF) }
  ; 14x13-metatile layout at $CE4D2E. Great Forest approach BG1 layout $11C at metatile (0,37).
  [284] = { offset = (MapLayout11CHeader & $FFFF) }
  ; 48x25-metatile layout at $CE4D8B. Matango-path. Scene research route, room 0027 BG2 layout $11D
  ; at metatile (0,0).
  [285] = { offset = (MapLayout11DHeader & $FFFF) }
  ; 13x9-metatile layout at $CE4E43. Matango-path. Scene research route, room 0027 BG2 layout $11E
  ; at metatile (13,63).
  [286] = { offset = (MapLayout11EHeader & $FFFF) }
  ; 9x12-metatile layout at $CE4E95. Great Forest approach BG2 layout $11F at metatile (39,44). Used
  ; by 3 typed room placements.
  [287] = { offset = (MapLayout11FHeader & $FFFF) }
  ; 9x6-metatile layout at $CE4ECE. Great Forest approach BG2 layout $120 at metatile (20,56).
  [288] = { offset = (MapLayout120Header & $FFFF) }
  ; 20x13-metatile layout at $CE4EFC. Upper Lands landing and Moogle camp BG2 layout $121 at
  ; metatile (16,31). Used by 3 typed room placements.
  [289] = { offset = (MapLayout121Header & $FFFF) }
  ; 13x12-metatile layout at $CE4F75. Great Forest approach BG2 layout $122 at metatile (0,35).
  [290] = { offset = (MapLayout122Header & $FFFF) }
  ; 12x11-metatile layout at $CE4FD2. Matango-path. Scene research route, room 0027 BG1 layout $123
  ; at metatile (14,33).
  [291] = { offset = (MapLayout123Header & $FFFF) }
  ; 52x48-metatile layout at $CE5035. Sprite Village BG1 origin (0,0) and layout $124.
  [292] = { offset = (MapLayout124Header & $FFFF) }
  ; 52x48-metatile layout at $CE525D. Sprite Village BG2 origin (0,0) and layout $125.
  [293] = { offset = (MapLayout125Header & $FFFF) }
  ; 30x30-metatile layout at $CE553B. Spring Beak arena BG1 origin (0,0) and layout $126.
  [294] = { offset = (MapLayout126Header & $FFFF) }
  ; 30x30-metatile layout at $CE5653. A header flag enables motif definitions. Spring Beak arena BG2
  ; origin (0,0) and layout $127.
  [295] = { offset = (MapLayout127Header & $FFFF) }
  ; 5x6-metatile layout at $CE5789. Spring Beak arena BG1 layout $128 at metatile (12,0).
  [296] = { offset = (MapLayout128Header & $FFFF) }
  ; 5x5-metatile layout at $CE5798. Spring Beak arena BG2 layout $129 at metatile (12,0).
  [297] = { offset = (MapLayout129Header & $FFFF) }
  ; 5x7-metatile layout at $CE57A7. Spring Beak arena BG1 layout $12A at metatile (16,23).
  [298] = { offset = (MapLayout12AHeader & $FFFF) }
  ; 5x7-metatile layout at $CE57AE. Spring Beak arena BG2 layout $12B at metatile (16,23).
  [299] = { offset = (MapLayout12BHeader & $FFFF) }
  ; 42x42-metatile layout at $CE57BC.
  [300] = { offset = (MapLayout12CHeader & $FFFF) }
  [301] = { offset = (MapLayout12CHeader & $FFFF) }
  ; 42x42-metatile layout at $CE57BC. Occupied Moogle Village BG1 origin (0,0) and layout $12E. Used
  ; by 2 typed room placements.
  [302] = { offset = (MapLayout12CHeader & $FFFF) }
  ; 42x42-metatile layout at $CE5916. Occupied Moogle Village BG2 origin (0,0) and layout $12F. Used
  ; by 2 typed room placements.
  [303] = { offset = (MapLayout12FHeader & $FFFF) }
  ; 32x50-metatile layout at $CE5A2C.
  [304] = { offset = (MapLayout130Header & $FFFF) }
  [305] = { offset = (MapLayout130Header & $FFFF) }
  [306] = { offset = (MapLayout130Header & $FFFF) }
  [307] = { offset = (MapLayout130Header & $FFFF) }
  [308] = { offset = (MapLayout130Header & $FFFF) }
  [309] = { offset = (MapLayout130Header & $FFFF) }
  [310] = { offset = (MapLayout130Header & $FFFF) }
  [311] = { offset = (MapLayout130Header & $FFFF) }
  ; 32x50-metatile layout at $CE5A2C. Wind Palace approach BG1 origin (0,0) and layout $138.
  [312] = { offset = (MapLayout130Header & $FFFF) }
  ; 32x50-metatile layout at $CE5C68. Wind Palace approach BG2 origin (0,0) and layout $139.
  [313] = { offset = (MapLayout139Header & $FFFF) }
  ; 2x3-metatile layout at $CE5D85.
  [314] = { offset = (MapLayout13AHeader & $FFFF) }
  [315] = { offset = (MapLayout13AHeader & $FFFF) }
  [316] = { offset = (MapLayout13AHeader & $FFFF) }
  ; 70x70-metatile layout at $CE5D8D. Matango-path. Scene research route, room 0140 BG1 origin (0,0)
  ; and layout $13D.
  [317] = { offset = (MapLayout13DHeader & $FFFF) }
  ; 70x70-metatile layout at $CE6246. Matango-path. Scene research route, room 0140 BG2 origin (0,0)
  ; and layout $13E.
  [318] = { offset = (MapLayout13EHeader & $FFFF) }
  ; 60x60-metatile layout at $CE62AF. Boss-snake. Scene research route, room 0141 BG1 origin (0,0)
  ; and layout $13F.
  [319] = { offset = (MapLayout13FHeader & $FFFF) }
  ; 60x60-metatile layout at $CE6720. Boss-snake. Scene research route, room 0141 BG2 origin (0,0)
  ; and layout $140.
  [320] = { offset = (MapLayout140Header & $FFFF) }
  ; 2x9-metatile layout at $CE677C.
  [321] = { offset = (MapLayout141Header & $FFFF) }
  ; 2x9-metatile layout at $CE678E.
  [322] = { offset = (MapLayout142Header & $FFFF) }
  ; 2x9-metatile layout at $CE679A.
  [323] = { offset = (MapLayout143Header & $FFFF) }
  ; 6x5-metatile layout at $CE67A3. Boss-snake. Scene research route, room 0141 BG1 layout $144 at
  ; metatile (19,14).
  [324] = { offset = (MapLayout144Header & $FFFF) }
  ; 16x23-metatile layout at $CE67C0. Matango-path. Scene research route, room 0028 BG1 layout $145
  ; at metatile (24,35).
  [325] = { offset = (MapLayout145Header & $FFFF) }
  ; 10x23-metatile layout at $CE6896. Matango-path. Scene research route, room 0028 BG1 layout $146
  ; at metatile (8,0).
  [326] = { offset = (MapLayout146Header & $FFFF) }
  ; 50x50-metatile layout at $CE68D0. Boss-snake. Scene research route, room 0142 BG1 origin (0,0)
  ; and layout $147.
  [327] = { offset = (MapLayout147Header & $FFFF) }
  ; 50x50-metatile layout at $CE6C21. Boss-snake. Scene research route, room 0142 BG2 origin (0,0)
  ; and layout $148.
  [328] = { offset = (MapLayout148Header & $FFFF) }
  ; 30x30-metatile layout at $CE6CAD. Boss-snake. Scene research route, room 0133 BG1 origin (0,0)
  ; and layout $149.
  [329] = { offset = (MapLayout149Header & $FFFF) }
  ; 30x30-metatile layout at $CE6D93. Boss-snake. Scene research route, room 0133 BG2 origin (0,0)
  ; and layout $14A.
  [330] = { offset = (MapLayout14AHeader & $FFFF) }
  ; 2x2-metatile layout at $CE6DB0.
  [331] = { offset = (MapLayout14BHeader & $FFFF) }
  ; 50x50-metatile layout at $CE6DB6. Boss-snake. Scene research route, room 0143 BG1 origin (0,0)
  ; and layout $14C.
  [332] = { offset = (MapLayout14CHeader & $FFFF) }
  ; 50x50-metatile layout at $CE70BE. Boss-snake. Scene research route, room 0143 BG2 origin (0,0)
  ; and layout $14D.
  [333] = { offset = (MapLayout14DHeader & $FFFF) }
  ; 9x9-metatile layout at $CE7109. Matango-path. Scene research route, room 0027 BG2 layout $14E at
  ; metatile (15,34).
  [334] = { offset = (MapLayout14EHeader & $FFFF) }
  ; 17x25-metatile layout at $CE7137. Matango-path. Scene research route, room 0028 BG2 layout $14F
  ; at metatile (24,32).
  [335] = { offset = (MapLayout14FHeader & $FFFF) }
  ; 4x3-metatile layout at $CE7211.
  [336] = { offset = (MapLayout150Header & $FFFF) }
  ; 7x11-metatile layout at $CE721F. Go-to-desert capture review route, room 0056 BG1 layout $151 at
  ; metatile (18,37). Used by 9 typed room placements.
  [337] = { offset = (MapLayout151Header & $FFFF) }
  ; 7x5-metatile layout at $CE7242. Go-to-desert capture review route, room 0055 BG1 layout $152 at
  ; metatile (10,19). Used by 4 typed room placements.
  [338] = { offset = (MapLayout152Header & $FFFF) }
  ; 7x4-metatile layout at $CE7261. Go-to-desert capture review route, room 0055 BG1 layout $153 at
  ; metatile (25,29). Used by 4 typed room placements.
  [339] = { offset = (MapLayout153Header & $FFFF) }
  ; 4x4-metatile layout at $CE727E. Go-to-desert capture review route, room 0054 BG1 layout $154 at
  ; metatile (13,19). Used by 12 typed room placements.
  [340] = { offset = (MapLayout154Header & $FFFF) }
  ; 4x5-metatile layout at $CE7290. Go-to-desert capture review route, room 0054 BG1 layout $155 at
  ; metatile (33,20). Used by 28 typed room placements.
  [341] = { offset = (MapLayout155Header & $FFFF) }
  ; 11x7-metatile layout at $CE72A3. Go-to-desert capture review route, room 0056 BG1 layout $156 at
  ; metatile (0,23). Used by 11 typed room placements.
  [342] = { offset = (MapLayout156Header & $FFFF) }
  ; 11x7-metatile layout at $CE72D2. Go-to-desert capture review route, room 0056 BG1 layout $157 at
  ; metatile (37,26). Used by 11 typed room placements.
  [343] = { offset = (MapLayout157Header & $FFFF) }
  ; 7x6-metatile layout at $CE7307. Go-to-desert capture review route, room 0058 BG1 layout $158 at
  ; metatile (14,24). Used by 42 typed room placements.
  [344] = { offset = (MapLayout158Header & $FFFF) }
  ; 3x4-metatile layout at $CE731D. Go-to-desert capture review route, room 0056 BG1 layout $159 at
  ; metatile (15,19). Used by 14 typed room placements.
  [345] = { offset = (MapLayout159Header & $FFFF) }
  ; 7x18-metatile layout at $CE732B. Go-to-desert capture review route, room 0054 BG1 layout $15A at
  ; metatile (20,0). Used by 12 typed room placements.
  [346] = { offset = (MapLayout15AHeader & $FFFF) }
  ; 48x48-metatile layout at $CE7356. Go-to-desert capture review route, room 0054 BG1 origin (0,0)
  ; and layout $15B. Used by 15 typed room placements.
  [347] = { offset = (MapLayout15BHeader & $FFFF) }
  ; 48x48-metatile layout at $CE74E4. Go-to-desert capture review route, room 0054 BG2 origin (0,0)
  ; and layout $15C. Used by 15 typed room placements.
  [348] = { offset = (MapLayout15CHeader & $FFFF) }
  ; 6x5-metatile layout at $CE77C2. Magic route, room 005F BG1 layout $15D at metatile (29,18). Used
  ; by 3 typed room placements.
  [349] = { offset = (MapLayout15DHeader & $FFFF) }
  ; 7x7-metatile layout at $CE77D9. Magic route, room 005F BG1 layout $15E at metatile (30,26). Used
  ; by 5 typed room placements.
  [350] = { offset = (MapLayout15EHeader & $FFFF) }
  ; 5x7-metatile layout at $CE77F9. Magic route, room 005F BG1 layout $15F at metatile (17,32). Used
  ; by 5 typed room placements.
  [351] = { offset = (MapLayout15FHeader & $FFFF) }
  ; 48x48-metatile layout at $CE7816.
  [352] = { offset = (MapLayout160Header & $FFFF) }
  ; 48x48-metatile layout at $CE7A75.
  [353] = { offset = (MapLayout161Header & $FFFF) }
  ; 16x16-metatile layout at $CE7D53.
  [354] = { offset = (MapLayout162Header & $FFFF) }
  ; 16x16-metatile layout at $CE7D53. Room $00E BG1 origin (0,0) and layout $163. Used by 2 typed
  ; room placements.
  [355] = { offset = (MapLayout162Header & $FFFF) }
  ; 45x56-metatile layout at $CE7D5D. Matango-cave-entry. Scene research route, room 00DF BG2 origin
  ; (0,0) and layout $164.
  [356] = { offset = (MapLayout164Header & $FFFF) }
  ; 37x32-metatile layout at $CE8395. Cave-opens. Scene research route, room 0145 BG2 origin (0,0)
  ; and layout $165.
  [357] = { offset = (MapLayout165Header & $FFFF) }
  ; 40x72-metatile layout at $CE8540. Matango-cave-entry. Scene research route, room 00E0 BG2 origin
  ; (0,0) and layout $166.
  [358] = { offset = (MapLayout166Header & $FFFF) }
  ; 48x84-metatile layout at $CE88A1. A header flag enables motif definitions. Boss-snake. Scene
  ; research route, room 00DE BG1 origin (0,0) and layout $167. Used by 2 typed room placements.
  [359] = { offset = (MapLayout167Header & $FFFF) }
  ; 24x28-metatile layout at $CE8C0D. Matango-cave-entry. Scene research route, room 00DF BG1 layout
  ; $168 at metatile (0,0). Used by 20 typed room placements.
  [360] = { offset = (MapLayout168Header & $FFFF) }
  ; 35x23-metatile layout at $CE8E34. Matango-cave-entry. Scene research route, room 0150 BG1 origin
  ; (0,0) and layout $169.
  [361] = { offset = (MapLayout169Header & $FFFF) }
  ; 35x23-metatile layout at $CE8E9E. Matango-cave-entry. Scene research route, room 0150 BG2 origin
  ; (0,0) and layout $16A.
  [362] = { offset = (MapLayout16AHeader & $FFFF) }
  ; 30x24-metatile layout at $CE8F4E. Matango-cave-entry. Scene research route, room 0151 BG1 origin
  ; (0,0) and layout $16B.
  [363] = { offset = (MapLayout16BHeader & $FFFF) }
  ; 30x24-metatile layout at $CE8FC2. Matango-cave-entry. Scene research route, room 0151 BG2 origin
  ; (0,0) and layout $16C.
  [364] = { offset = (MapLayout16CHeader & $FFFF) }
  ; 23x20-metatile layout at $CE9098. Matango-post-king. Scene research route, room 0152 BG1 origin
  ; (0,0) and layout $16D.
  [365] = { offset = (MapLayout16DHeader & $FFFF) }
  ; 23x20-metatile layout at $CE90E9. Matango-post-king. Scene research route, room 0152 BG2 origin
  ; (0,0) and layout $16E.
  [366] = { offset = (MapLayout16EHeader & $FFFF) }
  ; 21x24-metatile layout at $CE9160. A header flag enables motif definitions. Matango-cave-entry.
  ; Scene research route, room 011A BG1 origin (0,0) and layout $16F. Used by 2 typed room
  ; placements.
  [367] = { offset = (MapLayout16FHeader & $FFFF) }
  ; 21x24-metatile layout at $CE91BB. Matango-cave-entry. Scene research route, room 011A BG2 origin
  ; (0,0) and layout $170. Used by 2 typed room placements.
  [368] = { offset = (MapLayout170Header & $FFFF) }
  ; 56x70-metatile layout at $CE923B. Desert-rescue capture review route, room 0059 BG1 origin (0,0)
  ; and layout $171.
  [369] = { offset = (MapLayout171Header & $FFFF) }
  ; 56x70-metatile layout at $CE94AC. Desert-rescue capture review route, room 0059 BG2 origin (0,0)
  ; and layout $172.
  [370] = { offset = (MapLayout172Header & $FFFF) }
  ; 11x11-metatile layout at $CE992A. Upper Lands landing and Moogle camp BG1 layout $173 at
  ; metatile (24,20). Used by 2 typed room placements.
  [371] = { offset = (MapLayout173Header & $FFFF) }
  ; 10x11-metatile layout at $CE9985. Upper Lands landing and Moogle camp BG2 layout $174 at
  ; metatile (24,20). Used by 2 typed room placements.
  [372] = { offset = (MapLayout174Header & $FFFF) }
  ; 64x70-metatile layout at $CE99BA. Returned-salamando route, room 005A BG1 origin (0,0) and
  ; layout $175.
  [373] = { offset = (MapLayout175Header & $FFFF) }
  ; 64x70-metatile layout at $CE9C1B. Returned-salamando route, room 005A BG2 origin (0,0) and
  ; layout $176.
  [374] = { offset = (MapLayout176Header & $FFFF) }
  ; 30x35-metatile layout at $CE9E59. Returned-salamando route, room 0146 BG1 origin (0,0) and
  ; layout $177.
  [375] = { offset = (MapLayout177Header & $FFFF) }
  ; 30x35-metatile layout at $CE9F1A. Returned-salamando route, room 0146 BG2 origin (0,0) and
  ; layout $178.
  [376] = { offset = (MapLayout178Header & $FFFF) }
  ; 37x30-metatile layout at $CE9F6B. Fire-palace route, room 0147 BG1 origin (0,0) and layout $179.
  [377] = { offset = (MapLayout179Header & $FFFF) }
  ; 37x30-metatile layout at $CEA097. Fire-palace route, room 0147 BG2 origin (0,0) and layout $17A.
  [378] = { offset = (MapLayout17AHeader & $FFFF) }
  ; 30x30-metatile layout at $CEA106. Fire-palace route, room 0148 BG1 origin (0,0) and layout $17B.
  [379] = { offset = (MapLayout17BHeader & $FFFF) }
  ; 30x30-metatile layout at $CEA1DB. Fire-palace route, room 0148 BG2 origin (0,0) and layout $17C.
  [380] = { offset = (MapLayout17CHeader & $FFFF) }
  ; 40x37-metatile layout at $CEA247. Fire-palace-2 route, room 0149 BG1 origin (0,0) and layout
  ; $17D.
  [381] = { offset = (MapLayout17DHeader & $FFFF) }
  ; 40x37-metatile layout at $CEA3D7. Fire-palace-2 route, room 0149 BG2 origin (0,0) and layout
  ; $17E.
  [382] = { offset = (MapLayout17EHeader & $FFFF) }
  ; 64x50-metatile layout at $CEA443. Fire-palace-3 route, room 014A BG1 origin (0,0) and layout
  ; $17F.
  [383] = { offset = (MapLayout17FHeader & $FFFF) }
  ; 64x50-metatile layout at $CEA6D4. Fire-palace-3 route, room 014A BG2 origin (0,0) and layout
  ; $180.
  [384] = { offset = (MapLayout180Header & $FFFF) }
  ; 30x40-metatile layout at $CEA840. Fire-palace-3 route, room 014B BG1 origin (0,0) and layout
  ; $181.
  [385] = { offset = (MapLayout181Header & $FFFF) }
  ; 30x40-metatile layout at $CEA902. Fire-palace-3 route, room 014B BG2 origin (0,0) and layout
  ; $182.
  [386] = { offset = (MapLayout182Header & $FFFF) }
  ; 40x48-metatile layout at $CEA991. Fire-palace-2 route, room 0159 BG1 origin (0,0) and layout
  ; $183.
  [387] = { offset = (MapLayout183Header & $FFFF) }
  ; 40x48-metatile layout at $CEAB2F. Fire-palace-2 route, room 0159 BG2 origin (0,0) and layout
  ; $184.
  [388] = { offset = (MapLayout184Header & $FFFF) }
  ; 48x48-metatile layout at $CEAC00. Fire-palace-2 route, room 015A BG1 origin (0,0) and layout
  ; $185.
  [389] = { offset = (MapLayout185Header & $FFFF) }
  ; 48x48-metatile layout at $CEADC9. Fire-palace-2 route, room 015A BG2 origin (0,0) and layout
  ; $186.
  [390] = { offset = (MapLayout186Header & $FFFF) }
  ; 40x40-metatile layout at $CEAE83. Fire-palace-4 route, room 015B BG1 origin (0,0) and layout
  ; $187.
  [391] = { offset = (MapLayout187Header & $FFFF) }
  ; 40x40-metatile layout at $CEAF3F. Fire-palace-4 route, room 015B BG2 origin (0,0) and layout
  ; $188.
  [392] = { offset = (MapLayout188Header & $FFFF) }
  ; 12x11-metatile layout at $CEAFB6. Fire-palace route, room 015C BG1 layout $189 at metatile
  ; (11,11).
  [393] = { offset = (MapLayout189Header & $FFFF) }
  ; 12x11-metatile layout at $CEB003. Fire-palace route, room 015C BG2 layout $18A at metatile
  ; (11,11).
  [394] = { offset = (MapLayout18AHeader & $FFFF) }
  ; 30x30-metatile layout at $CEB03B. Fire-palace route, room 015C BG1 origin (0,0) and layout $18B.
  [395] = { offset = (MapLayout18BHeader & $FFFF) }
  ; 8x9-metatile layout at $CEB15B. Ice countru 2 route, room 0051 BG1 layout $18C at metatile
  ; (40,27). Used by 2 typed room placements.
  [396] = { offset = (MapLayout18CHeader & $FFFF) }
  ; 6x18-metatile layout at $CEB17F. Ice countru 2 route, room 0051 BG1 layout $18D at metatile
  ; (14,0). Used by 4 typed room placements.
  [397] = { offset = (MapLayout18DHeader & $FFFF) }
  ; 9x10-metatile layout at $CEB1C1. Ice countru 2 route, room 0051 BG1 layout $18E at metatile
  ; (0,35).
  [398] = { offset = (MapLayout18EHeader & $FFFF) }
  ; 8x9-metatile layout at $CEB1FB. Ice countru 2 route, room 0051 BG2 layout $18F at metatile
  ; (40,27). Used by 2 typed room placements.
  [399] = { offset = (MapLayout18FHeader & $FFFF) }
  ; 6x18-metatile layout at $CEB210. Ice countru 2 route, room 0051 BG2 layout $190 at metatile
  ; (14,0). Used by 4 typed room placements.
  [400] = { offset = (MapLayout190Header & $FFFF) }
  ; 9x10-metatile layout at $CEB22B. Ice countru 2 route, room 0051 BG2 layout $191 at metatile
  ; (0,35).
  [401] = { offset = (MapLayout191Header & $FFFF) }
  ; 2x4-metatile layout at $CEB245. Ice countru 2 route, room 0051 BG1 layout $192 at metatile
  ; (20,29).
  [402] = { offset = (MapLayout192Header & $FFFF) }
  ; 7x12-metatile layout at $CEB24F. Post boss village route, room 004C BG1 layout $193 at metatile
  ; (34,40).
  [403] = { offset = (MapLayout193Header & $FFFF) }
  ; 6x7-metatile layout at $CEB29A. Ice countru 2 route, room 004D BG1 layout $194 at metatile
  ; (22,16). Used by 2 typed room placements.
  [404] = { offset = (MapLayout194Header & $FFFF) }
  ; 32x32-metatile layout at $CEB2C6. Ice countru 2 route, room 004F BG1 origin (0,0) and layout
  ; $195.
  [405] = { offset = (MapLayout195Header & $FFFF) }
  ; 32x32-metatile layout at $CEB405. Ice countru 2 route, room 004F BG2 origin (0,0) and layout
  ; $196.
  [406] = { offset = (MapLayout196Header & $FFFF) }
  ; 4x4-metatile layout at $CEB4A8. Fire-palace-2 route, room 0159 BG1 layout $197 at metatile
  ; (7,14).
  [407] = { offset = (MapLayout197Header & $FFFF) }
  ; 11x10-metatile layout at $CEB4B3.
  [408] = { offset = (MapLayout198Header & $FFFF) }
  ; 7x14-metatile layout at $CEB4E0. Post boss village route, room 004C BG2 layout $199 at metatile
  ; (34,40).
  [409] = { offset = (MapLayout199Header & $FFFF) }
  ; 8x6-metatile layout at $CEB514. Ice countru 2 route, room 004D BG2 layout $19A at metatile
  ; (22,16). Used by 2 typed room placements.
  [410] = { offset = (MapLayout19AHeader & $FFFF) }
  ; 2x9-metatile layout at $CEB527. Fire-palace route, room 0147 BG1 layout $19B at metatile
  ; (24,19).
  [411] = { offset = (MapLayout19BHeader & $FFFF) }
  ; 2x3-metatile layout at $CEB536. Fire-palace route, room 0147 BG2 layout $19C at metatile
  ; (26,24).
  [412] = { offset = (MapLayout19CHeader & $FFFF) }
  ; 2x4-metatile layout at $CEB53B.
  [413] = { offset = (MapLayout19DHeader & $FFFF) }
  ; 2x4-metatile layout at $CEB542.
  [414] = { offset = (MapLayout19EHeader & $FFFF) }
  ; 8x18-metatile layout at $CEB549. Enter ice palace route, room 0053 BG1 layout $19F at metatile
  ; (12,0).
  [415] = { offset = (MapLayout19FHeader & $FFFF) }
  ; 2x2-metatile layout at $CEB57F. Gnome dungeon - two-switch room BG1 layout $1A0 at metatile
  ; (7,40). Used by 6 typed room placements.
  [416] = { offset = (MapPiece01A0 & $FFFF) }
  ; 32x48-metatile layout at $CEB584. Ice neko route, room 004E BG1 origin (0,0) and layout $1A1.
  ; Used by 2 typed room placements.
  [417] = { offset = (MapLayout1A1Header & $FFFF) }
  ; 6x6-metatile layout at $CEB758. Desert-rescue capture review route, room 0059 BG1 layout $1A2 at
  ; metatile (21,17).
  [418] = { offset = (MapLayout1A2Header & $FFFF) }
  ; 6x6-metatile layout at $CEB77A. Desert-rescue capture review route, room 0059 BG2 layout $1A3 at
  ; metatile (21,17).
  [419] = { offset = (MapLayout1A3Header & $FFFF) }
  ; 8x16-metatile layout at $CEB79A. Enter ice palace route, room 0053 BG2 layout $1A4 at metatile
  ; (12,0).
  [420] = { offset = (MapLayout1A4Header & $FFFF) }
  ; 2x3-metatile layout at $CEB7B0. Ice countru 2 route, room 0051 BG1 layout $1A5 at metatile
  ; (38,28).
  [421] = { offset = (MapLayout1A5Header & $FFFF) }
  ; 32x48-metatile layout at $CEB7B6. Ice neko route, room 004E BG2 origin (0,0) and layout $1A6.
  ; Used by 2 typed room placements.
  [422] = { offset = (MapLayout1A6Header & $FFFF) }
  ; 64x48-metatile layout at $CEB865. Inn to iceland route, room 0050 BG1 origin (0,0) and layout
  ; $1A7.
  [423] = { offset = (MapLayout1A7Header & $FFFF) }
  ; 64x48-metatile layout at $CEBC47. Inn to iceland route, room 0050 BG2 origin (0,0) and layout
  ; $1A8.
  [424] = { offset = (MapLayout1A8Header & $FFFF) }
  ; 48x64-metatile layout at $CEBE7A. Ice countru 2 route, room 0051 BG1 origin (0,0) and layout
  ; $1A9. Used by 3 typed room placements.
  [425] = { offset = (MapLayout1A9Header & $FFFF) }
  ; 48x64-metatile layout at $CEC1F9. Ice countru 2 route, room 0051 BG2 origin (0,0) and layout
  ; $1AA. Used by 3 typed room placements.
  [426] = { offset = (MapLayout1AAHeader & $FFFF) }
  ; 6x9-metatile layout at $CEC37A. Post boss village route, room 004C BG1 layout $1AB at metatile
  ; (33,55).
  [427] = { offset = (MapLayout1ABHeader & $FFFF) }
  ; 6x9-metatile layout at $CEC3A6. Post boss village route, room 004C BG2 layout $1AC at metatile
  ; (33,55).
  [428] = { offset = (MapLayout1ACHeader & $FFFF) }
  ; 48x56-metatile layout at $CEC3CA. Inn to iceland route, room 00E4 BG1 origin (0,0) and layout
  ; $1AD.
  [429] = { offset = (MapLayout1ADHeader & $FFFF) }
  ; 48x56-metatile layout at $CEC69E. Inn to iceland route, room 00E4 BG2 origin (0,0) and layout
  ; $1AE.
  [430] = { offset = (MapLayout1AEHeader & $FFFF) }
  ; 48x48-metatile layout at $CEC9E2. Inn to iceland route, room 012A BG1 origin (0,0) and layout
  ; $1AF.
  [431] = { offset = (MapLayout1AFHeader & $FFFF) }
  ; 48x48-metatile layout at $CECAF3. Inn to iceland route, room 012A BG2 origin (0,0) and layout
  ; $1B0.
  [432] = { offset = (MapLayout1B0Header & $FFFF) }
  ; 36x50-metatile layout at $CECD18. Ice countru 2 route, room 014C BG1 origin (0,0) and layout
  ; $1B1.
  [433] = { offset = (MapLayout1B1Header & $FFFF) }
  ; 36x50-metatile layout at $CECE53. Ice countru 2 route, room 014C BG2 origin (0,0) and layout
  ; $1B2.
  [434] = { offset = (MapLayout1B2Header & $FFFF) }
  ; 28x28-metatile layout at $CED0C9. Ice countru 2 route, room 014D BG1 origin (0,0) and layout
  ; $1B3.
  [435] = { offset = (MapLayout1B3Header & $FFFF) }
  ; 28x28-metatile layout at $CED139. Ice countru 2 route, room 014D BG2 origin (0,0) and layout
  ; $1B4.
  [436] = { offset = (MapLayout1B4Header & $FFFF) }
  ; 24x24-metatile layout at $CED1F1.
  [437] = { offset = (MapLayout1B5Header & $FFFF) }
  [438] = { offset = (MapLayout1B5Header & $FFFF) }
  [439] = { offset = (MapLayout1B5Header & $FFFF) }
  ; 40x31-metatile layout at $CED235.
  [440] = { offset = (MapLayout1B8Header & $FFFF) }
  ; 40x31-metatile layout at $CED235. Enter ice palace route, room 004B BG1 origin (0,0) and layout
  ; $1B9.
  [441] = { offset = (MapLayout1B8Header & $FFFF) }
  ; 40x31-metatile layout at $CED3B7. Enter ice palace route, room 004B BG2 origin (0,0) and layout
  ; $1BA.
  [442] = { offset = (MapLayout1BAHeader & $FFFF) }
  ; 40x40-metatile layout at $CED422. Enter ice palace route, room 0160 BG1 origin (0,0) and layout
  ; $1BB.
  [443] = { offset = (MapLayout1BBHeader & $FFFF) }
  ; 40x40-metatile layout at $CED5C7. Enter ice palace route, room 0160 BG2 origin (0,0) and layout
  ; $1BC.
  [444] = { offset = (MapLayout1BCHeader & $FFFF) }
  ; 4x6-metatile layout at $CED661.
  [445] = { offset = (MapLayout1BDHeader & $FFFF) }
  [446] = { offset = (MapLayout1BDHeader & $FFFF) }
  ; 4x6-metatile layout at $CED661. Enter ice palace route, room 0160 BG1 layout $1BF at metatile
  ; (18,17).
  [447] = { offset = (MapLayout1BDHeader & $FFFF) }
  ; 4x6-metatile layout at $CED674. Enter ice palace route, room 0160 BG2 layout $1C0 at metatile
  ; (18,17).
  [448] = { offset = (MapLayout1C0Header & $FFFF) }
  ; 3x8-metatile layout at $CED67D.
  [449] = { offset = (MapLayout1C1Header & $FFFF) }
  [450] = { offset = (MapLayout1C1Header & $FFFF) }
  [451] = { offset = (MapLayout1C1Header & $FFFF) }
  [452] = { offset = (MapLayout1C1Header & $FFFF) }
  ; 3x8-metatile layout at $CED67D. Enter ice palace route, room 0160 BG1 layout $1C5 at metatile
  ; (22,10).
  [453] = { offset = (MapLayout1C1Header & $FFFF) }
  ; 3x8-metatile layout at $CED690. Enter ice palace route, room 0160 BG2 layout $1C6 at metatile
  ; (22,10).
  [454] = { offset = (MapLayout1C6Header & $FFFF) }
  ; 20x24-metatile layout at $CED695. Ice palace room 1 route, room 0162 BG1 origin (0,0) and layout
  ; $1C7.
  [455] = { offset = (MapLayout1C7Header & $FFFF) }
  ; 20x24-metatile layout at $CED713. Ice palace room 1 route, room 0162 BG2 origin (0,0) and layout
  ; $1C8.
  [456] = { offset = (MapLayout1C8Header & $FFFF) }
  ; 7x14-metatile layout at $CED73F. Ice palace room 1 route, room 0163 BG1 layout $1C9 at metatile
  ; (8,7). Used by 2 typed room placements.
  [457] = { offset = (MapLayout1C9Header & $FFFF) }
  ; 7x12-metatile layout at $CED782. Ice palace room 1 route, room 0163 BG2 layout $1CA at metatile
  ; (9,7). Used by 2 typed room placements.
  [458] = { offset = (MapLayout1CAHeader & $FFFF) }
  ; 32x32-metatile layout at $CED798. Ice palace room 1 route, room 0163 BG1 origin (0,0) and layout
  ; $1CB.
  [459] = { offset = (MapLayout1CBHeader & $FFFF) }
  ; 32x32-metatile layout at $CED847. Ice palace room 1 route, room 0163 BG2 origin (0,0) and layout
  ; $1CC.
  [460] = { offset = (MapLayout1CCHeader & $FFFF) }
  ; 4x4-metatile layout at $CED87F. Ice palace 2 route, room 0168 BG1 layout $1CD at metatile
  ; (14,12).
  [461] = { offset = (MapLayout1CDHeader & $FFFF) }
  ; 2x2-metatile layout at $CED88E. Ice palace 2 route, room 0168 BG1 layout $1CE at metatile
  ; (15,12).
  [462] = { offset = (MapLayout1CEHeader & $FFFF) }
  ; 2x2-metatile layout at $CED894. Ice palace 2 route, room 0168 BG2 layout $1CF at metatile
  ; (15,12). Used by 2 typed room placements.
  [463] = { offset = (MapLayout1CFHeader & $FFFF) }
  ; 2x3-metatile layout at $CED89A. Ice palace 2 route, room 0168 BG1 layout $1D0 at metatile
  ; (30,9). Used by 2 typed room placements.
  [464] = { offset = (MapLayout1D0Header & $FFFF) }
  ; 2x3-metatile layout at $CED8A0. Ice palace 2 route, room 0168 BG2 layout $1D1 at metatile
  ; (15,9).
  [465] = { offset = (MapLayout1D1Header & $FFFF) }
  ; 6x3-metatile layout at $CED8A8. Ice palace 2 route, room 0168 BG1 layout $1D2 at metatile
  ; (13,26).
  [466] = { offset = (MapLayout1D2Header & $FFFF) }
  ; 32x32-metatile layout at $CED8B9. Ice palace 2 route, room 0168 BG1 origin (0,0) and layout
  ; $1D3.
  [467] = { offset = (MapLayout1D3Header & $FFFF) }
  ; 32x32-metatile layout at $CED9B6. Ice palace 2 route, room 0168 BG2 origin (0,0) and layout
  ; $1D4.
  [468] = { offset = (MapLayout1D4Header & $FFFF) }
  ; 40x40-metatile layout at $CEDA30. Ice palace 2 route, room 0167 BG1 origin (0,0) and layout
  ; $1D5.
  [469] = { offset = (MapLayout1D5Header & $FFFF) }
  ; 40x40-metatile layout at $CEDC1A. Ice palace 2 route, room 0167 BG2 origin (0,0) and layout
  ; $1D6.
  [470] = { offset = (MapLayout1D6Header & $FFFF) }
  ; 24x28-metatile layout at $CEDCDC. Ice palace 2 route, room 0169 BG1 origin (0,0) and layout
  ; $1D7.
  [471] = { offset = (MapLayout1D7Header & $FFFF) }
  ; 24x28-metatile layout at $CEDD68. Ice palace 2 route, room 0169 BG2 origin (0,0) and layout
  ; $1D8.
  [472] = { offset = (MapLayout1D8Header & $FFFF) }
  ; 32x40-metatile layout at $CEDDB1. Ice palace 2 route, room 016A BG1 origin (0,0) and layout
  ; $1D9.
  [473] = { offset = (MapLayout1D9Header & $FFFF) }
  ; 32x40-metatile layout at $CEDEF0. Ice palace 2 route, room 016A BG2 origin (0,0) and layout
  ; $1DA.
  [474] = { offset = (MapLayout1DAHeader & $FFFF) }
  ; 2x2-metatile layout at $CEDF77. Frost-gigas route, room 016D BG1 layout $1DB at metatile (7,13).
  [475] = { offset = (MapLayout1DBHeader & $FFFF) }
  ; 2x2-metatile layout at $CEDF7C. Frost-gigas route, room 016D BG2 layout $1DC at metatile (7,13).
  [476] = { offset = (MapLayout1DCHeader & $FFFF) }
  ; 3x3-metatile layout at $CEDF81. Frost-gigas route, room 016D BG1 layout $1DD at metatile (6,16).
  [477] = { offset = (MapLayout1DDHeader & $FFFF) }
  ; 5x8-metatile layout at $CEDF87.
  [478] = { offset = (MapLayout1DEHeader & $FFFF) }
  ; 5x8-metatile layout at $CEDF87. Ice palace room 1 route, room 0161 BG1 layout $1DF at metatile
  ; (8,4). Used by 4 typed room placements.
  [479] = { offset = (MapLayout1DEHeader & $FFFF) }
  ; 5x8-metatile layout at $CEDFA6. Ice palace room 1 route, room 0161 BG2 layout $1E0 at metatile
  ; (8,4). Used by 4 typed room placements.
  [480] = { offset = (MapLayout1E0Header & $FFFF) }
  ; 2x2-metatile layout at $CEDFB3. Ice palace room 1 route, room 0165 BG1 layout $1E1 at metatile
  ; (15,0). Used by 4 typed room placements.
  [481] = { offset = (MapLayout1E1Header & $FFFF) }
  ; 2x2-metatile layout at $CEDFB8. Ice palace room 1 route, room 0165 BG2 layout $1E2 at metatile
  ; (5,13). Used by 2 typed room placements.
  [482] = { offset = (MapLayout1E2Header & $FFFF) }
  ; 1x2-metatile layout at $CEDFBD. Emporers-castle-3 route, room 0182 BG1 layout $1E3 at metatile
  ; (23,7). Used by 2 typed room placements.
  [483] = { offset = (MapLayout1E3Header & $FFFF) }
  ; 50x70-metatile layout at $CEDFC1. Desert-2 capture review route, room 0062 BG1 origin (0,0) and
  ; layout $1E4. Used by 2 typed room placements.
  [484] = { offset = (MapLayout1E4Header & $FFFF) }
  ; 50x70-metatile layout at $CEE4F7. Desert-2 capture review route, room 0062 BG2 origin (0,0) and
  ; layout $1E5. Used by 2 typed room placements.
  [485] = { offset = (MapLayout1E5Header & $FFFF) }
  ; 40x30-metatile layout at $CEE6A3. Desert-2 capture review route, room 010E BG1 origin (0,0) and
  ; layout $1E6.
  [486] = { offset = (MapLayout1E6Header & $FFFF) }
  ; 40x30-metatile layout at $CEE794. Desert-2 capture review route, room 010E BG2 origin (0,0) and
  ; layout $1E7.
  [487] = { offset = (MapLayout1E7Header & $FFFF) }
  ; 30x30-metatile layout at $CEE7D4. Desert-2 capture review route, room 010F BG1 origin (0,0) and
  ; layout $1E8.
  [488] = { offset = (MapLayout1E8Header & $FFFF) }
  ; 30x30-metatile layout at $CEE8C6. Desert-2 capture review route, room 010F BG2 origin (0,0) and
  ; layout $1E9.
  [489] = { offset = (MapLayout1E9Header & $FFFF) }
  ; 40x60-metatile layout at $CEE918. Desert-boat-2 capture review route, room 013E BG1 origin (0,0)
  ; and layout $1EA.
  [490] = { offset = (MapLayout1EAHeader & $FFFF) }
  ; 40x60-metatile layout at $CEE9E5. Desert-boat-2 capture review route, room 013E BG2 origin (0,0)
  ; and layout $1EB.
  [491] = { offset = (MapLayout1EBHeader & $FFFF) }
  ; 30x20-metatile layout at $CEEA53. Desert-boat-2 capture review route, room 013F BG1 origin (0,0)
  ; and layout $1EC.
  [492] = { offset = (MapLayout1ECHeader & $FFFF) }
  ; 30x20-metatile layout at $CEEADC. Desert-boat-2 capture review route, room 013F BG2 origin (0,0)
  ; and layout $1ED.
  [493] = { offset = (MapLayout1EDHeader & $FFFF) }
  ; 40x30-metatile layout at $CEEB0F. Desert-boat-3 capture review route, room 0144 BG1 origin (0,0)
  ; and layout $1EE.
  [494] = { offset = (MapLayout1EEHeader & $FFFF) }
  ; 40x30-metatile layout at $CEEBEB. Desert-boat-3 capture review route, room 0144 BG2 origin (0,0)
  ; and layout $1EF.
  [495] = { offset = (MapLayout1EFHeader & $FFFF) }
  ; 40x30-metatile layout at $CEEC4E. Desert-boat-3 capture review route, room 0153 BG1 origin (0,0)
  ; and layout $1F0.
  [496] = { offset = (MapLayout1F0Header & $FFFF) }
  ; 40x30-metatile layout at $CEECF9. Desert-boat-3 capture review route, room 0153 BG2 origin (0,0)
  ; and layout $1F1.
  [497] = { offset = (MapLayout1F1Header & $FFFF) }
  ; 39x32-metatile layout at $CEED66. Boat-boss capture review route, room 0154 BG1 origin (0,0) and
  ; layout $1F2.
  [498] = { offset = (MapLayout1F2Header & $FFFF) }
  ; 39x32-metatile layout at $CEEE10. Boat-boss capture review route, room 0154 BG2 origin (0,0) and
  ; layout $1F3.
  [499] = { offset = (MapLayout1F3Header & $FFFF) }
  ; 64x44-metatile layout at $CEEF73.
  [500] = { offset = (MapLayout1F4Header & $FFFF) }
  ; 64x44-metatile layout at $CEF184.
  [501] = { offset = (MapLayout1F5Header & $FFFF) }
  ; 30x40-metatile layout at $CEF256. A header flag enables motif definitions.
  [502] = { offset = (MapLayout1F6Header & $FFFF) }
  ; 30x40-metatile layout at $CEF2F7.
  [503] = { offset = (MapLayout1F7Header & $FFFF) }
  ; 10x23-metatile layout at $CEF338. Matango-path. Scene research route, room 0028 BG2 layout $1F8
  ; at metatile (8,0).
  [504] = { offset = (MapLayout1F8Header & $FFFF) }
  ; 64x64-metatile layout at $CEF39A.
  [505] = { offset = (MapLayout1F9Header & $FFFF) }
  ; 64x64-metatile layout at $CEF3DD.
  [506] = { offset = (MapLayout1FAHeader & $FFFF) }
  ; 20x20-metatile layout at $CEF585. Mandala-3 route, room 016F BG1 origin (0,0) and layout $1FB.
  ; Used by 2 typed room placements.
  [507] = { offset = (MapLayout1FBHeader & $FFFF) }
  ; 26x21-metatile layout at $CEF5CF. Boss-snake. Scene research route, room 0112 BG1 origin (0,0)
  ; and layout $1FC.
  [508] = { offset = (MapLayout1FCHeader & $FFFF) }
  ; 26x21-metatile layout at $CEF620. Boss-snake. Scene research route, room 0112 BG2 origin (0,0)
  ; and layout $1FD.
  [509] = { offset = (MapLayout1FDHeader & $FFFF) }
  ; 4x2-metatile layout at $CEF6BF.
  [510] = { offset = (MapLayout1FEHeader & $FFFF) }
  ; 2x2-metatile layout at $CEF6C6.
  [511] = { offset = (MapLayout1FFHeader & $FFFF) }
  ; 64x64-metatile layout at $CEF6CC. Mandala-4 route, room 003E BG1 origin (0,0) and layout $200.
  [512] = { offset = (MapLayout200Header & $FFFF) }
  ; 64x32-metatile layout at $CEFA76. Mandala-3 route, room 003D BG1 origin (0,0) and layout $201.
  [513] = { offset = (MapLayout201Header & $FFFF) }
  ; 11x23-metatile layout at $CEFCC4. Mandala route, room 0040 BG2 layout $202 at metatile (0,36).
  ; Used by 2 typed room placements.
  [514] = { offset = (MapLayout202Header & $FFFF) }
  ; 14x12-metatile layout at $CEFD22. Mandala route, room 0040 BG2 layout $203 at metatile (0,24).
  ; Used by 7 typed room placements.
  [515] = { offset = (MapLayout203Header & $FFFF) }
  ; 56x64-metatile layout at $CEFD5D. Mandala-4 route, room 003E BG2 origin (0,0) and layout $204.
  [516] = { offset = (MapLayout204Header & $FFFF) }
  ; 42x79-metatile layout at $CEFD99. Mandala route, room 0040 BG1 origin (0,0) and layout $205.
  [517] = { offset = (MapLayout205Header & $FFFF) }
  ; 42x79-metatile layout at $CF0132. Mandala route, room 0040 BG2 origin (0,0) and layout $206.
  [518] = { offset = (MapLayout206Header & $FFFF) }
  ; 60x60-metatile layout at $CF016C.
  [519] = { offset = (MapLayout207Header & $FFFF) }
  ; 36x35-metatile layout at $CF01BF. Mandala-2 route, room 0041 BG2 origin (0,0) and layout $208.
  [520] = { offset = (MapLayout208Header & $FFFF) }
  ; 32x21-metatile layout at $CF032E. Mandala-2 route, room 0042 BG2 origin (0,0) and layout $209.
  [521] = { offset = (MapLayout209Header & $FFFF) }
  ; 50x66-metatile layout at $CF03B2. Mandala route, room 003F BG1 origin (0,0) and layout $20A.
  [522] = { offset = (MapLayout20AHeader & $FFFF) }
  ; 50x66-metatile layout at $CF071D. Mandala route, room 003F BG2 origin (0,0) and layout $20B.
  [523] = { offset = (MapLayout20BHeader & $FFFF) }
  ; 20x24-metatile layout at $CF0B66. Frost-gigas route, room 016C BG1 origin (0,0) and layout $20C.
  [524] = { offset = (MapLayout20CHeader & $FFFF) }
  ; 20x24-metatile layout at $CF0C13. Frost-gigas route, room 016C BG2 origin (0,0) and layout $20D.
  [525] = { offset = (MapLayout20DHeader & $FFFF) }
  ; 29x30-metatile layout at $CF0C4F. Northtown-ruins-4 route, room 0194 BG2 layout $20E at metatile
  ; (7,38).
  [526] = { offset = (MapLayout20EHeader & $FFFF) }
  ; 23x33-metatile layout at $CF0D75. Northern-ruins-5 route, room 0195 BG2 layout $20F at metatile
  ; (7,7). Used by 2 typed room placements.
  [527] = { offset = (MapLayout20FHeader & $FFFF) }
  ; 30x57-metatile layout at $CF0E64. Northern-ruins-5 route, room 0195 BG2 layout $210 at metatile
  ; (51,7). Used by 2 typed room placements.
  [528] = { offset = (MapLayout210Header & $FFFF) }
  ; 29x39-metatile layout at $CF103F. Northtown-ruins route, room 0190 BG1 layout $211 at metatile
  ; (6,6).
  [529] = { offset = (MapLayout211Header & $FFFF) }
  ; 30x40-metatile layout at $CF1080. Mandala-6 route, room 0012 BG1 origin (0,0) and layout $212.
  [530] = { offset = (MapLayout212Header & $FFFF) }
  ; 30x40-metatile layout at $CF1314. Mandala-6 route, room 0012 BG2 origin (0,0) and layout $213.
  [531] = { offset = (MapLayout213Header & $FFFF) }
  ; 128x48-metatile layout at $CF134E.
  [532] = { offset = (MapLayout214Header & $FFFF) }
  ; 128x48-metatile layout at $CF1A9F.
  [533] = { offset = (MapLayout215Header & $FFFF) }
  ; 40x48-metatile layout at $CF1B63. Northtown-ruins route, room 0190 BG2 layout $216 at metatile
  ; (6,6).
  [534] = { offset = (MapLayout216Header & $FFFF) }
  ; 64x48-metatile layout at $CF1E2A.
  [535] = { offset = (MapLayout217Header & $FFFF) }
  ; 64x48-metatile layout at $CF1E2A. Mandala-3 route, room 0170 BG1 origin (0,0) and layout $218.
  [536] = { offset = (MapLayout217Header & $FFFF) }
  ; 64x48-metatile layout at $CF2143. Mandala-3 route, room 0170 BG2 origin (0,0) and layout $219.
  [537] = { offset = (MapLayout219Header & $FFFF) }
  ; 40x30-metatile layout at $CF2264. Chest route, room 0171 BG1 origin (0,0) and layout $21A.
  [538] = { offset = (MapLayout21AHeader & $FFFF) }
  ; 40x30-metatile layout at $CF2381. Chest route, room 0171 BG2 origin (0,0) and layout $21B.
  [539] = { offset = (MapLayout21BHeader & $FFFF) }
  ; 2x2-metatile layout at $CF2436. Dark-palace-1 route, room 0172 BG1 layout $21C at metatile
  ; (16,11).
  [540] = { offset = (MapLayout21CHeader & $FFFF) }
  ; 40x30-metatile layout at $CF243C. Dark-palace-1 route, room 0172 BG1 origin (0,0) and layout
  ; $21D.
  [541] = { offset = (MapLayout21DHeader & $FFFF) }
  ; 40x30-metatile layout at $CF263C. Dark-palace-1 route, room 0172 BG2 origin (0,0) and layout
  ; $21E.
  [542] = { offset = (MapLayout21EHeader & $FFFF) }
  ; 20x20-metatile layout at $CF2663. Side room off the Mandala route BG1 origin (0,0) and layout
  ; $21F.
  [543] = { offset = (MapLayout21FHeader & $FFFF) }
  ; 20x20-metatile layout at $CF269E. Side room off the Mandala route BG2 origin (0,0) and layout
  ; $220.
  [544] = { offset = (MapLayout220Header & $FFFF) }
  ; 20x30-metatile layout at $CF26AD.
  [545] = { offset = (MapLayout221Header & $FFFF) }
  ; 20x30-metatile layout at $CF2756.
  [546] = { offset = (MapLayout222Header & $FFFF) }
  ; 7x4-metatile layout at $CF2773.
  [547] = { offset = (MapLayout223Header & $FFFF) }
  ; 8x8-metatile layout at $CF2780.
  [548] = { offset = (MapLayout224Header & $FFFF) }
  ; 48x50-metatile layout at $CF279B.
  [549] = { offset = (MapLayout225Header & $FFFF) }
  [550] = { offset = (MapLayout225Header & $FFFF) }
  ; 48x50-metatile layout at $CF28DC.
  [551] = { offset = (MapLayout227Header & $FFFF) }
  ; 2x2-metatile layout at $CF29EF. Fire-palace route, room 0147 BG1 layout $228 at metatile
  ; (12,15). Used by 2 typed room placements.
  [552] = { offset = (MapLayout228Header & $FFFF) }
  ; 7x10-metatile layout at $CF29F4.
  [553] = { offset = (MapLayout229Header & $FFFF) }
  ; 7x10-metatile layout at $CF29F4. Empire-1 route, room 0072 BG1 layout $22A at metatile (11,19).
  ; Used by 3 typed room placements.
  [554] = { offset = (MapLayout229Header & $FFFF) }
  ; 7x10-metatile layout at $CF2A29. Empire-1 route, room 0072 BG2 layout $22B at metatile (11,19).
  ; Used by 3 typed room placements.
  [555] = { offset = (MapLayout22BHeader & $FFFF) }
  ; 68x64-metatile layout at $CF2A53. Empire-1 route, room 0072 BG1 origin (0,0) and layout $22C.
  [556] = { offset = (MapLayout22CHeader & $FFFF) }
  ; 68x64-metatile layout at $CF2CFD. Empire-1 route, room 0072 BG2 origin (0,0) and layout $22D.
  [557] = { offset = (MapLayout22DHeader & $FFFF) }
  ; 68x64-metatile layout at $CF30D9. Sewer-1 route, room 0073 BG1 origin (0,0) and layout $22E.
  [558] = { offset = (MapLayout22EHeader & $FFFF) }
  ; 68x64-metatile layout at $CF353D. Sewer-1 route, room 0073 BG2 origin (0,0) and layout $22F.
  [559] = { offset = (MapLayout22FHeader & $FFFF) }
  ; 8x7-metatile layout at $CF3A54. Empire-1 route, room 0072 BG2 layout $230 at metatile (20,19).
  ; Used by 8 typed room placements.
  [560] = { offset = (MapLayout230Header & $FFFF) }
  ; 2x3-metatile layout at $CF3A82. Empire-1 route, room 007C BG1 layout $231 at metatile (10,10).
  ; Used by 34 typed room placements.
  [561] = { offset = (MapLayout231Header & $FFFF) }
  ; 100x90-metatile layout at $CF3A8A.
  [562] = { offset = (MapLayout232Header & $FFFF) }
  ; 100x90-metatile layout at $CF3EDC.
  [563] = { offset = (MapLayout233Header & $FFFF) }
  ; 2x5-metatile layout at $CF4087. Empire-1 route, room 007C BG1 layout $234 at metatile (6,5).
  ; Used by 20 typed room placements.
  [564] = { offset = (MapLayout234Header & $FFFF) }
  ; 100x72-metatile layout at $CF4093. Empire-1 route, room 007C BG1 origin (0,0) and layout $235.
  ; Used by 4 typed room placements.
  [565] = { offset = (MapLayout235Header & $FFFF) }
  ; 100x72-metatile layout at $CF45D6. Empire-1 route, room 007C BG2 origin (0,0) and layout $236.
  ; Used by 4 typed room placements.
  [566] = { offset = (MapLayout236Header & $FFFF) }
  ; 100x72-metatile layout at $CF47ED. Sewer-1 route, room 007A BG1 origin (0,0) and layout $237.
  ; Used by 2 typed room placements.
  [567] = { offset = (MapLayout237Header & $FFFF) }
  ; 100x72-metatile layout at $CF4BEC. Sewer-1 route, room 007A BG2 origin (0,0) and layout $238.
  ; Used by 2 typed room placements.
  [568] = { offset = (MapLayout238Header & $FFFF) }
  ; 72x72-metatile layout at $CF4D98. Empire-2 route, room 0014 BG1 origin (0,0) and layout $239.
  [569] = { offset = (MapLayout239Header & $FFFF) }
  ; 72x72-metatile layout at $CF53D6. Empire-2 route, room 0014 BG2 origin (0,0) and layout $23A.
  [570] = { offset = (MapLayout23AHeader & $FFFF) }
  ; 40x56-metatile layout at $CF5858. Northtown-1 route, room 0052 BG1 origin (0,0) and layout $23B.
  [571] = { offset = (MapLayout23BHeader & $FFFF) }
  ; 40x56-metatile layout at $CF5BF5. Northtown-1 route, room 0052 BG2 origin (0,0) and layout $23C.
  [572] = { offset = (MapLayout23CHeader & $FFFF) }
  ; 32x40-metatile layout at $CF5DE8. Emporer-castle-2 route, room 017A BG1 origin (0,0) and layout
  ; $23D.
  [573] = { offset = (MapLayout23DHeader & $FFFF) }
  ; 32x40-metatile layout at $CF5F86. Emporer-castle-2 route, room 017A BG2 origin (0,0) and layout
  ; $23E.
  [574] = { offset = (MapLayout23EHeader & $FFFF) }
  ; 40x40-metatile layout at $CF6016. Emporers-castle-3 route, room 0187 BG1 origin (0,0) and layout
  ; $23F.
  [575] = { offset = (MapLayout23FHeader & $FFFF) }
  ; 40x40-metatile layout at $CF619B. Emporers-castle-3 route, room 0187 BG2 origin (0,0) and layout
  ; $240.
  [576] = { offset = (MapLayout240Header & $FFFF) }
  ; 40x40-metatile layout at $CF627C. Emporers-castle-3 route, room 0186 BG1 origin (0,0) and layout
  ; $241.
  [577] = { offset = (MapLayout241Header & $FFFF) }
  ; 40x40-metatile layout at $CF644E. Emporers-castle-3 route, room 0186 BG2 origin (0,0) and layout
  ; $242.
  [578] = { offset = (MapLayout242Header & $FFFF) }
  ; 40x40-metatile layout at $CF6507. Emporer-castle route, room 0181 BG1 origin (0,0) and layout
  ; $243.
  [579] = { offset = (MapLayout243Header & $FFFF) }
  ; 40x40-metatile layout at $CF6693. Emporer-castle route, room 0181 BG2 origin (0,0) and layout
  ; $244.
  [580] = { offset = (MapLayout244Header & $FFFF) }
  ; 32x36-metatile layout at $CF674D. Emporer-castle route, room 0180 BG1 origin (0,0) and layout
  ; $245.
  [581] = { offset = (MapLayout245Header & $FFFF) }
  ; 32x36-metatile layout at $CF6859. Emporer-castle route, room 0180 BG2 origin (0,0) and layout
  ; $246.
  [582] = { offset = (MapLayout246Header & $FFFF) }
  ; 36x36-metatile layout at $CF68E7. Emporer-castle route, room 017C BG1 origin (0,0) and layout
  ; $247.
  [583] = { offset = (MapLayout247Header & $FFFF) }
  ; 36x36-metatile layout at $CF6A7F. Emporer-castle route, room 017C BG2 origin (0,0) and layout
  ; $248.
  [584] = { offset = (MapLayout248Header & $FFFF) }
  ; 3x5-metatile layout at $CF6B2D. Emporer-castle route, room 017C BG1 layout $249 at metatile
  ; (18,16).
  [585] = { offset = (MapLayout249Header & $FFFF) }
  ; 3x4-metatile layout at $CF6B32. Emporer-castle route, room 017C BG2 layout $24A at metatile
  ; (18,16).
  [586] = { offset = (MapLayout24AHeader & $FFFF) }
  ; 48x36-metatile layout at $CF6B37. Emporers-castle-3 route, room 0064 BG1 origin (0,0) and layout
  ; $24B.
  [587] = { offset = (MapLayout24BHeader & $FFFF) }
  ; 48x36-metatile layout at $CF6CA2. Emporers-castle-3 route, room 0064 BG2 origin (0,0) and layout
  ; $24C. Used by 2 typed room placements.
  [588] = { offset = (MapLayout24CHeader & $FFFF) }
  ; 25x14-metatile layout at $CF6CF0. Northtown-ruins route, room 0196 BG2 layout $24D at metatile
  ; (7,7). Used by 3 typed room placements.
  [589] = { offset = (MapLayout24DHeader & $FFFF) }
  ; 11x19-metatile layout at $CF6D44. Northtown-ruins route, room 0196 BG2 layout $24E at metatile
  ; (7,32). Used by 2 typed room placements.
  [590] = { offset = (MapLayout24EHeader & $FFFF) }
  ; 8x13-metatile layout at $CF6DB1.
  [591] = { offset = (MapLayout24FHeader & $FFFF) }
  ; 9x13-metatile layout at $CF6DEC. Northtown-ruins-3 route, room 0193 BG2 layout $250 at metatile
  ; (7,7).
  [592] = { offset = (MapLayout250Header & $FFFF) }
  ; 61x17-metatile layout at $CF6E2C. Northtown-ruins-3 route, room 0191 BG2 layout $251 at metatile
  ; (7,69).
  [593] = { offset = (MapLayout251Header & $FFFF) }
  ; 8x15-metatile layout at $CF6F59. Northtown-ruins-3 route, room 0193 BG2 layout $252 at metatile
  ; (61,61).
  [594] = { offset = (MapLayout252Header & $FFFF) }
  ; 38x41-metatile layout at $CF6F90. Northtown-ruins-3 route, room 0193 BG2 layout $253 at metatile
  ; (7,31).
  [595] = { offset = (MapLayout253Header & $FFFF) }
  ; 14x15-metatile layout at $CF7176. Northtown-ruins-4 route, room 0194 BG2 layout $254 at metatile
  ; (21,52).
  [596] = { offset = (MapLayout254Header & $FFFF) }
  ; 24x36-metatile layout at $CF71A4. Emporers-castle-3 route, room 0182 BG1 origin (0,0) and layout
  ; $255.
  [597] = { offset = (MapLayout255Header & $FFFF) }
  ; 24x36-metatile layout at $CF72D6. Emporers-castle-3 route, room 0182 BG2 origin (0,0) and layout
  ; $256.
  [598] = { offset = (MapLayout256Header & $FFFF) }
  ; 24x40-metatile layout at $CF736F. Emporer-castle route, room 0183 BG1 origin (0,0) and layout
  ; $257.
  [599] = { offset = (MapLayout257Header & $FFFF) }
  ; 24x40-metatile layout at $CF74DA. Emporer-castle route, room 0183 BG2 origin (0,0) and layout
  ; $258.
  [600] = { offset = (MapLayout258Header & $FFFF) }
  ; 22x48-metatile layout at $CF7595.
  [601] = { offset = (MapLayout259Header & $FFFF) }
  ; 40x36-metatile layout at $CF7655. Emporers-castle-3 route, room 0185 BG1 origin (0,0) and layout
  ; $25A.
  [602] = { offset = (MapLayout25AHeader & $FFFF) }
  ; 40x36-metatile layout at $CF7796. Emporers-castle-3 route, room 0185 BG2 origin (0,0) and layout
  ; $25B.
  [603] = { offset = (MapLayout25BHeader & $FFFF) }
  ; 2x2-metatile layout at $CF782B. Emporer-castle route, room 0179 BG1 layout $25C at metatile
  ; (15,16).
  [604] = { offset = (MapLayout25CHeader & $FFFF) }
  ; 22x48-metatile layout at $CF7830.
  [605] = { offset = (MapLayout25DHeader & $FFFF) }
  ; 32x28-metatile layout at $CF78CC. Emporer-castle route, room 0179 BG1 origin (0,0) and layout
  ; $25E.
  [606] = { offset = (MapLayout25EHeader & $FFFF) }
  ; 32x28-metatile layout at $CF79A4. Emporer-castle route, room 0179 BG2 origin (0,0) and layout
  ; $25F.
  [607] = { offset = (MapLayout25FHeader & $FFFF) }
  ; 40x96-metatile layout at $CF7A2F. Northtown-1 route, room 0015 BG1 origin (0,0) and layout $260.
  [608] = { offset = (MapLayout260Header & $FFFF) }
  ; 40x96-metatile layout at $CF7F31. Northtown-1 route, room 0015 BG2 origin (0,0) and layout $261.
  [609] = { offset = (MapLayout261Header & $FFFF) }
  ; 111x111-metatile layout at $CF8356.
  [610] = { offset = (MapLayout262Header & $FFFF) }
  ; 111x111-metatile layout at $CF8356. Pandora ruins side rooms BG2 origin (0,0) and layout $263.
  ; Used by 9 typed room placements.
  [611] = { offset = (MapLayout262Header & $FFFF) }
  ; 11x19-metatile layout at $CF841B. Northtown-ruins route, room 0196 BG2 layout $264 at metatile
  ; (28,32). Used by 5 typed room placements.
  [612] = { offset = (MapLayout264Header & $FFFF) }
  ; 5x21-metatile layout at $CF8480. Northtown-ruins route, room 0190 BG2 layout $265 at metatile
  ; (40,62). Used by 3 typed room placements.
  [613] = { offset = (MapLayout265Header & $FFFF) }
  ; 1x2-metatile layout at $CF84AF. Northtown-ruins-3 route, room 0193 BG2 layout $266 at metatile
  ; (48,49). Used by 2 typed room placements.
  [614] = { offset = (MapLayout266Header & $FFFF) }
  ; 7x4-metatile layout at $CF84B3. Northtown-ruins-3 route, room 0193 BG2 layout $267 at metatile
  ; (10,39).
  [615] = { offset = (MapLayout267Header & $FFFF) }
  ; 8x24-metatile layout at $CF84C2. Northtown-ruins-3 route, room 0193 BG2 layout $268 at metatile
  ; (90,70).
  [616] = { offset = (MapLayout268Header & $FFFF) }
  ; 15x19-metatile layout at $CF851E. Northtown-ruins route, room 0190 BG2 layout $269 at metatile
  ; (7,62). Used by 3 typed room placements.
  [617] = { offset = (MapLayout269Header & $FFFF) }
  ; 31x12-metatile layout at $CF858A. Northtown-ruins-3 route, room 0193 BG2 layout $26A at metatile
  ; (7,84).
  [618] = { offset = (MapLayout26AHeader & $FFFF) }
  ; 22x30-metatile layout at $CF8606. Northern-ruins-5 route, room 0197 BG1 origin (0,0) and layout
  ; $26B. Used by 2 typed room placements.
  [619] = { offset = (MapLayout26BHeader & $FFFF) }
  ; 22x32-metatile layout at $CF86A2. Northern-ruins-6 route, room 0198 BG2 origin (0,0) and layout
  ; $26C.
  [620] = { offset = (MapLayout26CHeader & $FFFF) }
  ; 3x3-metatile layout at $CF876F. Northtown-ruins-3 route, room 0193 BG2 layout $26D at metatile
  ; (33,56).
  [621] = { offset = (MapLayout26DHeader & $FFFF) }
  ; 70x70-metatile layout at $CF8777.
  [622] = { offset = (MapLayout26EHeader & $FFFF) }
  ; 70x70-metatile layout at $CF8B34.
  [623] = { offset = (MapLayout26FHeader & $FFFF) }
  ; 32x38-metatile layout at $CF8F4B.
  [624] = { offset = (MapLayout270Header & $FFFF) }
  [625] = { offset = (MapLayout270Header & $FFFF) }
  ; 32x38-metatile layout at $CF90BE.
  [626] = { offset = (MapLayout272Header & $FFFF) }
  ; 54x40-metatile layout at $CF935B.
  [627] = { offset = (MapLayout273Header & $FFFF) }
  ; 54x40-metatile layout at $CF9510.
  [628] = { offset = (MapLayout274Header & $FFFF) }
  ; 6x10-metatile layout at $CF95D9.
  [629] = { offset = (MapLayout275Header & $FFFF) }
  ; 6x10-metatile layout at $CF960B.
  [630] = { offset = (MapLayout276Header & $FFFF) }
  ; 6x10-metatile layout at $CF962B.
  [631] = { offset = (MapLayout277Header & $FFFF) }
  ; 6x10-metatile layout at $CF9653.
  [632] = { offset = (MapLayout278Header & $FFFF) }
  ; 6x10-metatile layout at $CF966D.
  [633] = { offset = (MapLayout279Header & $FFFF) }
  ; 6x10-metatile layout at $CF9672.
  [634] = { offset = (MapLayout27AHeader & $FFFF) }
  ; 32x32-metatile layout at $CF967A.
  [635] = { offset = (MapLayout27BHeader & $FFFF) }
  ; 32x32-metatile layout at $CF97F0.
  [636] = { offset = (MapLayout27CHeader & $FFFF) }
  ; 4x3-metatile layout at $CF98A4.
  [637] = { offset = (MapLayout27DHeader & $FFFF) }
  ; 4x4-metatile layout at $CF98B2.
  [638] = { offset = (MapLayout27EHeader & $FFFF) }
  ; 30x30-metatile layout at $CF98B9.
  [639] = { offset = (MapLayout27FHeader & $FFFF) }
  ; 30x30-metatile layout at $CF995F.
  [640] = { offset = (MapLayout280Header & $FFFF) }
  ; 30x40-metatile layout at $CF9989.
  [641] = { offset = (MapLayout281Header & $FFFF) }
  ; 48x48-metatile layout at $CF9A1B. Room $016 BG1 origin (0,0) and layout $282.
  [642] = { offset = (MapLayout282Header & $FFFF) }
  ; 48x48-metatile layout at $CF9C5A. Room $016 BG2 origin (0,0) and layout $283.
  [643] = { offset = (MapLayout283Header & $FFFF) }
  ; 56x48-metatile layout at $CF9E44. Flammie-flying route, room 01C0 BG1 origin (0,0) and layout
  ; $284.
  [644] = { offset = (MapLayout284Header & $FFFF) }
  ; 56x48-metatile layout at $CFA0EE. Flammie-flying route, room 01C0 BG2 origin (0,0) and layout
  ; $285.
  [645] = { offset = (MapLayout285Header & $FFFF) }
  ; 20x48-metatile layout at $CFA34F.
  [646] = { offset = (MapLayout286Header & $FFFF) }
  ; 20x48-metatile layout at $CFA493.
  [647] = { offset = (MapLayout287Header & $FFFF) }
  ; 48x48-metatile layout at $CFA55B.
  [648] = { offset = (MapLayout288Header & $FFFF) }
  ; 48x48-metatile layout at $CFA7F6.
  [649] = { offset = (MapLayout289Header & $FFFF) }
  ; 48x96-metatile layout at $CFA98E.
  [650] = { offset = (MapLayout28AHeader & $FFFF) }
  ; 48x96-metatile layout at $CFAD61.
  [651] = { offset = (MapLayout28BHeader & $FFFF) }
  ; 100x90-metatile layout at $CFAF97.
  [652] = { offset = (MapLayout28CHeader & $FFFF) }
  ; 100x90-metatile layout at $CFB6A1.
  [653] = { offset = (MapLayout28DHeader & $FFFF) }
  ; 100x90-metatile layout at $CFB983. Lighthouse doorway arrival room BG1 origin (0,0) and layout
  ; $28E. Used by 2 typed room placements.
  [654] = { offset = (MapLayout28EHeader & $FFFF) }
  ; 100x90-metatile layout at $CFC101. Lighthouse doorway arrival room BG2 origin (0,0) and layout
  ; $28F. Used by 2 typed room placements.
  [655] = { offset = (MapLayout28FHeader & $FFFF) }
  ; 2x2-metatile layout at $CFC4DA. Lighthouse doorway arrival room BG1 layout $290 at metatile
  ; (40,46).
  [656] = { offset = (MapLayout290Header & $FFFF) }
  ; 2x2-metatile layout at $CFC4E0. Lighthouse doorway arrival room BG1 layout $291 at metatile
  ; (34,46).
  [657] = { offset = (MapLayout291Header & $FFFF) }
  ; 2x2-metatile layout at $CFC4E6. Lighthouse doorway arrival room BG1 layout $292 at metatile
  ; (37,46).
  [658] = { offset = (MapLayout292Header & $FFFF) }
  ; 2x2-metatile layout at $CFC4EC. Lighthouse doorway arrival room BG1 layout $293 at metatile
  ; (31,46).
  [659] = { offset = (MapLayout293Header & $FFFF) }
  ; 2x3-metatile layout at $CFC4F2.
  [660] = { offset = (MapLayout294Header & $FFFF) }
  ; 2x3-metatile layout at $CFC4F6.
  [661] = { offset = (MapLayout295Header & $FFFF) }
  ; 4x3-metatile layout at $CFC4FE.
  [662] = { offset = (MapLayout296Header & $FFFF) }
  ; 40x40-metatile layout at $CFC50C.
  [663] = { offset = (MapLayout297Header & $FFFF) }
  ; 40x40-metatile layout at $CFC687.
  [664] = { offset = (MapLayout298Header & $FFFF) }
  ; 3x5-metatile layout at $CFC74C.
  [665] = { offset = (MapLayout299Header & $FFFF) }
  ; 3x5-metatile layout at $CFC755.
  [666] = { offset = (MapLayout29AHeader & $FFFF) }
  ; 50x70-metatile layout at $CFC75E.
  [667] = { offset = (MapLayout29BHeader & $FFFF) }
  ; 50x70-metatile layout at $CFC94E.
  [668] = { offset = (MapLayout29CHeader & $FFFF) }
  ; 48x32-metatile layout at $CFCAE5.
  [669] = { offset = (MapLayout29DHeader & $FFFF) }
  ; 48x32-metatile layout at $CFCBF8.
  [670] = { offset = (MapLayout29EHeader & $FFFF) }
  ; 50x60-metatile layout at $CFCCA9.
  [671] = { offset = (MapLayout29FHeader & $FFFF) }
  ; 50x60-metatile layout at $CFCF4A.
  [672] = { offset = (MapLayout2A0Header & $FFFF) }
  ; 50x70-metatile layout at $CFD0C0.
  [673] = { offset = (MapLayout2A1Header & $FFFF) }
  ; 50x70-metatile layout at $CFD3E7.
  [674] = { offset = (MapLayout2A2Header & $FFFF) }
  ; 2x2-metatile layout at $CFD537.
  [675] = { offset = (MapLayout2A3Header & $FFFF) }
  ; 2x4-metatile layout at $CFD53D.
  [676] = { offset = (MapLayout2A4Header & $FFFF) }
  ; 2x2-metatile layout at $CFD546.
  [677] = { offset = (MapLayout2A5Header & $FFFF) }
  ; 50x60-metatile layout at $CFD54A.
  [678] = { offset = (MapLayout2A6Header & $FFFF) }
  ; 50x60-metatile layout at $CFD767.
  [679] = { offset = (MapLayout2A7Header & $FFFF) }
  ; 2x3-metatile layout at $CFD900.
  [680] = { offset = (MapLayout2A8Header & $FFFF) }
  ; 2x2-metatile layout at $CFD906.
  [681] = { offset = (MapLayout2A9Header & $FFFF) }
  ; 50x48-metatile layout at $CFD90C.
  [682] = { offset = (MapLayout2AAHeader & $FFFF) }
  ; 50x48-metatile layout at $CFDB96.
  [683] = { offset = (MapLayout2ABHeader & $FFFF) }
  ; 3x2-metatile layout at $CFDD3A.
  [684] = { offset = (MapLayout2ACHeader & $FFFF) }
  ; 2x4-metatile layout at $CFDD3E.
  [685] = { offset = (MapLayout2ADHeader & $FFFF) }
  ; 2x4-metatile layout at $CFDD42.
  [686] = { offset = (MapLayout2AEHeader & $FFFF) }
  ; 50x60-metatile layout at $CFDD4C.
  [687] = { offset = (MapLayout2AFHeader & $FFFF) }
  ; 50x60-metatile layout at $CFDF15.
  [688] = { offset = (MapLayout2B0Header & $FFFF) }
  ; 4x3-metatile layout at $CFE01C.
  [689] = { offset = (MapLayout2B1Header & $FFFF) }
  ; 2x3-metatile layout at $CFE02A.
  [690] = { offset = (MapLayout2B2Header & $FFFF) }
  ; 3x3-metatile layout at $CFE02E.
  [691] = { offset = (MapLayout2B3Header & $FFFF) }
  ; 5x4-metatile layout at $CFE038.
  [692] = { offset = (MapLayout2B4Header & $FFFF) }
  ; 40x40-metatile layout at $CFE046. Fire-palace-3 route, room 00F0 BG1 origin (0,0) and layout
  ; $2B5.
  [693] = { offset = (MapLayout2B5Header & $FFFF) }
  ; 40x40-metatile layout at $CFE0E5. Fire-palace-3 route, room 00F0 BG2 origin (0,0) and layout
  ; $2B6.
  [694] = { offset = (MapLayout2B6Header & $FFFF) }
  ; 2x2-metatile layout at $CFE156.
  [695] = { offset = (MapLayout2B7Header & $FFFF) }
  ; 2x2-metatile layout at $CFE156. Fire-palace-3 route, room 00F0 BG1 layout $2B8 at metatile
  ; (7,14). Used by 13 typed room placements.
  [696] = { offset = (MapLayout2B7Header & $FFFF) }
  ; 2x2-metatile layout at $CFE15C.
  [697] = { offset = (MapLayout2B9Header & $FFFF) }
  ; 2x2-metatile layout at $CFE162. Fire-palace-3 route, room 00F0 BG1 layout $2BA at metatile
  ; (36,26). Used by 2 typed room placements.
  [698] = { offset = (MapLayout2BAHeader & $FFFF) }
  ; 4x2-metatile layout at $CFE168. Fire-palace-3 route, room 00F0 BG1 layout $2BB at metatile
  ; (14,22).
  [699] = { offset = (MapLayout2BBHeader & $FFFF) }
  ; 4x6-metatile layout at $CFE16C. Fire-palace-3 route, room 00F0 BG2 layout $2BC at metatile
  ; (14,18).
  [700] = { offset = (MapLayout2BCHeader & $FFFF) }
  ; 4x4-metatile layout at $CFE182. Fire-palace-3 route, room 00F0 BG2 layout $2BD at metatile
  ; (14,20).
  [701] = { offset = (MapLayout2BDHeader & $FFFF) }
  ; 4x2-metatile layout at $CFE190. Fire-palace-3 route, room 00F0 BG2 layout $2BE at metatile
  ; (14,22).
  [702] = { offset = (MapLayout2BEHeader & $FFFF) }
  ; 4x3-metatile layout at $CFE194. Fire-palace-3 route, room 00F0 BG1 layout $2BF at metatile
  ; (14,21).
  [703] = { offset = (MapLayout2BFHeader & $FFFF) }
  ; 4x6-metatile layout at $CFE1A2. Fire-palace-3 route, room 00F0 BG1 layout $2C0 at metatile
  ; (14,18).
  [704] = { offset = (MapLayout2C0Header & $FFFF) }
  ; 2x2-metatile layout at $CFE1BB. Fire-palace-3 route, room 00F0 BG2 layout $2C1 at metatile
  ; (15,22).
  [705] = { offset = (MapLayout2C1Header & $FFFF) }
  ; 4x9-metatile layout at $CFE1C1. Fire-palace-3 route, room 00F0 BG1 layout $2C2 at metatile
  ; (14,15).
  [706] = { offset = (MapLayout2C2Header & $FFFF) }
  ; 4x5-metatile layout at $CFE1E4. Fire-palace-3 route, room 00F0 BG2 layout $2C3 at metatile
  ; (14,19).
  [707] = { offset = (MapLayout2C3Header & $FFFF) }
  ; 2x2-metatile layout at $CFE1F0.
  [708] = { offset = (MapLayout2C4Header & $FFFF) }
  ; 2x3-metatile layout at $CFE1F5. Fire-palace-3 route, room 00F0 BG1 layout $2C5 at metatile
  ; (7,14). Used by 13 typed room placements.
  [709] = { offset = (MapLayout2C5Header & $FFFF) }
  ; 30x30-metatile layout at $CFE1FD. Fire Palace side room BG1 origin (0,0) and layout $2C6.
  [710] = { offset = (MapLayout2C6Header & $FFFF) }
  ; 2x2-metatile layout at $CFE23F. Lighthouse doorway arrival room BG1 layout $2C7 at metatile
  ; (35,54). Used by 4 typed room placements.
  [711] = { offset = (MapLayout2C7Header & $FFFF) }
  ; 32x32-metatile layout at $CFE243.
  [712] = { offset = (MapLayout2C8Header & $FFFF) }
  ; 32x32-metatile layout at $CFE39D.
  [713] = { offset = (MapLayout2C9Header & $FFFF) }
  ; 2x4-metatile layout at $CFE3C7.
  [714] = { offset = (MapLayout2CAHeader & $FFFF) }
  ; 2x3-metatile layout at $CFE3CF.
  [715] = { offset = (MapLayout2CBHeader & $FFFF) }
  ; 2x2-metatile layout at $CFE3D6.
  [716] = { offset = (MapLayout2CCHeader & $FFFF) }
  ; 30x30-metatile layout at $CFE3DA. Fire Palace side room BG2 origin (0,0) and layout $2CD.
  [717] = { offset = (MapLayout2CDHeader & $FFFF) }
  ; 24x32-metatile layout at $CFE3F1.
  [718] = { offset = (MapLayout2CEHeader & $FFFF) }
  [719] = { offset = (MapLayout2CEHeader & $FFFF) }
  [720] = { offset = (MapLayout2CEHeader & $FFFF) }
  ; 24x32-metatile layout at $CFE4C3.
  [721] = { offset = (MapLayout2D1Header & $FFFF) }
  ; 2x2-metatile layout at $CFE540. Northtown-1 route, room 0052 BG1 layout $2D2 at metatile
  ; (19,33).
  [722] = { offset = (MapLayout2D2Header & $FFFF) }
  ; 2x2-metatile layout at $CFE544. Northtown-1 route, room 0052 BG2 layout $2D3 at metatile
  ; (19,33).
  [723] = { offset = (MapLayout2D3Header & $FFFF) }
  ; 2x2-metatile layout at $CFE549. Mandala-3 route, room 0170 BG1 layout $2D4 at metatile (19,14).
  [724] = { offset = (MapLayout2D4Header & $FFFF) }
  ; 2x2-metatile layout at $CFE54F. Mandala-3 route, room 0170 BG2 layout $2D5 at metatile (19,14).
  [725] = { offset = (MapLayout2D5Header & $FFFF) }
  ; 11x8-metatile layout at $CFE553.
  [726] = { offset = (MapLayout2D6Header & $FFFF) }
  ; 11x8-metatile layout at $CFE587.
  [727] = { offset = (MapLayout2D7Header & $FFFF) }
  ; 32x32-metatile layout at $CFE5A9.
  [728] = { offset = (MapLayout2D8Header & $FFFF) }
  [729] = { offset = (MapLayout2D8Header & $FFFF) }
  [730] = { offset = (MapLayout2D8Header & $FFFF) }
  [731] = { offset = (MapLayout2D8Header & $FFFF) }
  [732] = { offset = (MapLayout2D8Header & $FFFF) }
  ; 32x32-metatile layout at $CFE6B5.
  [733] = { offset = (MapLayout2DDHeader & $FFFF) }
  ; 4x52-metatile layout at $CFE742.
  [734] = { offset = (MapLayout2DEHeader & $FFFF) }
  [735] = { offset = (MapLayout2DEHeader & $FFFF) }
  [736] = { offset = (MapLayout2DEHeader & $FFFF) }
  ; 5x43-metatile layout at $CFE749.
  [737] = { offset = (MapLayout2E1Header & $FFFF) }
  ; 6x38-metatile layout at $CFE773.
  [738] = { offset = (MapLayout2E2Header & $FFFF) }
  ; 4x5-metatile layout at $CFE7C4.
  [739] = { offset = (MapLayout2E3Header & $FFFF) }
  ; 4x5-metatile layout at $CFE7D0.
  [740] = { offset = (MapLayout2E4Header & $FFFF) }
  ; 114x128-metatile layout at $CFE7E3.
  [741] = { offset = (MapLayout2E5Header & $FFFF) }
  [742] = { offset = (MapLayout2E5Header & $FFFF) }
  [743] = { offset = (MapLayout2E5Header & $FFFF) }
  [744] = { offset = (MapLayout2E5Header & $FFFF) }
  [745] = { offset = (MapLayout2E5Header & $FFFF) }
  [746] = { offset = (MapLayout2E5Header & $FFFF) }
  [747] = { offset = (MapLayout2E5Header & $FFFF) }
  [748] = { offset = (MapLayout2E5Header & $FFFF) }
  [749] = { offset = (MapLayout2E5Header & $FFFF) }
  [750] = { offset = (MapLayout2E5Header & $FFFF) }
  [751] = { offset = (MapLayout2E5Header & $FFFF) }
  [752] = { offset = (MapLayout2E5Header & $FFFF) }
  ; 36x36-metatile layout at $CFFCDE.
  [753] = { offset = (MapLayout2F1Header & $FFFF) }
  ; 117x64-metatile layout at $CFFCFE. A header flag enables motif definitions.
  [754] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [755] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [756] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [757] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [758] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [759] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [760] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [761] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [762] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [763] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [764] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [765] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [766] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  [767] = { offset = (StoredMapPiece2E5FinalThreeCommandsCopy & $FFFF) }
  ; 21x32-metatile layout at $CC0C00.
  [768] = { offset = (RoomMapPiece300 & $FFFF) }
  ; 21x32-metatile layout at $CC0C81. Clouds and Mana Tree BG2 layout $301 at metatile (0,16).
  [769] = { offset = (IntroMapPiece0301 & $FFFF) }
  ; 88x79-metatile layout at $CC0D76.
  [770] = { offset = (RoomMapPiece302 & $FFFF) }
  ; 88x79-metatile layout at $CC0F50.
  [771] = { offset = (RoomMapPiece303 & $FFFF) }
  ; 42x63-metatile layout at $CC1429.
  [772] = { offset = (RoomMapPiece304 & $FFFF) }
  ; 42x63-metatile layout at $CC14F0.
  [773] = { offset = (RoomMapPiece305 & $FFFF) }
  ; 23x31-metatile layout at $CC167B.
  [774] = { offset = (RoomMapPiece306 & $FFFF) }
  ; 23x31-metatile layout at $CC16EE.
  [775] = { offset = (RoomMapPiece307 & $FFFF) }
  ; 40x40-metatile layout at $CC17AF.
  [776] = { offset = (RoomMapPiece308 & $FFFF) }
  [777] = { offset = (RoomMapPiece308 & $FFFF) }
  [778] = { offset = (RoomMapPiece308 & $FFFF) }
  ; 36x36-metatile layout at $CC1852.
  [779] = { offset = (RoomMapPiece30B & $FFFF) }
  ; 30x30-metatile layout at $CC19D0.
  [780] = { offset = (RoomMapPiece30C & $FFFF) }
  ; 30x30-metatile layout at $CC1A73.
  [781] = { offset = (RoomMapPiece30D & $FFFF) }
  ; 4x2-metatile layout at $CC1B0A.
  [782] = { offset = (RoomMapPiece30E & $FFFF) }
  ; 5x5-metatile layout at $CC1B14.
  [783] = { offset = (RoomMapPiece30F & $FFFF) }
  [784] = { offset = (RoomMapPiece30F & $FFFF) }
  [785] = { offset = (RoomMapPiece30F & $FFFF) }
  ; 5x5-metatile layout at $CC1B27.
  [786] = { offset = (RoomMapPiece312 & $FFFF) }
  ; 7x9-metatile layout at $CC1B3E.
  [787] = { offset = (RoomMapPiece313 & $FFFF) }
  ; 5x11-metatile layout at $CC1B77.
  [788] = { offset = (RoomMapPiece314 & $FFFF) }
  ; 11x9-metatile layout at $CC1BAD.
  [789] = { offset = (RoomMapPiece315 & $FFFF) }
  ; 8x7-metatile layout at $CC1BF7.
  [790] = { offset = (RoomMapPiece316 & $FFFF) }
  ; 7x4-metatile layout at $CC1C20.
  [791] = { offset = (RoomMapPiece317 & $FFFF) }
  ; 3x5-metatile layout at $CC1C3A.
  [792] = { offset = (RoomMapPiece318 & $FFFF) }
  ; 9x10-metatile layout at $CC1C4A.
  [793] = { offset = (RoomMapPiece319 & $FFFF) }
  ; 3x9-metatile layout at $CC1C98.
  [794] = { offset = (RoomMapPiece31A & $FFFF) }
  ; 2x2-metatile layout at $CC1C9D.
  [795] = { offset = (RoomMapPiece31B & $FFFF) }
  ; 40x50-metatile layout at $CC1CA3.
  [796] = { offset = (RoomMapPiece31C & $FFFF) }
  ; 40x50-metatile layout at $CC1DF9.
  [797] = { offset = (RoomMapPiece31D & $FFFF) }
  ; 40x50-metatile layout at $CC1F63.
  [798] = { offset = (RoomMapPiece31E & $FFFF) }
  ; 40x40-metatile layout at $CC1FF8.
  [799] = { offset = (RoomMapPiece31F & $FFFF) }
  ; 40x40-metatile layout at $CC218F.
  [800] = { offset = (RoomMapPiece320 & $FFFF) }
  ; 40x40-metatile layout at $CC2220.
  [801] = { offset = (RoomMapPiece321 & $FFFF) }
  ; 40x40-metatile layout at $CC2406.
  [802] = { offset = (RoomMapPiece322 & $FFFF) }
  ; 50x50-metatile layout at $CC24BD.
  [803] = { offset = (RoomMapPiece323 & $FFFF) }
  ; 50x50-metatile layout at $CC26EB.
  [804] = { offset = (RoomMapPiece324 & $FFFF) }
  ; 50x50-metatile layout at $CC27BC. Pure Land connecting passage BG1 origin (0,0) and layout $325.
  [805] = { offset = (RoomMapPiece325 & $FFFF) }
  ; 50x50-metatile layout at $CC291F. Pure Land connecting passage BG2 origin (0,0) and layout $326.
  [806] = { offset = (RoomMapPiece326 & $FFFF) }
  ; 40x50-metatile layout at $CC29C0.
  [807] = { offset = (RoomMapPiece327 & $FFFF) }
  ; 40x50-metatile layout at $CC2B48.
  [808] = { offset = (RoomMapPiece328 & $FFFF) }
  ; 8x6-metatile layout at $CC2BDF.
  [809] = { offset = (RoomMapPiece329 & $FFFF) }
  ; 2x4-metatile layout at $CC2C0B.
  [810] = { offset = (RoomMapPiece32A & $FFFF) }
  ; 5x5-metatile layout at $CC2C12.
  [811] = { offset = (RoomMapPiece32B & $FFFF) }
  ; 7x9-metatile layout at $CC2C28.
  [812] = { offset = (RoomMapPiece32C & $FFFF) }
  ; 4x8-metatile layout at $CC2C61.
  [813] = { offset = (RoomMapPiece32D & $FFFF) }
  ; 12x7-metatile layout at $CC2C7B.
  [814] = { offset = (RoomMapPiece32E & $FFFF) }
  ; 3x2-metatile layout at $CC2CA2.
  [815] = { offset = (RoomMapPiece32F & $FFFF) }
  ; 3x8-metatile layout at $CC2CAA.
  [816] = { offset = (RoomMapPiece330 & $FFFF) }
  ; 9x7-metatile layout at $CC2CC4.
  [817] = { offset = (RoomMapPiece331 & $FFFF) }
  ; 9x9-metatile layout at $CC2CFC.
  [818] = { offset = (RoomMapPiece332 & $FFFF) }
  ; 36x36-metatile layout at $CC2D3A.
  [819] = { offset = (RoomMapPiece333 & $FFFF) }
  ; 36x36-metatile layout at $CC2E01.
  [820] = { offset = (RoomMapPiece334 & $FFFF) }
  ; 36x36-metatile layout at $CC2E76.
  [821] = { offset = (RoomMapPiece335 & $FFFF) }
  ; 36x36-metatile layout at $CC3000.
  [822] = { offset = (RoomMapPiece336 & $FFFF) }
  ; 36x36-metatile layout at $CC30BE.
  [823] = { offset = (RoomMapPiece337 & $FFFF) }
  ; 36x36-metatile layout at $CC31D9.
  [824] = { offset = (RoomMapPiece338 & $FFFF) }
  ; 4x10-metatile layout at $CC3268. Pure Land chest side room BG1 layout $339 at metatile (14,13).
  [825] = { offset = (RoomMapPiece339 & $FFFF) }
  ; 11x18-metatile layout at $CC328C.
  [826] = { offset = (RoomMapPiece33A & $FFFF) }
  ; 11x11-metatile layout at $CC3326.
  [827] = { offset = (RoomMapPiece33B & $FFFF) }
  ; 11x14-metatile layout at $CC338C.
  [828] = { offset = (RoomMapPiece33C & $FFFF) }
  ; 3x3-metatile layout at $CC33AE.
  [829] = { offset = (RoomMapPiece33D & $FFFF) }
  ; 4x3-metatile layout at $CC33B9.
  [830] = { offset = (RoomMapPiece33E & $FFFF) }
  ; 50x70-metatile layout at $CC33C4.
  [831] = { offset = (RoomMapPiece33F & $FFFF) }
  ; 50x70-metatile layout at $CC3972.
  [832] = { offset = (RoomMapPiece340 & $FFFF) }
  ; 32x40-metatile layout at $CC3C6F. Pure Land chest side room BG1 origin (0,0) and layout $341.
  [833] = { offset = (RoomMapPiece341 & $FFFF) }
  ; 32x40-metatile layout at $CC3D17. Pure Land chest side room BG2 origin (0,0) and layout $342.
  [834] = { offset = (RoomMapPiece342 & $FFFF) }
  ; 36x34-metatile layout at $CC3D6E. Mana Fortress interior BG1 origin (0,0) and layout $343.
  [835] = { offset = (IntroMapPiece0343 & $FFFF) }
  ; 36x34-metatile layout at $CC3E78. Mana Fortress interior BG2 layout $344 at metatile (0,4).
  [836] = { offset = (IntroMapPiece0344 & $FFFF) }
  ; 40x50-metatile layout at $CC3FDB.
  [837] = { offset = (RoomMapPiece345 & $FFFF) }
  ; 40x50-metatile layout at $CC4132.
  [838] = { offset = (RoomMapPiece346 & $FFFF) }
  ; 2x5-metatile layout at $CC41AD.
  [839] = { offset = (RoomMapPiece347 & $FFFF) }
  ; 82x100-metatile layout at $CC41B9.
  [840] = { offset = (RoomMapPiece348 & $FFFF) }
  ; 80x100-metatile layout at $CC5044.
  [841] = { offset = (RoomMapPiece349 & $FFFF) }
  ; 5x6-metatile layout at $CC5D39.
  [842] = { offset = (RoomMapPiece34A & $FFFF) }
  ; 96x64-metatile layout at $CC5D51. Mana Fortress exterior BG1 origin (0,0) and layout $34B.
  [843] = { offset = (IntroMapPiece034b & $FFFF) }
  ; 2x2-metatile layout at $CC640B.
  [844] = { offset = (RoomMapPiece34C & $FFFF) }
  ; 2x3-metatile layout at $CC6410.
  [845] = { offset = (RoomMapPiece34D & $FFFF) }
  ; 38x32-metatile layout at $CC6418.
  [846] = { offset = (RoomMapPiece34E & $FFFF) }
  ; 38x32-metatile layout at $CC65BC.
  [847] = { offset = (RoomMapPiece34F & $FFFF) }
  ; 30x60-metatile layout at $CC667E.
  [848] = { offset = (RoomMapPiece350 & $FFFF) }
  ; 30x60-metatile layout at $CC6828.
  [849] = { offset = (RoomMapPiece351 & $FFFF) }
  ; 26x36-metatile layout at $CC6854. Pure Land Blue Dragon event junction BG1 origin (0,0) and
  ; layout $352.
  [850] = { offset = (RoomMapPiece352 & $FFFF) }
  ; 34x31-metatile layout at $CC6A02. Pure Land Red Dragon event junction BG1 origin (0,0) and
  ; layout $353.
  [851] = { offset = (RoomMapPiece353 & $FFFF) }
  ; 29x30-metatile layout at $CC6B9A. Pure Land Snow Dragon event junction BG1 origin (0,0) and
  ; layout $354.
  [852] = { offset = (RoomMapPiece354 & $FFFF) }
  ; 64x64-metatile layout at $CC6CC2.
  [853] = { offset = (RoomMapPiece355 & $FFFF) }
  ; 64x64-metatile layout at $CC71B5.
  [854] = { offset = (RoomMapPiece356 & $FFFF) }
  ; 80x112-metatile layout at $CC756F.
  [855] = { offset = (RoomMapPiece357 & $FFFF) }
  ; 80x112-metatile layout at $CC7B44.
  [856] = { offset = (RoomMapPiece358 & $FFFF) }
  ; 4x5-metatile layout at $CC8057.
  [857] = { offset = (RoomMapPiece359 & $FFFF) }
  ; 4x6-metatile layout at $CC806D.
  [858] = { offset = (RoomMapPiece35A & $FFFF) }
  ; 2x5-metatile layout at $CC8085.
  [859] = { offset = (RoomMapPiece35B & $FFFF) }
  ; 2x5-metatile layout at $CC808C.
  [860] = { offset = (RoomMapPiece35C & $FFFF) }
  ; 6x6-metatile layout at $CC8093.
  [861] = { offset = (RoomMapPiece35D & $FFFF) }
  ; 6x8-metatile layout at $CC80AF.
  [862] = { offset = (RoomMapPiece35E & $FFFF) }
  ; 127x24-metatile layout at $CC80D4. Underground City train interior BG1 origin (0,0) and layout
  ; $35F. Used by 2 typed room placements.
  [863] = { offset = (RoomMapPiece35F & $FFFF) }
  ; 127x24-metatile layout at $CC829C. Underground City train interior BG2 origin (0,0) and layout
  ; $360. Used by 2 typed room placements.
  [864] = { offset = (RoomMapPiece360 & $FFFF) }
  ; 22x22-metatile layout at $CC82E6. Underground City Kettle Kin arena BG1 origin (0,0) and layout
  ; $361.
  [865] = { offset = (RoomMapPiece361 & $FFFF) }
  ; 22x20-metatile layout at $CC8368. Underground City Kettle Kin arena BG2 origin (0,0) and layout
  ; $362.
  [866] = { offset = (RoomMapPiece362 & $FFFF) }
  ; 17x28-metatile layout at $CC838F.
  [867] = { offset = (RoomMapPiece363 & $FFFF) }
  ; 2x2-metatile layout at $CC8425.
  [868] = { offset = (RoomMapPiece364 & $FFFF) }
  ; 70x70-metatile layout at $CC8429. Cave-opens. Scene research route, room 0086 BG1 origin (0,0)
  ; and layout $365.
  [869] = { offset = (RoomMapPiece365 & $FFFF) }
  ; 70x70-metatile layout at $CC8586. Cave-opens. Scene research route, room 0086 BG2 origin (0,0)
  ; and layout $366.
  [870] = { offset = (RoomMapPiece366 & $FFFF) }
  ; 2x2-metatile layout at $CC860A.
  [871] = { offset = (RoomMapPiece367 & $FFFF) }
  ; 12x9-metatile layout at $CC860F. Mana Fortress interior BG2 layout $368 at metatile (12,4).
  [872] = { offset = (IntroMapPiece0368 & $FFFF) }
  ; 32x32-metatile layout at $CC8654.
  [873] = { offset = (RoomMapPiece369 & $FFFF) }
  ; 32x32-metatile layout at $CC86E4.
  [874] = { offset = (RoomMapPiece36A & $FFFF) }
  ; 23x5-metatile layout at $CC8819. Returned-salamando route, room 0061 BG1 layout $36B at metatile
  ; (12,16).
  [875] = { offset = (RoomMapPiece36B & $FFFF) }
  ; 27x24-metatile layout at $CC884F.
  [876] = { offset = (RoomMapPiece36C & $FFFF) }
  ; 34x40-metatile layout at $CC88F4.
  [877] = { offset = (RoomMapPiece36D & $FFFF) }
  ; 34x40-metatile layout at $CC8B0B.
  [878] = { offset = (RoomMapPiece36E & $FFFF) }
  ; 36x40-metatile layout at $CC8BF3.
  [879] = { offset = (RoomMapPiece36F & $FFFF) }
  ; 24x22-metatile layout at $CC8DED. Mana Fortress exterior BG2 layout $370 at metatile (72,40).
  ; Used by 6 typed room placements.
  [880] = { offset = (IntroMapPiece0370 & $FFFF) }
  ; 96x64-metatile layout at $CC8F3D. Mana Fortress exterior BG2 origin (0,0) and layout $371.
  [881] = { offset = (IntroMapPiece0371 & $FFFF) }
  ; 44x36-metatile layout at $CC8FA0. Pandora ruins exterior BG1 origin (0,0) and layout $372.
  [882] = { offset = (RoomMapPiece372 & $FFFF) }
  ; 44x36-metatile layout at $CC90F2. Pandora ruins exterior BG2 origin (0,0) and layout $373.
  [883] = { offset = (MapPiece0373Encoded & $FFFF) }
  ; 98x65-metatile layout at $CC92F1. A header flag enables motif definitions.
  [884] = { offset = ((RoomBackgroundPalette17 + 19) & $FFFF) }
  [885] = { offset = ((RoomBackgroundPalette17 + 19) & $FFFF) }
  [886] = { offset = ((RoomBackgroundPalette17 + 19) & $FFFF) }
  ; Bank-end source word $FFFF selects $CCFFFF. The reader indexes it as a pointer.
  [887] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [888] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [889] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [890] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [891] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [892] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [893] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [894] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  ; 31x30-metatile layout at $CCF000.
  [895] = { offset = (MapPiece037FEncoded & $FFFF) }
  [896] = { offset = (MapPiece037FEncoded & $FFFF) }
  ; 34x16-metatile layout at $CCF233.
  [897] = { offset = (RoomMapPiece381 & $FFFF) }
  ; 34x16-metatile layout at $CCF2FD.
  [898] = { offset = (RoomMapPiece382 & $FFFF) }
  ; 50x52-metatile layout at $CCF330. A header flag enables motif definitions. Boreal face route,
  ; room 00C2 BG1 origin (0,0) and layout $383. Used by 2 typed room placements.
  [899] = { offset = (RoomMapPiece383 & $FFFF) }
  ; 50x52-metatile layout at $CCF611. Boreal face route, room 00C2 BG2 origin (0,0) and layout $384.
  ; Used by 2 typed room placements.
  [900] = { offset = (RoomMapPiece384 & $FFFF) }
  ; 36x16-metatile layout at $CCF917. Destroyed forest BG1 origin (0,0) and layout $385.
  [901] = { offset = (IntroMapPiece0385 & $FFFF) }
  ; 36x16-metatile layout at $CCFB08. Destroyed forest BG2 origin (0,0) and layout $386.
  [902] = { offset = (IntroMapPiece0386 & $FFFF) }
  ; Final owned layout header byte at $CCFBA2. Width is nine metatiles. The height byte falls
  ; outside this layout allocation.
  [903] = { offset = (MapLayout0387StoredWidthAndFlag & $FFFF) }
  ; Bank-end source word $FFFF selects $CCFFFF. The reader indexes it as a pointer.
  [904] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [905] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [906] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [907] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [908] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [909] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [910] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [911] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [912] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [913] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [914] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [915] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [916] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [917] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [918] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [919] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [920] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [921] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [922] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [923] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [924] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [925] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [926] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [927] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [928] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [929] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [930] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [931] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [932] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [933] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [934] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [935] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [936] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [937] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [938] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [939] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [940] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [941] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [942] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [943] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [944] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [945] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [946] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [947] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [948] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [949] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [950] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [951] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [952] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [953] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [954] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [955] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [956] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [957] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [958] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [959] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [960] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [961] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [962] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [963] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [964] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [965] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [966] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [967] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [968] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [969] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [970] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [971] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [972] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [973] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [974] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [975] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [976] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [977] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [978] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [979] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [980] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [981] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [982] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [983] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [984] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [985] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [986] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [987] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [988] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [989] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [990] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [991] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [992] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [993] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [994] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [995] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [996] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [997] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [998] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [999] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1000] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1001] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1002] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1003] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1004] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1005] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1006] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1007] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1008] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1009] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1010] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1011] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1012] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1013] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1014] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1015] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1016] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1017] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1018] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1019] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1020] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1021] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1022] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
  [1023] = { offset = (MapLayoutBankCCFinalByte & $FFFF) }
endDataStructs

dataStruct RoomMapPiece001Opening: RoomMapPieceStorage, {
  width_and_flags = $1E,
  height_and_flags = $1A,
  tile_commands = [$01, $E8, $7F, $E0, $5E]
}

; Layout 0002: 24 by 20 tiles
dataStruct MapPiece0002Opening, {
  width_and_flags = $2E,
  height_and_flags = $26,
  compressed_tiles = [$0C, $F1, $1E, $0E, $1E, $0C, $0D, $E8, $83, $0B, $1B, $EB, $85, $E8, $83,
    $1C, $F1, $0E, $1E, $0E, $1C, $1D, $E8, $83, $1B, $0B, $EB, $85, $E8, $83, $E0, $8D, $2C, $2D,
    $E8, $87, $E0, $82, $2E, $E0, $89, $24, $42, $61, $C6, $2C, $F1, $27, $E0, $89, $0B, $24, $26,
    $E8, $08, $27, $0E, $E0, $89, $1B, $0B, $F1, $E8, $87, $0E, $1E, $E0, $8A, $1B, $F1, $E8, $87,
    $1E, $E0, $FF, $E0, $FF, $E0, $B4]
}

; Layout 0003: 2 by 4 tiles
dataStruct MapPiece0003Opening, {
  width_and_flags = $02,
  height_and_flags = $06,
  compressed_tiles = [$6C, $7C, $7C, $D1, $E0, $82]
}

; Layout 0004: 20 by 58 tiles
dataStruct MapPiece0004Opening, {
  width_and_flags = $26,
  height_and_flags = $72,
  compressed_tiles = [$22, $23, $22, $23, $31, $21, $22, $21, $22, $EB, $82, $E8, $87, $32, $33,
    $32, $33, $21, $31, $32, $31, $32, $EB, $82, $E8, $87, $E0, $82, $21, $E0, $92, $23, $E0, $92,
    $23, $E0, $92, $33, $E0, $96, $EA, $82, $E0, $90, $EA, $82, $E0, $D9, $4B, $4C, $4B, $4C, $E0,
    $8F, $AC, $C1, $83, $4A, $E0, $8E, $E1, $82, $C9, $4A, $F1, $E8, $8B, $57, $48, $49, $48, $49,
    $56, $AC, $C2, $EC, $82, $EB, $84, $82, $83, $2E, $42, $43, $42, $43, $2F, $EC, $02, $57, $14,
    $42, $43, $11, $56, $E1, $82, $83, $AC, $3E, $52, $00, $C1, $3F, $82, $83, $5D, $2E, $44, $1B,
    $94, $41, $11, $48, $49, $E8, $82, $E4, $4F, $5C, $AC, $5D, $3E, $52, $BA, $C1, $41, $F1, $E8,
    $82, $14, $E2, $04, $14, $5C, $82, $83, $E1, $8C, $C1, $BA, $BA, $E9, $82, $8C, $44, $1B, $00,
    $06, $14, $4D, $82, $83, $57, $14, $E3, $8C, $70, $71, $D2, $52, $00, $00, $16, $4D, $82, $83,
    $57, $14, $44, $1B, $E3, $80, $81, $E5, $3F, $82, $83, $5D, $2E, $44, $70, $71, $E8, $83, $F1,
    $8C, $6D, $6F, $1B, $E2, $5C, $E0, $81, $3E, $52, $80, $81, $E8, $83, $BA, $BA, $6D, $7E, $7E,
    $70, $71, $E2, $B0, $5D, $3E, $70, $75, $74, $E8, $82, $73, $8C, $8C, $7E, $C1, $80, $81, $E5,
    $80, $85, $84, $E8, $82, $BA, $6D, $7E, $C2, $75, $73, $E5, $72, $74, $75, $74, $75, $73, $8C,
    $8D, $E2, $8F, $85, $BA, $E2, $18, $E1, $BA, $84, $85, $84, $85, $BA, $8C, $C4, $73, $00, $00,
    $4F, $E0, $83, $70, $75, $74, $75, $74, $71, $E3, $70, $71, $00, $00, $04, $14, $E3, $80, $85,
    $84, $85, $84, $81, $E3, $80, $81, $00, $04, $14, $4D, $B0, $E1, $2E, $72, $74, $75, $E8, $82,
    $71, $70, $71, $8C, $72, $73, $13, $14, $4D, $B0, $B0, $B5, $57, $14, $BA, $84, $85, $E8, $82,
    $81, $80, $81, $8C, $BA, $BA, $4C, $4D, $B0, $18, $B5, $57, $14, $44, $70, $75, $74, $E8, $85,
    $71, $70, $71, $B5, $C2, $57, $14, $44, $BA, $80, $85, $84, $E8, $85, $81, $80, $81, $E2, $57,
    $14, $44, $BA, $BA, $72, $73, $E8, $89, $49, $9E, $9F, $14, $44, $BA, $05, $05, $D7, $C3, $43,
    $AE, $AF, $44, $8C, $05, $05, $D7, $E8, $08, $05, $C2, $E0, $0F, $E0, $82, $05, $00, $70, $25,
    $BA, $BA, $20, $25, $20, $25, $BA, $E2, $70, $71, $E4, $05, $30, $35, $E1, $30, $35, $EA, $83,
    $8C, $BA, $80, $81, $05, $A9, $C9, $BA, $70, $75, $74, $25, $20, $75, $74, $EA, $82, $E2, $72,
    $73, $05, $8C, $00, $E1, $80, $85, $84, $35, $30, $85, $84, $EA, $82, $8C, $C1, $BA, $BA, $E1,
    $8C, $05, $70, $75, $74, $E8, $87, $71, $70, $09, $BA, $05, $8C, $8C, $D1, $80, $85, $84, $E8,
    $87, $81, $80, $2E, $52, $8C, $E2, $70, $75, $74, $E8, $8A, $3E, $E3, $8C, $80, $85, $84, $E8,
    $8A, $E2, $6D, $6F, $8C, $72, $74, $75, $E8, $8A, $E2, $7E, $7E, $8C, $BA, $84, $85, $E8, $8A,
    $E4, $6F, $8C, $72, $74, $75, $E8, $89, $14, $E3, $7F, $8C, $BA, $84, $85, $E8, $89, $44, $6D,
    $7E, $C1, $8F, $8C, $70, $75, $74, $E8, $89, $8C, $7E, $C2, $8C, $05, $80, $85, $84, $E8, $89,
    $8C, $8D, $E1, $8F, $8C, $70, $75, $74, $E8, $8A, $8C, $C3, $05, $80, $85, $84, $E8, $8A, $8C,
    $70, $71, $E8, $82, $75, $74, $E8, $8B, $05, $80, $81, $E8, $82, $85, $84, $E8, $8B, $70, $75,
    $74, $E8, $90, $80, $85, $84, $E8, $90]
}

; Layout 0005: 20 by 58 tiles
dataStruct MapPiece0005Opening, {
  width_and_flags = $26,
  height_and_flags = $72,
  compressed_tiles = [$7B, $F1, $00, $C2, $6B, $F1, $EB, $09, $EE, $06, $7B, $F1, $EB, $09, $E0,
    $FF, $E0, $B3, $8B, $F1, $74, $E0, $8F, $9B, $F1, $81, $74, $E0, $8E, $5D, $5F, $92, $A7, $96,
    $74, $E0, $8D, $5F, $81, $A6, $81, $96, $96, $A0, $8B, $F1, $A1, $A1, $A0, $A1, $EB, $03, $A0,
    $A1, $82, $90, $91, $90, $91, $83, $96, $9B, $F1, $72, $EB, $82, $EB, $02, $96, $A6, $A7, $93,
    $BB, $C2, $A2, $A3, $A6, $A7, $82, $EC, $03, $83, $96, $96, $A6, $A7, $96, $E2, $51, $E1, $A6,
    $A7, $92, $EC, $02, $C2, $90, $91, $E8, $82, $E1, $51, $50, $E0, $82, $96, $E2, $64, $C1, $DF,
    $C2, $75, $85, $A6, $A7, $E0, $84, $64, $65, $D1, $E9, $02, $E0, $81, $BB, $75, $85, $A6, $A7,
    $82, $BB, $BB, $40, $61, $41, $D9, $D9, $EA, $02, $51, $BB, $A2, $85, $A6, $A7, $82, $BC, $EF,
    $03, $61, $52, $E9, $84, $BB, $50, $E1, $A6, $A7, $92, $93, $E1, $40, $E2, $61, $BB, $C9, $94,
    $B2, $BB, $BB, $51, $A2, $A3, $E0, $81, $E2, $61, $61, $C2, $46, $47, $94, $B4, $B5, $61, $61,
    $41, $E1, $9E, $E0, $83, $E4, $C1, $B3, $E3, $61, $E1, $96, $E2, $EF, $83, $46, $47, $94, $B1,
    $B4, $E3, $52, $E0, $85, $E3, $C1, $A4, $B7, $C1, $A5, $61, $47, $E0, $82, $E2, $62, $BB, $E1,
    $46, $47, $52, $D9, $52, $61, $43, $61, $52, $43, $E1, $96, $E0, $82, $BB, $BB, $E0, $83, $52,
    $43, $BB, $BB, $BB, $47, $43, $BB, $75, $85, $E5, $C1, $E1, $50, $DB, $43, $BB, $75, $85, $96,
    $AE, $E2, $47, $E4, $BB, $50, $EA, $82, $BB, $75, $85, $96, $C1, $82, $BB, $62, $CC, $61, $61,
    $BB, $BB, $46, $47, $A1, $85, $96, $AE, $AE, $82, $EE, $82, $E6, $C1, $41, $BB, $5D, $5D, $5F,
    $96, $82, $BB, $BB, $65, $E5, $C2, $61, $61, $BB, $96, $C1, $82, $BB, $BB, $65, $64, $61, $61,
    $E8, $08, $BB, $91, $6E, $6F, $D9, $60, $C9, $46, $47, $E8, $89, $BB, $7E, $7F, $D7, $BB, $42,
    $E0, $81, $52, $E9, $02, $43, $EF, $87, $C5, $42, $61, $52, $61, $43, $BB, $51, $40, $61, $C2,
    $E3, $60, $C6, $61, $41, $BB, $50, $61, $52, $CA, $E1, $EE, $83, $C3, $EB, $02, $65, $CD, $64,
    $52, $D7, $61, $60, $52, $64, $42, $EE, $84, $64, $CF, $C1, $52, $61, $BB, $46, $47, $52, $61,
    $E8, $0E, $BB, $65, $36, $DA, $46, $E8, $09, $E2, $93, $BB, $36, $42, $E0, $8F, $E1, $50, $36,
    $52, $E0, $10, $36, $B0, $95, $E0, $91, $B3, $B5, $61, $46, $E8, $0C, $E1, $40, $B3, $B4, $95,
    $E0, $8D, $BB, $BB, $61, $B3, $B9, $B5, $61, $E0, $8C, $BB, $B0, $B1, $B4, $B4, $A5, $52, $E0,
    $8D, $B3, $B9, $B4, $B5, $EF, $8A, $C3, $40, $A4, $B7, $B7, $A5, $E0, $0E, $61, $52, $EF, $8E,
    $E8, $52]
}

; Layout 0006: 2 by 2 tiles
dataStruct MapPiece0006Opening, {
  width_and_flags = $02,
  height_and_flags = $02,
  compressed_tiles = [$B9, $8C, $E1]
}

; Layout 0007: 56 by 82 tiles
dataStruct MapPiece0007Opening, {
  width_and_flags = $6E,
  height_and_flags = $A2,
  compressed_tiles = [$23, $C6, $22, $E8, $86, $24, $34, $60, $EB, $8C, $22, $23, $31, $21, $EA,
    $82, $21, $EA, $82, $EB, $83, $E8, $88, $33, $C6, $32, $E8, $86, $34, $24, $51, $33, $E8, $83,
    $EB, $83, $EF, $83, $32, $33, $21, $31, $EA, $82, $23, $EA, $82, $EB, $83, $E8, $88, $E0, $A6,
    $EA, $83, $E0, $94, $51, $E8, $86, $E0, $83, $32, $E8, $82, $E0, $8E, $EA, $83, $E0, $B3, $21,
    $E0, $97, $32, $E8, $86, $E0, $83, $E8, $83, $E0, $8E, $23, $E0, $B6, $EA, $83, $E0, $94, $51,
    $E8, $86, $E0, $83, $32, $E8, $82, $E0, $8E, $EA, $83, $E0, $B7, $EF, $86, $E0, $85, $34, $C6,
    $32, $33, $E8, $85, $E0, $81, $EB, $87, $E0, $C4, $21, $E0, $82, $EB, $83, $E0, $88, $33, $C6,
    $E0, $89, $51, $33, $E8, $83, $E0, $8E, $23, $E0, $B6, $EA, $83, $E0, $94, $51, $E8, $86, $E0,
    $83, $32, $E8, $82, $E0, $8E, $EA, $83, $E0, $B0, $00, $E8, $12, $E0, $87, $32, $E8, $86, $E0,
    $93, $E0, $13, $E0, $CB, $E8, $83, $E0, $DF, $51, $E8, $86, $E0, $83, $32, $E8, $82, $E0, $DF,
    $32, $E8, $86, $E0, $FF, $E0, $B1, $58, $4C, $4B, $E8, $84, $E0, $AE, $4D, $55, $AC, $C5, $4A,
    $E0, $A6, $58, $4C, $4B, $E8, $82, $4D, $AC, $18, $CF, $4A, $E0, $A4, $4D, $AC, $E8, $0C, $18,
    $CA, $E0, $13, $4C, $C6, $4B, $E8, $86, $4D, $AC, $18, $E0, $0B, $18, $AC, $0E, $0F, $E0, $14,
    $AC, $C7, $83, $82, $83, $DF, $0E, $0F, $D4, $82, $18, $D3, $1E, $1F, $E0, $1D, $57, $48, $49,
    $E8, $85, $56, $AC, $1E, $1F, $83, $AC, $18, $AC, $82, $C9, $18, $AC, $C1, $82, $18, $AC, $E0,
    $1B, $57, $14, $42, $43, $E8, $85, $11, $56, $EF, $83, $B3, $82, $0E, $0F, $83, $E0, $83, $AC,
    $82, $5D, $E0, $1A, $57, $14, $44, $1B, $EF, $84, $C1, $41, $11, $48, $49, $48, $49, $56, $5D,
    $1E, $1F, $AC, $C4, $83, $E0, $1A, $57, $14, $44, $1B, $EF, $85, $C2, $41, $F1, $42, $43, $11,
    $56, $B0, $C1, $E3, $82, $83, $57, $E0, $13, $48, $49, $E8, $83, $14, $44, $1B, $00, $70, $71,
    $E8, $8B, $41, $11, $56, $E1, $C1, $82, $0E, $0F, $B5, $2E, $E0, $13, $42, $43, $E8, $83, $44,
    $1B, $00, $00, $80, $81, $E8, $8B, $00, $41, $16, $5C, $E2, $83, $1E, $1F, $5D, $3E, $E0, $13,
    $71, $70, $E8, $87, $75, $74, $E8, $8B, $71, $00, $2F, $E3, $B5, $C1, $57, $14, $E0, $13, $81,
    $80, $E8, $87, $85, $84, $E8, $8B, $81, $00, $3F, $E1, $18, $B0, $57, $48, $49, $14, $44, $E0,
    $13, $74, $75, $E8, $93, $73, $72, $73, $00, $4F, $E0, $82, $B5, $3E, $42, $F1, $00, $E0, $13,
    $84, $85, $E8, $93, $00, $C1, $04, $14, $E0, $82, $5D, $3E, $52, $ED, $02, $E0, $13, $75, $74,
    $E8, $8A, $73, $72, $E8, $86, $E1, $04, $14, $4D, $B0, $B0, $B5, $57, $14, $E2, $70, $E0, $13,
    $85, $84, $E8, $8A, $EF, $82, $C6, $04, $14, $4D, $B0, $B0, $B5, $57, $14, $44, $1B, $70, $71,
    $80, $E0, $13, $74, $75, $E8, $87, $73, $72, $73, $E0, $08, $04, $14, $4D, $B0, $B0, $B5, $57,
    $14, $44, $1B, $00, $80, $81, $72, $E0, $13, $84, $85, $E8, $87, $EE, $02, $04, $12, $13, $E8,
    $85, $14, $4D, $B0, $B0, $B5, $57, $14, $44, $1B, $00, $00, $72, $73, $D7, $E0, $0C, $75, $74,
    $E8, $82, $73, $72, $E8, $82, $05, $05, $04, $14, $4B, $4C, $E8, $85, $4D, $B0, $B0, $B5, $57,
    $14, $44, $04, $12, $13, $01, $00, $E8, $15, $85, $84, $E8, $82, $EC, $84, $05, $04, $14, $4D,
    $0E, $0F, $B5, $C5, $B0, $B5, $57, $14, $44, $04, $14, $4B, $4C, $11, $F1, $12, $E0, $13, $74,
    $75, $73, $72, $73, $05, $04, $12, $13, $12, $13, $14, $4D, $B0, $1E, $1F, $B5, $18, $B5, $90,
    $CB, $57, $14, $44, $04, $14, $4D, $55, $B5, $4A, $F1, $4B, $E0, $13, $84, $85, $D2, $04, $14,
    $4B, $4C, $4B, $4C, $4D, $B0, $B5, $C3, $18, $CB, $57, $14, $44, $06, $14, $4D, $B0, $0E, $0F,
    $EE, $03, $E0, $13, $72, $73, $D1, $04, $14, $4D, $82, $AC, $18, $B5, $B0, $B5, $57, $48, $49,
    $48, $49, $9E, $9F, $EA, $82, $14, $44, $BA, $16, $4D, $B0, $B0, $1E, $1F, $18, $E0, $16, $C2,
    $04, $14, $4D, $82, $83, $AC, $B5, $18, $B5, $57, $14, $42, $43, $42, $43, $AE, $AF, $EA, $82,
    $44, $BA, $BA, $3F, $5C, $E1, $C3, $B5, $57, $E0, $13, $04, $12, $F1, $4D, $82, $83, $82, $83,
    $AC, $B5, $57, $14, $44, $1B, $BA, $BA, $8C, $C6, $E2, $0E, $0F, $E3, $57, $14, $E0, $13, $14,
    $4B, $F1, $AC, $AC, $57, $48, $49, $48, $49, $14, $44, $1B, $BA, $AB, $E8, $08, $E2, $1E, $1F,
    $E2, $B5, $2E, $44, $E0, $13, $4D, $AC, $C2, $57, $14, $42, $43, $42, $43, $44, $1B, $8C, $8C,
    $6D, $7E, $7E, $6F, $E2, $70, $71, $D1, $E1, $B0, $C3, $5D, $3E, $52, $E0, $13, $AC, $C2, $57,
    $14, $44, $BA, $BA, $8C, $8C, $00, $00, $6D, $7E, $C2, $8F, $E2, $80, $81, $D1, $11, $56, $B3,
    $E0, $1D, $57, $14, $44, $BA, $70, $71, $70, $71, $8C, $6D, $7E, $C1, $8F, $8C, $8C, $ED, $82,
    $75, $74, $71, $8C, $41, $2F, $5C, $E3, $B0, $E0, $15, $57, $48, $49, $14, $44, $BA, $BA, $80,
    $81, $80, $81, $8C, $7D, $E2, $8C, $C1, $ED, $82, $85, $84, $81, $8C, $8C, $3F, $5C, $83, $AC,
    $E2, $4E, $E0, $14, $14, $42, $F1, $70, $71, $70, $75, $74, $75, $73, $8C, $8D, $E1, $8F, $ED,
    $85, $E8, $82, $71, $E2, $AC, $82, $18, $D1, $5E, $01, $E0, $13, $44, $C9, $BA, $80, $81, $80,
    $85, $84, $85, $BA, $8C, $C3, $ED, $85, $E8, $82, $81, $E3, $C3, $4A, $11, $E0, $13, $71, $70,
    $71, $70, $75, $74, $E8, $83, $EC, $83, $ED, $87, $E8, $82, $73, $E5, $83, $AC, $B0, $4A, $E0,
    $13, $81, $80, $81, $80, $85, $84, $E8, $83, $EC, $83, $ED, $87, $E8, $82, $BA, $A9, $E2, $83,
    $0E, $0F, $83, $B0, $5D, $E0, $13, $74, $75, $E8, $95, $73, $8C, $E0, $82, $83, $82, $1E, $1F,
    $82, $AC, $E0, $14, $84, $85, $E8, $95, $BA, $E1, $11, $56, $AC, $AC, $82, $82, $17, $E0, $15,
    $75, $74, $E8, $92, $73, $72, $73, $8C, $C1, $41, $11, $56, $AC, $18, $CA, $E0, $14, $85, $84,
    $E8, $92, $BA, $C1, $E2, $8C, $41, $2F, $AC, $AC, $18, $AC, $82, $57, $E0, $13, $74, $75, $E8,
    $91, $73, $05, $8C, $C5, $3F, $82, $E2, $57, $14, $E0, $13, $84, $85, $E8, $91, $BA, $6D, $7E,
    $7E, $6F, $E4, $83, $83, $AC, $82, $2E, $44, $E0, $13, $75, $74, $E8, $91, $71, $8D, $E1, $C1,
    $6F, $E2, $5C, $18, $82, $AC, $3E, $52, $E0, $13, $85, $84, $E8, $91, $81, $8C, $8D, $E2, $7E,
    $00, $76, $F1, $C2, $F1, $E0, $13, $74, $75, $E8, $92, $71, $8C, $8D, $E1, $8F, $8C, $86, $F1,
    $C2, $F1, $E0, $13, $84, $85, $E8, $92, $81, $8C, $C5, $3F, $5C, $AC, $AC, $5D, $3E, $8C, $E0,
    $13, $75, $74, $E8, $93, $71, $70, $E8, $84, $E0, $1A, $85, $84, $E8, $93, $81, $80, $E8, $84,
    $E0, $1A, $74, $75, $E8, $99, $73, $E2, $82, $82, $3E, $70, $EF, $06, $E8, $8C, $84, $85, $E8,
    $99, $BA, $3F, $83, $83, $E0, $82, $80, $EF, $06, $E8, $8C, $75, $74, $E8, $99, $71, $E0, $85,
    $72, $EF, $06, $E8, $8C, $85, $84, $E8, $99, $81, $E1, $82, $E0, $82, $BA, $EF, $06, $E8, $8C,
    $74, $75, $E8, $99, $73, $E0, $82, $E2, $70, $EF, $06, $E8, $8C, $84, $85, $E8, $99, $BA, $E5,
    $80, $EF, $06, $E8, $8C, $75, $74, $E8, $99, $71, $E5, $72, $EF, $06, $E8, $8C, $85, $84, $E8,
    $99, $81, $E5, $BA, $EF, $06, $E8, $8C, $74, $75, $E8, $99, $73, $E5, $70, $EF, $06, $E8, $8C,
    $84, $85, $E8, $99, $BA, $E5, $80, $EF, $06, $E8, $8C]
}

; Layout 0008: 56 by 82 tiles
dataStruct MapPiece0008Opening, {
  width_and_flags = $6E,
  height_and_flags = $A2,
  compressed_tiles = [$00, $E8, $0A, $7B, $F1, $DC, $6B, $6C, $6C, $6D, $EB, $05, $EC, $05, $7B,
    $F1, $DB, $EB, $0D, $E0, $22, $6B, $6C, $EA, $83, $E7, $EE, $86, $E0, $0A, $6B, $F1, $E0, $9B,
    $6B, $6C, $EE, $03, $E0, $B8, $E0, $11, $E0, $A5, $EB, $06, $E0, $FF, $E0, $FF, $E0, $A2, $E0,
    $17, $E0, $86, $E0, $30, $E0, $8D, $EE, $86, $E0, $0A, $6B, $F1, $E0, $9B, $6B, $6C, $EE, $03,
    $E0, $B8, $E0, $11, $E0, $97, $E8, $1F, $E0, $97, $E0, $1F, $E0, $FF, $E0, $FF, $E0, $CF, $E0,
    $0E, $7B, $7C, $C2, $7D, $E0, $22, $6B, $F1, $E0, $09, $75, $A0, $8B, $8C, $C2, $8D, $A1, $74,
    $E0, $A8, $7B, $7C, $7C, $7D, $75, $85, $81, $9B, $9C, $C2, $9D, $81, $84, $74, $E0, $A4, $75,
    $A0, $A1, $8B, $8C, $8C, $8D, $85, $81, $C3, $5E, $5D, $5D, $5F, $81, $84, $E0, $A3, $75, $85,
    $81, $96, $9B, $9C, $9C, $9D, $81, $C1, $4E, $4F, $D1, $5E, $5D, $D1, $96, $E0, $13, $A0, $C7,
    $A1, $A0, $A1, $8B, $F1, $A1, $85, $81, $5E, $5D, $5D, $4F, $81, $C1, $EB, $02, $EB, $82, $5E,
    $5F, $96, $5E, $5D, $E0, $13, $96, $E8, $0A, $9B, $F1, $96, $81, $CA, $5E, $5D, $5D, $4F, $E0,
    $82, $5E, $5D, $5F, $DA, $70, $71, $E0, $1D, $A7, $A6, $A7, $DF, $70, $71, $5E, $5D, $5F, $96,
    $96, $A6, $CC, $80, $81, $96, $E0, $1C, $82, $90, $91, $90, $91, $C3, $83, $EE, $02, $A7, $CA,
    $A6, $CD, $A6, $96, $92, $E0, $1B, $82, $BB, $E8, $08, $83, $EF, $83, $96, $A6, $70, $71, $A7,
    $96, $4E, $5D, $4F, $96, $A6, $E0, $1B, $82, $BB, $C1, $61, $C1, $64, $65, $E2, $BB, $90, $91,
    $90, $91, $83, $96, $80, $5E, $5D, $C2, $5F, $96, $A7, $E0, $1A, $82, $61, $C2, $64, $E9, $83,
    $65, $65, $E1, $C4, $83, $96, $96, $5E, $5D, $5F, $D9, $A6, $A7, $82, $E0, $13, $90, $91, $E8,
    $83, $61, $E8, $0F, $E1, $BB, $83, $96, $C2, $A6, $A7, $96, $92, $93, $E0, $13, $61, $E8, $16,
    $41, $BB, $A2, $A3, $E2, $A7, $C9, $E0, $2D, $61, $41, $E1, $5D, $4F, $96, $C2, $82, $BB, $E0,
    $13, $52, $E8, $18, $E1, $5E, $5D, $5F, $82, $90, $91, $BB, $E0, $14, $E0, $98, $61, $E2, $5F,
    $92, $93, $BC, $BB, $BB, $40, $E0, $13, $46, $E8, $14, $47, $46, $47, $61, $75, $85, $96, $96,
    $E3, $50, $61, $E0, $13, $52, $E8, $15, $43, $BB, $75, $85, $96, $C1, $82, $BB, $BB, $51, $40,
    $E0, $14, $E0, $8C, $47, $E8, $87, $43, $BB, $75, $85, $9E, $9E, $96, $82, $BB, $C1, $40, $61,
    $E0, $A3, $61, $C1, $E9, $82, $43, $BB, $75, $85, $96, $C1, $82, $00, $E1, $EE, $82, $E0, $9E,
    $47, $46, $47, $61, $C6, $BB, $75, $85, $9E, $9E, $96, $82, $BB, $C1, $40, $EE, $82, $46, $E0,
    $13, $61, $E8, $08, $BB, $C1, $75, $A0, $A1, $A1, $E9, $04, $85, $96, $C1, $82, $BB, $BB, $C1,
    $61, $61, $46, $47, $E0, $99, $47, $E8, $83, $E1, $75, $85, $70, $71, $96, $5E, $5D, $5D, $4F,
    $96, $9E, $9E, $96, $82, $BB, $BB, $BB, $75, $A0, $A1, $74, $EB, $02, $E0, $98, $BB, $C4, $75,
    $85, $96, $80, $81, $5E, $5D, $5D, $4F, $96, $C2, $82, $BB, $BB, $BB, $75, $85, $96, $96, $84,
    $A0, $A1, $A0, $E0, $95, $47, $46, $47, $BB, $75, $A0, $A1, $A0, $A1, $85, $96, $96, $8F, $8F,
    $D1, $5E, $5D, $5F, $D9, $82, $BB, $C1, $75, $85, $96, $70, $71, $EF, $83, $E0, $95, $43, $BB,
    $BB, $75, $85, $A6, $96, $C1, $8F, $96, $82, $90, $91, $90, $91, $6E, $6F, $EA, $82, $00, $BB,
    $60, $A2, $A3, $96, $96, $80, $4E, $5D, $5D, $5F, $96, $E0, $13, $62, $63, $BB, $BB, $75, $85,
    $A6, $A7, $96, $8F, $E1, $82, $EF, $82, $C1, $7E, $7F, $D3, $64, $BB, $E2, $5E, $5D, $C1, $5F,
    $96, $82, $E0, $13, $BB, $C1, $75, $85, $A6, $A7, $A6, $A7, $E1, $82, $EF, $02, $64, $65, $36,
    $C5, $BB, $64, $E1, $70, $71, $E2, $96, $82, $BB, $E0, $13, $75, $A0, $A1, $85, $8F, $96, $82,
    $90, $91, $90, $91, $EE, $82, $64, $BB, $40, $61, $61, $41, $51, $BB, $C2, $65, $BB, $A3, $80,
    $4E, $5D, $5F, $AE, $92, $93, $E0, $14, $85, $96, $C1, $8F, $82, $EE, $06, $40, $61, $94, $B1,
    $B1, $95, $61, $41, $51, $51, $E1, $C1, $A3, $96, $5D, $5D, $D1, $E0, $16, $96, $C2, $82, $00,
    $00, $64, $65, $36, $C1, $40, $94, $B4, $C2, $A5, $61, $52, $41, $E0, $82, $C1, $83, $96, $5E,
    $5D, $5D, $5F, $84, $93, $50, $E0, $16, $82, $00, $00, $60, $61, $C1, $52, $61, $94, $B4, $C1,
    $A5, $EC, $82, $C4, $41, $BB, $A2, $A3, $96, $C3, $93, $00, $E0, $13, $82, $90, $91, $D9, $60,
    $E3, $C1, $B3, $E2, $61, $61, $52, $CD, $52, $41, $E1, $A7, $E0, $19, $BB, $C3, $E1, $52, $C3,
    $A4, $E1, $A5, $61, $52, $CF, $61, $E0, $82, $A6, $CA, $74, $BC, $E0, $13, $60, $C4, $61, $47,
    $C2, $61, $52, $CF, $E7, $4E, $5D, $5D, $4F, $96, $84, $74, $E0, $13, $61, $E8, $09, $52, $E9,
    $04, $E0, $0B, $5E, $5D, $5F, $A7, $96, $96, $84, $E0, $1E, $E8, $0D, $47, $43, $E1, $96, $A7,
    $70, $71, $A7, $96, $92, $E0, $2C, $61, $BB, $E1, $A7, $A6, $80, $81, $A6, $4F, $E0, $14, $47,
    $E8, $17, $52, $BB, $BB, $83, $96, $96, $A6, $A6, $5D, $5F, $E0, $AF, $C1, $83, $5E, $5D, $5F,
    $96, $96, $E0, $AA, $46, $47, $52, $43, $E2, $A2, $96, $C2, $A6, $82, $E0, $A9, $52, $61, $43,
    $51, $E3, $A6, $E2, $82, $00, $E0, $A8, $94, $B1, $B1, $B2, $BB, $50, $E2, $A7, $A7, $96, $A6,
    $93, $E0, $14, $E0, $94, $A4, $B4, $B9, $B4, $B1, $B2, $E2, $A3, $96, $A6, $92, $E0, $2A, $61,
    $A4, $B4, $B4, $B9, $B4, $E1, $00, $E8, $19, $E0, $15, $61, $A4, $B7, $B7, $A5, $41, $BB, $66,
    $67, $97, $97, $56, $57, $E0, $2B, $C3, $50, $BB, $A2, $A3, $96, $96, $92, $93, $BC, $E0, $29,
    $52, $CC, $50, $E2, $AE, $E0, $2C, $C6, $E1, $AE, $E0, $36, $96, $A6, $A6, $E1, $EF, $88, $E8,
    $0A, $47, $E8, $1B, $A2, $A7, $A7, $E0, $83, $E0, $13, $E0, $9E, $AE, $E0, $97, $E0, $1E, $A6,
    $96, $E0, $81, $62, $E8, $13, $E0, $1E, $96, $AE, $E1, $BC, $BB, $E8, $12, $47, $E8, $1B, $E0,
    $1A, $E0, $9E, $AE, $E0, $36, $E0, $83, $62, $E8, $13, $E0, $22, $E0, $94, $47, $E8, $1B, $E0,
    $1A]
}

; Layout 0009: 64 by 72 tiles
dataStruct MapPiece0009Potos, {
  width_and_flags = $7E,
  height_and_flags = $8E,
  compressed_tiles = [$00, $E8, $12, $24, $32, $33, $32, $33, $34, $22, $23, $E8, $83, $24, $EB,
    $86, $E8, $97, $E0, $13, $34, $22, $23, $22, $23, $24, $32, $33, $E8, $83, $34, $EB, $86, $E8,
    $97, $E0, $99, $EA, $86, $E0, $B8, $EA, $86, $E0, $FF, $E0, $FF, $E0, $C0, $4B, $4C, $E8, $9B,
    $E0, $A0, $4D, $55, $AC, $E8, $1B, $E0, $9F, $4D, $55, $AC, $E0, $30, $E0, $86, $4B, $4C, $4B,
    $4C, $4D, $55, $AC, $C5, $17, $E0, $B0, $4D, $55, $AC, $C4, $17, $CE, $EB, $87, $E0, $A2, $4B,
    $4C, $4B, $4C, $4D, $55, $AC, $C7, $18, $C9, $0E, $0F, $EB, $84, $82, $83, $D3, $EA, $84, $ED,
    $05, $E0, $14, $4D, $55, $AC, $E8, $0F, $1E, $1F, $ED, $08, $82, $83, $E0, $9F, $AC, $C3, $82,
    $83, $D6, $0E, $0F, $AC, $82, $AC, $57, $48, $49, $E8, $85, $56, $82, $83, $E8, $83, $E0, $21,
    $AC, $18, $C9, $17, $E9, $03, $1E, $1F, $82, $AC, $57, $14, $42, $43, $E8, $85, $11, $56, $E0,
    $81, $E8, $83, $E0, $1B, $49, $48, $E8, $82, $56, $AC, $AC, $82, $83, $D3, $82, $82, $AC, $57,
    $14, $44, $1B, $8C, $C2, $BA, $BA, $8C, $41, $11, $48, $49, $E8, $8B, $E0, $13, $43, $42, $E8,
    $82, $11, $56, $E0, $81, $C6, $57, $14, $44, $1B, $00, $8C, $6D, $7E, $7E, $6F, $BA, $C1, $41,
    $F1, $E8, $8B, $E0, $13, $BA, $BA, $8C, $C9, $41, $11, $48, $49, $E8, $86, $14, $44, $1B, $00,
    $8C, $8C, $7E, $C2, $6F, $8C, $BA, $C2, $66, $C1, $94, $CF, $E0, $13, $8C, $BA, $BA, $D1, $05,
    $41, $F1, $E8, $86, $44, $05, $05, $8C, $70, $71, $8D, $E2, $8F, $8C, $00, $BA, $70, $71, $E8,
    $8B, $E0, $14, $C4, $05, $E9, $86, $ED, $84, $05, $80, $81, $EC, $86, $8C, $80, $81, $E8, $8B,
    $E0, $16, $70, $71, $E8, $8E, $75, $74, $71, $E4, $8C, $EC, $82, $E8, $8B, $E0, $16, $80, $81,
    $E8, $8E, $85, $84, $81, $E1, $05, $C2, $EC, $82, $E8, $8B, $E0, $16, $72, $73, $72, $74, $75,
    $E8, $8D, $73, $05, $C4, $72, $EF, $87, $E8, $85, $E0, $16, $BA, $C1, $84, $85, $E8, $8D, $BA,
    $E2, $8C, $8C, $05, $BA, $EF, $87, $E8, $85, $E0, $16, $C1, $70, $75, $74, $E8, $8C, $73, $8C,
    $C3, $05, $C9, $72, $EF, $85, $E8, $86, $E0, $18, $80, $85, $84, $E8, $8C, $BA, $8C, $05, $CC,
    $05, $BA, $EF, $85, $E8, $86, $E0, $13, $70, $71, $E8, $82, $75, $74, $E8, $8D, $71, $E0, $81,
    $98, $F1, $DB, $72, $EF, $84, $E8, $86, $E0, $13, $80, $81, $E8, $82, $85, $84, $E8, $8D, $81,
    $E1, $A8, $93, $93, $9A, $E2, $BA, $EF, $84, $E8, $86, $E0, $13, $72, $73, $72, $74, $75, $E8,
    $90, $71, $8C, $9B, $E1, $AA, $E2, $70, $EF, $85, $E8, $85, $E0, $13, $BA, $C1, $84, $85, $E8,
    $90, $81, $8C, $8C, $A8, $E2, $05, $8C, $80, $EF, $85, $E8, $85, $E0, $13, $00, $05, $05, $72,
    $74, $75, $E8, $90, $71, $8C, $9B, $F1, $6D, $6F, $8C, $72, $EF, $86, $E8, $84, $E0, $13, $8C,
    $C1, $BA, $84, $85, $E8, $90, $81, $8C, $C1, $6D, $7E, $7F, $8C, $BA, $EF, $86, $E8, $84, $E0,
    $16, $05, $72, $74, $75, $E8, $85, $73, $72, $E8, $88, $8C, $6D, $6E, $7E, $E2, $70, $75, $74,
    $E8, $89, $E0, $16, $8C, $BA, $84, $85, $E8, $85, $BA, $E8, $09, $8C, $7D, $7E, $E3, $80, $85,
    $84, $E8, $89, $E0, $13, $98, $99, $99, $9A, $8C, $72, $74, $75, $E8, $83, $73, $8C, $C1, $05,
    $C1, $DA, $70, $71, $8C, $8D, $7F, $C1, $8F, $70, $75, $74, $E8, $8A, $E0, $13, $A8, $93, $93,
    $AA, $8C, $BA, $84, $85, $E8, $83, $BA, $E2, $8C, $E1, $C1, $8C, $80, $81, $D5, $80, $85, $84,
    $E8, $8A, $E0, $13, $9B, $9C, $9C, $9D, $05, $70, $75, $74, $E8, $82, $73, $8C, $C4, $E2, $EF,
    $82, $71, $70, $E8, $83, $75, $74, $E8, $8B, $E0, $13, $8C, $C1, $05, $05, $80, $85, $84, $E8,
    $82, $BA, $E5, $C1, $EF, $83, $81, $80, $E8, $83, $85, $84, $E8, $8B, $E0, $17, $70, $75, $74,
    $E8, $83, $71, $E1, $98, $F1, $DA, $EF, $86, $E8, $90, $E0, $15, $05, $8C, $80, $85, $84, $E8,
    $83, $81, $E1, $A8, $93, $AA, $DA, $EF, $86, $E8, $90, $E0, $13, $71, $70, $71, $70, $75, $74,
    $E8, $84, $73, $E7, $72, $EF, $85, $E8, $90, $E0, $13, $81, $80, $81, $80, $85, $84, $E8, $84,
    $BA, $E7, $BA, $EF, $85, $E8, $90, $E0, $13, $74, $75, $E8, $88, $71, $E1, $9B, $93, $93, $9A,
    $E1, $8C, $72, $73, $E8, $84, $74, $75, $E8, $8D, $E0, $13, $84, $85, $E8, $88, $81, $E1, $8C,
    $A8, $93, $AA, $DA, $BA, $C5, $84, $85, $E8, $8D, $E0, $13, $75, $74, $E8, $89, $71, $E1, $9B,
    $F1, $8C, $70, $71, $E8, $83, $8C, $8C, $8C, $72, $74, $75, $E8, $8C, $E0, $13, $85, $84, $E8,
    $89, $81, $E1, $C3, $80, $81, $E8, $83, $E2, $BA, $84, $85, $E8, $8C, $E0, $13, $74, $75, $E8,
    $8A, $71, $70, $E8, $83, $ED, $86, $E1, $8C, $72, $EC, $84, $E8, $88, $E0, $13, $84, $85, $E8,
    $8A, $81, $80, $E8, $83, $ED, $86, $E2, $BA, $EC, $84, $E8, $88, $E0, $13, $75, $74, $E8, $97,
    $71, $E1, $8C, $72, $EF, $8A, $75, $74, $E0, $13, $85, $84, $E8, $97, $81, $E2, $BA, $EF, $8A,
    $85, $84, $E0, $13, $74, $75, $E8, $8B, $73, $72, $E8, $85, $EC, $84, $E1, $70, $F1, $74, $75,
    $E8, $89, $E0, $13, $84, $85, $E8, $8B, $BA, $C6, $EC, $84, $E1, $80, $81, $EC, $82, $E8, $89,
    $E0, $13, $75, $74, $E8, $8A, $73, $8C, $C1, $BA, $E8, $82, $8C, $72, $EC, $83, $70, $F2, $70,
    $75, $74, $E8, $89, $E0, $13, $85, $84, $E8, $8A, $BA, $E1, $E9, $03, $C3, $05, $E1, $80, $81,
    $BA, $BA, $80, $85, $84, $E8, $89, $E0, $13, $74, $75, $E8, $89, $73, $8C, $E8, $08, $05, $E1,
    $70, $75, $74, $71, $E9, $82, $E8, $8A, $80, $85, $84, $E8, $9C, $BA, $E2, $98, $F1, $DC, $05,
    $05, $80, $85, $84, $81, $E9, $82, $E8, $8A, $75, $74, $E8, $82, $73, $72, $E8, $8F, $74, $75,
    $E8, $85, $73, $8C, $98, $99, $99, $A7, $93, $AA, $E1, $70, $71, $E8, $82, $75, $73, $72, $74,
    $75, $E8, $8C, $85, $84, $85, $84, $81, $BA, $E8, $10, $84, $85, $E8, $85, $BA, $8C, $A8, $93,
    $C2, $E2, $80, $81, $E8, $82, $85, $84, $E8, $8F, $73, $72, $E8, $82, $8C, $C1, $BA, $8C, $BA,
    $C1, $DF, $C1, $72, $73, $E8, $85, $8C, $8C, $E4, $9D, $8C, $70, $75, $74, $E8, $94, $BA, $C3,
    $E2, $C2, $B9, $CF, $C2, $BA, $C6, $E1, $9B, $9C, $C1, $9D, $8C, $8C, $80, $85, $84, $E8, $94,
    $8C, $C5, $70, $71, $70, $25, $20, $71, $70, $E8, $99, $75, $74, $E8, $95, $E6, $80, $81, $80,
    $35, $30, $35, $30, $81, $80, $E8, $97, $85, $84, $E8, $95, $70, $71, $E8, $84, $75, $74, $E8,
    $B6, $80, $81, $E8, $84, $85, $84, $E8, $B6, $75, $74, $E8, $BD, $85, $84, $E8, $BD, $74, $75,
    $E8, $BD, $84, $85, $E8, $BD, $75, $74, $E8, $BD, $85, $84, $E8, $BD]
}

; Layout 000A: 64 by 72 tiles
dataStruct MapPiece000APotos, {
  width_and_flags = $7E,
  height_and_flags = $8E,
  compressed_tiles = [$00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $1F, $75, $A0, $A1, $E8,
    $9B, $E0, $1F, $75, $85, $96, $E8, $1C, $E0, $1E, $75, $85, $96, $C4, $4E, $5D, $4F, $E0, $2F,
    $75, $A1, $A0, $A1, $A0, $85, $96, $C3, $4E, $5D, $C2, $4F, $EA, $85, $E0, $27, $75, $85, $96,
    $C6, $4E, $5D, $C1, $5F, $96, $5E, $DC, $E0, $A4, $75, $A0, $A1, $A0, $A1, $85, $96, $E8, $0B,
    $70, $71, $D1, $5E, $5F, $96, $A6, $A7, $D3, $EA, $84, $ED, $05, $E0, $14, $85, $96, $C5, $4E,
    $5D, $5D, $4F, $E6, $80, $81, $D7, $96, $A6, $A7, $E0, $9F, $96, $96, $5D, $5D, $96, $A6, $A7,
    $4E, $5D, $5D, $C3, $70, $71, $96, $A6, $96, $82, $90, $91, $E8, $85, $83, $A6, $A7, $E8, $83,
    $E0, $1D, $5D, $5D, $D5, $5E, $E2, $5F, $80, $81, $A6, $96, $82, $00, $E8, $08, $83, $E0, $81,
    $E8, $83, $E0, $1B, $91, $90, $E8, $82, $83, $E1, $A6, $A7, $5E, $E1, $96, $A6, $A6, $96, $82,
    $00, $C1, $50, $51, $36, $50, $64, $65, $36, $00, $00, $90, $91, $E8, $8B, $E0, $13, $C5, $83,
    $E0, $81, $C6, $82, $EE, $82, $50, $40, $94, $B1, $B1, $B2, $64, $65, $60, $BB, $E8, $0D, $E0,
    $13, $64, $65, $36, $64, $65, $00, $00, $90, $91, $E8, $86, $00, $00, $00, $50, $40, $52, $B3,
    $B4, $C1, $95, $61, $64, $60, $C1, $61, $E8, $0A, $E0, $13, $36, $64, $64, $36, $61, $61, $2B,
    $2C, $2C, $2D, $E8, $85, $2E, $BB, $BB, $61, $61, $61, $A4, $B7, $C1, $A5, $61, $41, $E1, $DF,
    $E0, $18, $41, $36, $36, $40, $E1, $C1, $51, $E8, $82, $EA, $83, $C6, $52, $CF, $E0, $1F, $61,
    $E8, $19, $52, $E0, $25, $52, $E0, $15, $BB, $C2, $E0, $23, $52, $E0, $95, $BB, $C4, $E0, $A3,
    $61, $46, $47, $E8, $82, $E0, $0B, $63, $62, $47, $BB, $C1, $61, $61, $BB, $62, $63, $62, $E8,
    $8B, $E0, $13, $43, $BB, $42, $E0, $81, $52, $E0, $91, $52, $C9, $BB, $E9, $82, $E0, $A0, $BB,
    $C2, $61, $61, $52, $61, $46, $47, $E8, $8B, $E1, $43, $BB, $50, $42, $61, $61, $62, $E0, $22,
    $40, $E0, $81, $E8, $0B, $52, $E9, $03, $43, $BB, $C3, $ED, $83, $E0, $1F, $61, $E8, $0A, $BB,
    $C2, $42, $61, $61, $43, $EB, $83, $ED, $85, $52, $62, $E0, $29, $52, $CC, $41, $BB, $C4, $50,
    $CC, $EF, $82, $E0, $1F, $46, $47, $46, $47, $C7, $E3, $C3, $51, $BB, $61, $41, $36, $36, $E0,
    $25, $42, $E0, $88, $E8, $0D, $41, $BB, $36, $BB, $40, $95, $E0, $21, $BB, $BB, $42, $46, $C7,
    $E0, $0B, $C1, $41, $B0, $B3, $B5, $61, $62, $E0, $21, $BB, $51, $E0, $93, $61, $94, $B1, $B1,
    $B4, $B5, $52, $E0, $A2, $50, $42, $E0, $87, $46, $47, $E8, $89, $52, $B3, $B4, $C1, $E0, $81,
    $E0, $22, $C1, $51, $E0, $89, $52, $EF, $02, $EA, $82, $50, $50, $61, $A4, $B5, $C1, $A5, $E0,
    $25, $40, $E0, $86, $47, $52, $61, $C1, $EF, $82, $BB, $EB, $02, $E8, $13, $E0, $17, $BB, $51,
    $E0, $87, $43, $BB, $BB, $61, $E6, $50, $50, $51, $E0, $27, $40, $61, $C3, $46, $47, $50, $EE,
    $03, $42, $61, $61, $BB, $51, $D6, $EB, $87, $E0, $1A, $41, $E1, $50, $61, $C5, $51, $BB, $BB,
    $C3, $EE, $86, $E8, $12, $E0, $13, $61, $52, $CF, $C1, $51, $E5, $52, $E0, $2C, $E8, $09, $BB,
    $41, $E0, $B3, $61, $52, $CE, $46, $47, $61, $E4, $42, $52, $EC, $82, $E0, $B3, $C1, $E4, $BB,
    $E0, $AE, $E0, $0A, $41, $E6, $46, $47, $E8, $85, $E0, $2D, $BB, $61, $52, $41, $DB, $42, $61,
    $52, $CC, $EA, $85, $E0, $AB, $61, $52, $41, $E2, $C1, $42, $61, $52, $61, $43, $BB, $42, $46,
    $47, $E0, $2F, $C2, $41, $BB, $40, $EB, $86, $BB, $42, $E0, $AE, $BB, $BB, $E9, $82, $EE, $08,
    $41, $C9, $46, $47, $E0, $2E, $E8, $0B, $61, $41, $BB, $61, $E0, $AF, $E0, $0C, $C1, $52, $46,
    $47, $E0, $1F, $BB, $E8, $19, $E1, $E0, $A2, $E0, $0C, $46, $47, $E8, $8B, $E3, $EA, $85, $E0,
    $A8, $61, $52, $61, $64, $61, $65, $C9, $EC, $83, $43, $BB, $61, $BB, $61, $E0, $AC, $46, $47,
    $61, $61, $64, $43, $BB, $64, $65, $64, $46, $47, $BB, $61, $BB, $40, $61, $46, $47, $E0, $2C,
    $BB, $61, $52, $43, $DD, $42, $ED, $82, $C1, $52, $CF, $E8, $1A, $E0, $0A, $46, $47, $43, $ED,
    $88, $61, $E9, $02, $E8, $22, $BB, $E8, $0C, $EF, $08, $40, $61, $C2, $BB, $61, $E0, $13, $46,
    $47, $E8, $99, $43, $E5, $40, $61, $E8, $16, $BB, $C3, $E0, $82, $60, $61, $60, $C1, $DE, $52,
    $E9, $86, $EA, $02, $43, $BB, $C4, $EF, $05, $E0, $13, $63, $46, $47, $46, $47, $E1, $43, $BB,
    $C1, $42, $EB, $03, $EA, $02, $C3, $46, $47, $E8, $85, $BB, $C4, $61, $40, $CF, $E8, $15, $43,
    $BB, $C2, $E0, $81, $D3, $40, $52, $E3, $EA, $03, $41, $36, $D3, $41, $E3, $40, $EC, $83, $E0,
    $17, $43, $BB, $BB, $D9, $BB, $60, $E2, $C1, $EF, $83, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F,
    $E0, $2D]
}

; Layout 000B: 40 by 48 tiles
dataStruct MapPiece000BPotos, {
  width_and_flags = $4F,
  height_and_flags = $5E,
  compressed_tiles = [$16, $05, $41, $2F, $5C, $83, $5D, $3E, $05, $05, $3F, $5C, $AC, $5D, $3E,
    $FF, $75, $74, $E8, $8D, $71, $3F, $5C, $AC, $5D, $3E, $72, $EF, $88, $E8, $87, $85, $84, $E8,
    $8D, $81, $E4, $BA, $EF, $88, $E8, $87, $74, $75, $E8, $8D, $73, $E4, $70, $EF, $88, $E8, $87,
    $84, $85, $E8, $8D, $BA, $E4, $80, $EF, $88, $E8, $87, $75, $74, $E8, $8C, $73, $00, $E1, $82,
    $E1, $72, $EF, $87, $E8, $88, $85, $84, $E8, $8C, $BA, $E2, $83, $E1, $BA, $EF, $87, $E8, $88,
    $74, $75, $E8, $8C, $71, $00, $4F, $5C, $AC, $E1, $00, $72, $73, $E8, $82, $EF, $82, $E8, $88,
    $84, $85, $E8, $8C, $81, $06, $14, $E1, $57, $14, $BA, $C4, $EF, $82, $E8, $88, $75, $74, $E8,
    $8A, $73, $72, $73, $2F, $4D, $AC, $5D, $2E, $44, $8C, $05, $C1, $D9, $72, $73, $E8, $89, $85,
    $84, $E8, $89, $35, $BA, $C1, $3F, $5C, $E1, $3E, $52, $05, $05, $00, $00, $62, $63, $EF, $02,
    $E8, $08, $74, $75, $E8, $87, $73, $72, $73, $8C, $C1, $E1, $82, $E3, $00, $C1, $64, $65, $EF,
    $02, $8C, $E2, $00, $BA, $00, $C1, $84, $85, $E8, $86, $35, $BA, $C1, $E4, $E0, $83, $45, $C3,
    $BA, $CC, $B9, $00, $C4, $75, $74, $E8, $87, $71, $8C, $C2, $76, $F1, $C1, $F1, $98, $99, $99,
    $9A, $EF, $03, $E0, $82, $20, $25, $70, $71, $E8, $82, $85, $84, $E8, $87, $81, $E3, $86, $F1,
    $C1, $F1, $A8, $93, $93, $AA, $E1, $6D, $7E, $6F, $8C, $AB, $80, $81, $E8, $84, $74, $75, $E8,
    $83, $BA, $E9, $82, $73, $E3, $8C, $3F, $5C, $AC, $5D, $3E, $52, $9B, $9C, $9C, $9D, $6D, $7E,
    $C1, $8F, $8C, $70, $75, $74, $E8, $84, $84, $85, $E8, $86, $35, $BA, $E6, $82, $E2, $EC, $83,
    $7E, $C1, $8F, $8C, $8C, $80, $85, $84, $E8, $84, $75, $74, $E8, $87, $71, $00, $C3, $E0, $82,
    $AC, $E5, $8D, $7E, $8F, $D9, $70, $75, $74, $E8, $85, $85, $84, $E8, $87, $81, $05, $05, $E6,
    $4E, $E4, $C4, $80, $85, $84, $E8, $85, $74, $75, $E8, $88, $71, $05, $05, $E3, $17, $AC, $11,
    $09, $70, $71, $E8, $86, $75, $74, $E8, $86, $84, $85, $E8, $88, $81, $E1, $C1, $11, $56, $E0,
    $81, $4A, $19, $80, $81, $E8, $86, $85, $84, $E8, $86, $75, $74, $E8, $89, $71, $70, $71, $F8,
    $CD, $72, $EF, $84, $E8, $8B, $85, $84, $E8, $89, $81, $80, $CF, $BA, $EF, $84, $E8, $8B, $74,
    $75, $E8, $8B, $73, $05, $00, $3F, $5C, $82, $5D, $3E, $52, $72, $EF, $85, $E8, $89, $84, $85,
    $E8, $8A, $81, $BA, $E3, $AC, $5D, $4E, $52, $BA, $EF, $84, $E8, $8A, $75, $74, $E8, $8A, $73,
    $8C, $C1, $11, $56, $E1, $11, $09, $BA, $72, $73, $72, $74, $75, $E8, $8A, $85, $84, $E8, $89,
    $35, $BA, $E2, $41, $2F, $5C, $AC, $4A, $19, $52, $BA, $C1, $84, $85, $E8, $8A, $74, $75, $E8,
    $87, $73, $72, $73, $8C, $C3, $3F, $5C, $17, $5D, $3E, $E1, $00, $BA, $72, $73, $72, $74, $75,
    $E8, $87, $84, $85, $E8, $86, $81, $BA, $C1, $E6, $AC, $E2, $8C, $EF, $02, $C1, $84, $85, $E8,
    $87, $75, $74, $E8, $86, $73, $8C, $C1, $6D, $6F, $E0, $09, $C2, $E1, $72, $73, $E8, $87, $85,
    $84, $E8, $85, $81, $BA, $8C, $6D, $7E, $C1, $E1, $76, $F1, $C1, $F1, $8C, $98, $99, $99, $9A,
    $8C, $BA, $E8, $08, $74, $75, $E8, $86, $71, $8C, $7E, $E4, $86, $F1, $C1, $F1, $8C, $A8, $93,
    $93, $AA, $8C, $8C, $8C, $E3, $00, $A0, $C1, $84, $85, $E8, $86, $81, $E6, $8C, $3F, $5C, $AC,
    $5D, $4E, $00, $00, $9B, $9C, $9C, $9D, $00, $00, $A0, $A0, $B9, $CB, $00, $A0, $75, $74, $E8,
    $86, $73, $8C, $8D, $E2, $6F, $E1, $11, $56, $E1, $11, $09, $00, $C5, $70, $71, $20, $25, $20,
    $71, $70, $71, $70, $85, $84, $E8, $86, $BA, $8C, $8C, $8D, $E1, $7E, $6F, $8C, $41, $2F, $5C,
    $AC, $4A, $19, $52, $E5, $80, $81, $30, $35, $E8, $84, $74, $75, $E8, $86, $71, $70, $71, $8C,
    $8D, $E1, $7E, $8C, $8C, $3F, $E1, $5D, $3E, $E4, $BA, $70, $75, $74, $E8, $86, $84, $85, $E8,
    $86, $81, $80, $81, $8C, $C5, $E1, $82, $E7, $80, $85, $84, $E8, $86, $75, $74, $E8, $89, $71,
    $70, $E8, $82, $E3, $83, $E5, $BA, $20, $75, $74, $E8, $87, $85, $84, $E8, $89, $81, $80, $E8,
    $82, $8C, $BA, $E1, $AC, $E6, $30, $85, $84, $E8, $87, $74, $75, $E8, $8D, $73, $BA, $BA, $4F,
    $E3, $70, $71, $70, $25, $20, $EF, $82, $E8, $87, $84, $85, $E8, $8C, $81, $BA, $BA, $06, $14,
    $E1, $57, $14, $30, $81, $30, $35, $30, $85, $84, $E8, $88, $75, $74, $E8, $8D, $71, $06, $14,
    $4D, $AC, $57, $14, $44, $72, $EF, $86, $E8, $87, $85, $84, $E8, $8D, $81, $2F, $4D, $AC, $5D,
    $2E, $44, $BA, $BA, $EF, $86, $E8, $87, $74, $75, $E8, $8D, $73, $3F, $5C, $E1, $3E, $70, $71,
    $70, $EF, $86, $E8, $87, $84, $85, $E8, $8D, $BA, $E3, $4E, $80, $81, $80, $EF, $86, $E8, $87,
    $75, $74, $E8, $8D, $71, $E0, $84, $72, $EF, $88, $E8, $87, $85, $84, $E8, $8D, $81, $E3, $2E,
    $BA, $EF, $88, $E8, $87, $74, $75, $E8, $8D, $73, $E0, $84, $70, $EF, $88, $E8, $87, $84, $85,
    $E8, $8D, $BA, $E3, $4E, $80, $EF, $88, $E8, $87]
}

; Layout 000C: 40 by 48 tiles
dataStruct MapPiece000CPotos, {
  width_and_flags = $4E,
  height_and_flags = $5E,
  compressed_tiles = [$61, $E8, $0F, $A2, $A3, $96, $92, $93, $BC, $BB, $E8, $0F, $E0, $12, $9E,
    $E1, $62, $E0, $23, $E0, $A3, $46, $47, $E0, $25, $E0, $83, $A6, $E0, $21, $46, $47, $E2, $A7,
    $E1, $46, $47, $E0, $A2, $9E, $E1, $61, $E0, $9E, $C2, $75, $85, $9E, $72, $00, $60, $46, $47,
    $E8, $83, $62, $63, $E8, $88, $E0, $0F, $A2, $A3, $9E, $92, $93, $BB, $61, $60, $CB, $E0, $97,
    $46, $47, $46, $47, $E1, $96, $E2, $60, $BB, $61, $50, $EF, $85, $E8, $87, $E0, $8C, $52, $E0,
    $83, $A6, $E1, $BC, $BB, $61, $43, $D1, $60, $42, $EF, $82, $60, $C1, $61, $60, $CF, $C3, $46,
    $47, $46, $47, $61, $43, $BB, $E1, $9E, $E3, $C3, $60, $CF, $C1, $E0, $0A, $C1, $43, $BB, $BB,
    $C1, $00, $C3, $E5, $C1, $40, $E0, $85, $E8, $0E, $BB, $C3, $66, $67, $97, $56, $57, $E6, $B0,
    $F1, $61, $E8, $12, $E4, $A2, $A3, $96, $92, $93, $E4, $B0, $B1, $B9, $B5, $A5, $E2, $ED, $83,
    $C1, $E3, $46, $C4, $47, $41, $E5, $A6, $E2, $51, $E1, $40, $B3, $B4, $B4, $A5, $61, $52, $E0,
    $0B, $C6, $52, $61, $41, $BB, $40, $E0, $85, $50, $51, $61, $61, $A4, $B7, $A5, $52, $E0, $0D,
    $E0, $85, $61, $47, $CB, $E5, $BB, $52, $61, $52, $61, $C2, $52, $61, $BB, $C6, $E0, $8A, $C3,
    $52, $E2, $84, $74, $BC, $40, $ED, $03, $CC, $E0, $0B, $E0, $85, $47, $E3, $61, $BB, $73, $AE,
    $96, $92, $BC, $ED, $04, $E0, $10, $E0, $8A, $BB, $BB, $A2, $A3, $A6, $92, $93, $BB, $BB, $C1,
    $E0, $11, $E0, $84, $47, $E4, $C1, $E1, $E0, $81, $93, $62, $E2, $E8, $0D, $E0, $8E, $61, $52,
    $E0, $84, $BC, $E0, $1D, $46, $47, $BB, $BB, $E0, $84, $BC, $62, $E8, $0F, $E0, $8E, $43, $BB,
    $BB, $73, $AE, $84, $74, $BC, $60, $E0, $93, $46, $C3, $47, $EB, $82, $47, $61, $E0, $81, $BB,
    $A2, $A3, $AE, $92, $93, $BB, $62, $63, $E0, $9B, $52, $BB, $51, $E2, $96, $E2, $64, $BB, $65,
    $E0, $95, $46, $47, $46, $47, $61, $43, $E0, $81, $50, $E5, $BB, $65, $64, $62, $63, $E0, $95,
    $52, $61, $94, $B2, $E0, $09, $C2, $64, $64, $E0, $92, $47, $61, $94, $B1, $B4, $B5, $E1, $BB,
    $00, $C3, $BC, $E3, $C1, $62, $63, $E8, $87, $E0, $8A, $B3, $B4, $E1, $41, $E1, $66, $67, $97,
    $56, $57, $BB, $34, $CE, $60, $C2, $E0, $87, $E0, $0A, $61, $E1, $A2, $A3, $AE, $92, $93, $E0,
    $86, $E8, $09, $E0, $0A, $A4, $E1, $B4, $95, $52, $41, $BB, $73, $AE, $84, $74, $E5, $40, $61,
    $C1, $E0, $8A, $46, $C3, $47, $61, $61, $A4, $E1, $B1, $95, $61, $BB, $A2, $A3, $AE, $92, $93,
    $E1, $50, $40, $61, $52, $E5, $C2, $E0, $8B, $C1, $A4, $B7, $C1, $61, $41, $E1, $96, $E2, $51,
    $40, $61, $61, $60, $CC, $EA, $85, $E8, $0D, $52, $CA, $E1, $A6, $E0, $83, $ED, $82, $E5, $E8,
    $16, $52, $E1, $A7, $E2, $40, $61, $61, $60, $E0, $1C, $60, $E1, $96, $E2, $52, $E2, $F1, $46,
    $C7, $E0, $10, $60, $E5, $BC, $EC, $83, $D7, $C6, $46, $E8, $0A, $47, $60, $BB, $75, $85, $9E,
    $72, $00, $60, $61, $CA, $E0, $0E, $E0, $8C, $BB, $75, $85, $9E, $72, $00, $BB, $BB, $EF, $87,
    $C6, $BB, $C2, $E0, $0C, $A2, $A3, $9E, $92, $93, $BB, $61, $62, $46, $E8, $0D, $E0, $12, $96,
    $E1, $BC, $40, $EF, $88, $E0, $8A, $47, $E8, $0A, $63, $E5, $61, $E0, $13, $EF, $8C, $E0, $2C,
    $62, $46, $E8, $0F, $E0, $AB, $47, $E8, $0A, $63, $E0, $16]
}

; Layout 000D: 3 by 2
dataStruct MapPiece000DPotosPit, {
  width_and_flags = $04,
  height_and_flags = $02,
  compressed_tiles = [$BC, $C4]
}

; Layout 000E: 52 by 52 tiles
dataStruct MapPiece000EPotos, {
  width_and_flags = $66,
  height_and_flags = $66,
  compressed_tiles = [$BB, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $5B, $01, $F1, $E8, $82,
    $04, $E0, $15, $7B, $8B, $E8, $8B, $4B, $4C, $E8, $83, $7B, $4C, $4B, $01, $12, $13, $E8, $82,
    $14, $E0, $96, $A9, $E8, $0A, $E0, $87, $70, $71, $21, $F1, $E8, $82, $24, $E0, $14, $7B, $8B,
    $00, $94, $00, $02, $03, $02, $03, $04, $94, $7F, $E1, $7B, $4C, $4B, $4C, $4B, $8B, $4B, $8B,
    $80, $94, $09, $00, $0C, $F1, $00, $30, $E0, $95, $AC, $94, $94, $11, $F1, $12, $13, $14, $94,
    $B9, $7F, $A9, $A9, $E0, $83, $EA, $02, $75, $BC, $19, $00, $1C, $B0, $42, $00, $40, $E0, $13,
    $7B, $8B, $A0, $C1, $21, $F1, $22, $23, $24, $BC, $B9, $B9, $7F, $A9, $7B, $8B, $7B, $8B, $7F,
    $BA, $BA, $75, $94, $29, $2A, $2C, $B1, $2E, $2B, $2D, $4B, $E0, $93, $AE, $A0, $BC, $BB, $09,
    $00, $0C, $F1, $30, $E2, $E8, $08, $E1, $90, $90, $9B, $F1, $D9, $B9, $E0, $0F, $7B, $8B, $7B,
    $8B, $AC, $E1, $BC, $19, $00, $1C, $B0, $42, $40, $A4, $94, $E8, $09, $E3, $94, $A0, $EA, $02,
    $6C, $E0, $90, $AE, $AE, $AC, $BA, $B7, $C1, $29, $2A, $2C, $B1, $2E, $2D, $95, $94, $01, $00,
    $02, $C1, $03, $02, $00, $02, $94, $76, $F1, $C1, $5F, $CA, $BB, $E0, $0A, $7B, $8B, $E8, $82,
    $35, $00, $94, $C4, $BC, $BC, $9B, $F1, $EB, $82, $11, $12, $C2, $13, $E8, $82, $94, $86, $F1,
    $C1, $5F, $CB, $E6, $7B, $8B, $7B, $8B, $BA, $C1, $35, $C1, $94, $94, $91, $92, $E8, $87, $E2,
    $21, $22, $C2, $23, $E8, $82, $A4, $EE, $02, $C1, $5F, $C9, $BB, $C7, $BA, $C2, $94, $94, $94,
    $3F, $C1, $D9, $A1, $A2, $E8, $87, $A0, $94, $BC, $09, $00, $0B, $C9, $0C, $0D, $00, $30, $A4,
    $98, $F1, $E1, $C2, $4B, $E7, $EE, $84, $C2, $B4, $94, $A0, $A0, $D7, $C1, $E2, $19, $00, $1B,
    $C9, $1C, $B0, $42, $40, $A4, $A8, $93, $AA, $A0, $C3, $B9, $E0, $11, $94, $E1, $90, $C5, $94,
    $98, $F1, $94, $29, $2B, $C2, $2C, $B1, $2E, $2D, $95, $E3, $BC, $C1, $A0, $6C, $E0, $0B, $EC,
    $04, $35, $94, $94, $A0, $E7, $A8, $93, $AA, $BA, $BB, $C2, $BA, $9B, $F1, $94, $EE, $83, $E4,
    $BB, $BB, $E8, $0F, $3F, $6C, $6D, $94, $C1, $05, $F2, $94, $94, $E3, $C5, $94, $94, $C1, $9B,
    $F1, $E3, $6C, $E0, $11, $C2, $E1, $05, $31, $26, $27, $32, $08, $A4, $9B, $F1, $94, $B7, $E4,
    $00, $9E, $C3, $00, $E3, $BB, $E0, $0C, $BD, $C5, $8B, $00, $94, $25, $00, $1B, $1D, $1B, $28,
    $6C, $6D, $94, $6C, $6D, $91, $92, $E3, $AE, $AE, $90, $C1, $9E, $9E, $A0, $C2, $4B, $E0, $13,
    $A9, $A9, $00, $19, $00, $1C, $B0, $1E, $40, $BB, $BB, $94, $C9, $A1, $A2, $94, $C2, $9E, $9E,
    $E4, $B9, $C3, $E0, $13, $6D, $A9, $A9, $29, $2B, $2C, $B1, $2E, $2D, $4B, $4C, $BB, $4B, $4C,
    $E0, $81, $E0, $0A, $AC, $94, $6C, $6D, $6C, $E0, $13, $BD, $E1, $A9, $94, $9B, $F1, $BA, $C4,
    $E0, $85, $AE, $C7, $BB, $E8, $0E, $E6, $8B, $E2, $00, $94, $BA, $B7, $C5, $E0, $85, $00, $E7,
    $7B, $E0, $15, $A9, $00, $C1, $01, $C9, $02, $02, $03, $C1, $04, $94, $E0, $81, $A0, $C2, $94,
    $C3, $00, $A9, $C2, $E0, $15, $6D, $E2, $BC, $C2, $12, $13, $C1, $14, $94, $C1, $34, $34, $94,
    $91, $92, $E8, $85, $6C, $6D, $6C, $BD, $E8, $15, $9E, $C1, $BC, $05, $08, $BC, $22, $23, $C1,
    $24, $A4, $E4, $A1, $A2, $E8, $85, $BB, $E8, $10, $E6, $8B, $6C, $6D, $9E, $05, $F2, $0F, $00,
    $0C, $0D, $30, $E1, $43, $F1, $33, $E0, $81, $94, $6C, $6D, $6C, $6D, $A0, $7B, $E0, $17, $C2,
    $9E, $15, $F2, $1F, $00, $1C, $B0, $37, $E1, $3B, $F2, $E0, $81, $94, $BB, $C2, $B9, $BC, $E0,
    $18, $7B, $8B, $AE, $09, $00, $00, $30, $2F, $2F, $2C, $B1, $47, $95, $BB, $A0, $C4, $6C, $4B,
    $4C, $4B, $4C, $B9, $A9, $7B, $E0, $17, $AE, $C1, $19, $E1, $40, $BC, $B7, $C5, $94, $C3, $BB,
    $C2, $B9, $A0, $A9, $A9, $E0, $16, $8B, $00, $C1, $46, $2B, $F1, $95, $94, $00, $9E, $9E, $00,
    $B9, $C1, $E0, $81, $E1, $4B, $E1, $35, $35, $A0, $00, $D1, $E0, $15, $A9, $A9, $E1, $C3, $94,
    $94, $9E, $90, $CE, $A9, $C1, $E1, $3F, $BC, $A0, $94, $BC, $3F, $E0, $15, $6D, $E0, $82, $C4,
    $E0, $82, $BC, $C3, $E1, $6C, $6D, $6C, $BD, $C1, $BC, $B4, $B4, $BC, $EB, $02, $E8, $14, $9E,
    $C6, $94, $C4, $E0, $83, $BD, $C4, $35, $94, $94, $35, $E0, $17, $6D, $6C, $E8, $8F, $4B, $E3,
    $8B, $3F, $E1, $3F, $7B, $E0, $0E, $BB, $E8, $1D, $A9, $94, $94, $00, $D9, $EF, $89, $E8, $22,
    $8B, $E1, $A0, $D1, $94, $E0, $2C, $A9, $00, $E0, $81, $E0, $2F, $BB, $94, $94, $B6, $C1, $7B,
    $E0, $2E, $B6, $C2, $EF, $8A, $E0, $22, $8B, $E0, $32, $E0, $95]
}

; Layout 000F: 52 by 52 tiles
dataStruct MapPiece000FPotos, {
  width_and_flags = $66,
  height_and_flags = $66,
  compressed_tiles = [$6C, $6B, $E8, $B1, $5B, $5C, $E8, $B1, $6B, $6C, $E8, $B1, $5C, $5B, $E8,
    $9C, $68, $67, $EF, $8D, $E8, $84, $6C, $6B, $E8, $B1, $5B, $5C, $E8, $B1, $6B, $6C, $E8, $B1,
    $5C, $5B, $E8, $B1, $6C, $6B, $E8, $B1, $5B, $5C, $E8, $B1, $6B, $6C, $E8, $B1, $5C, $5B, $E8,
    $88, $68, $67, $E8, $89, $EF, $83, $E8, $83, $68, $67, $00, $C5, $EF, $86, $E8, $84, $6C, $6B,
    $E8, $88, $00, $E8, $0A, $EF, $83, $E8, $83, $EF, $87, $00, $EF, $86, $E8, $84, $5B, $5C, $E8,
    $87, $68, $00, $09, $0A, $00, $65, $CA, $E9, $83, $67, $5B, $5C, $5B, $5C, $68, $67, $68, $E0,
    $08, $EF, $83, $E8, $87, $6B, $6C, $E8, $87, $00, $27, $19, $1A, $DD, $26, $CA, $6B, $6C, $6B,
    $6C, $00, $50, $51, $D2, $5D, $E9, $84, $EF, $83, $E8, $87, $5C, $5B, $E8, $86, $68, $27, $00,
    $29, $2A, $D6, $26, $65, $72, $67, $68, $67, $68, $72, $60, $61, $00, $64, $00, $6D, $CA, $6D,
    $00, $67, $5B, $5C, $E8, $88, $6C, $6B, $E8, $86, $00, $C1, $29, $CD, $55, $C9, $26, $65, $D3,
    $27, $CF, $C3, $6B, $6C, $E8, $88, $5B, $5C, $E8, $83, $68, $67, $68, $E1, $66, $E1, $5D, $E6,
    $C1, $26, $27, $D7, $C5, $59, $5C, $5B, $E8, $88, $6B, $6C, $E8, $83, $00, $C1, $27, $00, $56,
    $66, $00, $6D, $CE, $08, $EA, $8A, $C5, $69, $6C, $6B, $E8, $88, $67, $68, $E8, $83, $E1, $27,
    $CF, $C4, $18, $EA, $8A, $C1, $4E, $C9, $59, $5C, $5B, $E8, $86, $68, $67, $68, $00, $00, $C2,
    $A7, $27, $D5, $54, $54, $D7, $E8, $0C, $3F, $C9, $69, $6C, $6B, $E8, $86, $EF, $82, $E8, $23,
    $4F, $C9, $67, $5B, $5C, $E8, $86, $E0, $16, $64, $00, $5D, $00, $5E, $5F, $D1, $4D, $CF, $C2,
    $6B, $6C, $E8, $86, $E2, $5A, $59, $E8, $82, $E4, $26, $27, $01, $02, $E7, $6D, $00, $6E, $6F,
    $E0, $89, $C2, $59, $5C, $5B, $E8, $86, $59, $5A, $59, $6A, $69, $E8, $82, $A7, $E0, $84, $10,
    $F2, $E4, $00, $50, $51, $50, $51, $EC, $85, $C3, $66, $56, $66, $00, $69, $6C, $6B, $E8, $86,
    $69, $6A, $69, $5B, $5C, $E8, $82, $5A, $59, $5A, $E1, $10, $20, $F2, $13, $E4, $60, $61, $60,
    $61, $E0, $09, $56, $66, $56, $59, $5C, $5B, $E8, $8A, $6B, $6C, $E8, $82, $6A, $69, $6A, $E1,
    $20, $CB, $23, $CF, $E8, $0A, $E0, $82, $69, $6C, $6B, $E8, $8A, $5C, $5B, $E8, $84, $68, $E1,
    $C5, $59, $5A, $E9, $03, $C4, $16, $CC, $17, $E0, $83, $67, $5B, $5C, $E8, $8A, $6C, $6B, $E8,
    $84, $00, $17, $C9, $3E, $A8, $2E, $A8, $00, $69, $6A, $E9, $03, $C6, $B1, $F1, $DE, $6B, $6C,
    $E8, $8A, $5B, $5C, $E8, $84, $5A, $00, $17, $00, $6D, $00, $2F, $C9, $67, $68, $58, $67, $68,
    $E7, $B4, $F1, $DB, $59, $5A, $59, $5C, $5B, $E8, $8A, $6B, $6C, $E8, $84, $6A, $00, $E8, $08,
    $03, $C9, $30, $F1, $32, $F1, $EF, $86, $17, $00, $69, $6A, $69, $6C, $6B, $E8, $8A, $5C, $5B,
    $E8, $84, $68, $65, $65, $00, $17, $CF, $00, $40, $42, $3C, $42, $F1, $EF, $08, $67, $5B, $5C,
    $E8, $8C, $6C, $6B, $E8, $84, $00, $C2, $E0, $09, $3A, $37, $37, $43, $1E, $3B, $26, $EF, $88,
    $6B, $6C, $E8, $8C, $5B, $5C, $E8, $84, $5A, $65, $72, $72, $00, $0B, $0C, $D5, $40, $42, $3C,
    $1D, $42, $4C, $43, $44, $E3, $26, $00, $59, $5A, $59, $5C, $5B, $E8, $8C, $6B, $6C, $E8, $84,
    $6A, $72, $72, $65, $2B, $1C, $1B, $2C, $E4, $35, $36, $1D, $42, $4C, $42, $1D, $39, $E0, $85,
    $69, $6A, $69, $6C, $6B, $E8, $8C, $5C, $5B, $E8, $84, $68, $59, $5A, $00, $1C, $C9, $1B, $CD,
    $45, $46, $2D, $48, $48, $49, $00, $00, $59, $5A, $59, $5A, $00, $67, $5B, $5C, $E8, $8E, $6C,
    $6B, $E8, $84, $00, $69, $6A, $D4, $73, $5D, $D7, $C3, $69, $6A, $69, $6A, $00, $00, $6B, $6C,
    $E8, $8E, $5B, $5C, $E8, $84, $5A, $67, $68, $E5, $6D, $D3, $0F, $CD, $59, $5C, $5B, $5C, $68,
    $00, $54, $67, $5B, $5C, $E8, $8D, $6B, $6C, $E8, $84, $6A, $00, $00, $17, $00, $5E, $5F, $E1,
    $CC, $03, $CD, $69, $6C, $6B, $6C, $EB, $83, $6B, $6C, $E8, $8D, $5C, $5B, $E8, $84, $68, $E1,
    $C1, $6E, $6F, $00, $55, $CF, $C3, $67, $5B, $5C, $68, $EB, $86, $E8, $8C, $6C, $6B, $E8, $84,
    $00, $72, $72, $65, $DD, $16, $C9, $17, $CF, $6B, $6C, $A4, $A5, $00, $26, $A5, $A4, $6B, $6C,
    $E8, $8C, $5B, $5C, $E8, $84, $5A, $65, $65, $72, $C3, $E1, $00, $65, $CA, $17, $16, $D1, $59,
    $5A, $59, $5C, $5B, $5A, $A6, $E0, $81, $A6, $EB, $82, $E8, $8C, $6B, $6C, $E8, $84, $6A, $E0,
    $81, $C1, $65, $C9, $17, $00, $26, $00, $56, $66, $E8, $82, $E1, $69, $6A, $69, $6C, $6B, $6A,
    $E3, $EB, $82, $E8, $8C, $5C, $5B, $E8, $85, $5A, $59, $E8, $8F, $5C, $5B, $E8, $82, $68, $A4,
    $E1, $A4, $67, $EC, $83, $E8, $8A, $6C, $6B, $E8, $85, $6A, $69, $E8, $8F, $6C, $6B, $E8, $82,
    $00, $27, $CB, $EC, $83, $E8, $8A, $5B, $5C, $E8, $9B, $68, $00, $C1, $16, $00, $59, $EF, $88,
    $E8, $85, $6B, $6C, $E8, $9B, $00, $C4, $69, $EF, $88, $E8, $85, $5C, $5B, $E8, $9B, $5A, $27,
    $E3, $67, $EF, $88, $E8, $85, $6C, $6B, $E8, $9B, $6A, $E0, $81, $16, $72, $72, $00, $EF, $88,
    $E8, $85, $5B, $5C, $E8, $9B, $68, $00, $16, $72, $C1, $59, $EF, $88, $E8, $85, $6B, $6C, $E8,
    $9B, $00, $00, $72, $C2, $69, $EF, $88, $E8, $85, $5C, $5B, $E8, $9B, $5A, $E4, $67, $EF, $88,
    $E8, $85]
}

; Layout 0010: 64 by 40 tiles
dataStruct MapPiece0010Potos, {
  width_and_flags = $7E,
  height_and_flags = $4E,
  compressed_tiles = [$00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $0B, $17, $17, $38, $39, $E0, $21,
    $06, $17, $17, $00, $06, $E8, $82, $E0, $10, $05, $07, $00, $48, $49, $E0, $0A, $17, $EA, $04,
    $EA, $84, $E0, $0B, $16, $00, $1C, $00, $16, $07, $16, $00, $E0, $10, $15, $EF, $8E, $C1, $05,
    $E0, $93, $C2, $20, $22, $EF, $8D, $E8, $0B, $2A, $E0, $0A, $15, $E0, $16, $30, $32, $22, $E0,
    $13, $02, $24, $19, $03, $E0, $0B, $3A, $ED, $09, $E0, $0D, $40, $42, $32, $22, $E0, $93, $34,
    $0B, $EE, $0A, $05, $ED, $8A, $E0, $0E, $50, $51, $C1, $E0, $0B, $26, $27, $E9, $03, $C1, $58,
    $59, $E0, $0A, $15, $24, $D3, $25, $E0, $0C, $24, $EE, $8C, $E0, $08, $36, $37, $E9, $03, $E8,
    $0F, $34, $CB, $35, $E0, $0B, $02, $34, $19, $03, $E0, $13, $46, $47, $E9, $03, $E8, $22, $08,
    $09, $E0, $94, $56, $57, $E9, $03, $E0, $0E, $2A, $E0, $12, $E8, $1D, $70, $72, $72, $71, $E0,
    $9D, $C2, $70, $72, $72, $71, $E0, $16, $00, $75, $75, $EF, $8D, $E0, $94, $75, $75, $E0, $97,
    $E0, $0F, $70, $72, $72, $71, $E0, $2C, $E8, $0F, $75, $75, $E0, $92, $E8, $2A, $E0, $3F, $E8,
    $7F, $E0, $68, $06, $E9, $03, $EA, $02, $E0, $37, $16, $E9, $03, $16, $05, $E0, $20, $22, $E0,
    $16, $C5, $15, $E0, $20, $32, $22, $07, $28, $29, $E0, $13, $0C, $CC, $2A, $2A, $E0, $1D, $52,
    $42, $43, $E0, $9B, $C7, $18, $E0, $17, $62, $52, $53, $DA, $2A, $E0, $13, $25, $C9, $02, $EC,
    $87, $19, $E0, $17, $00, $62, $63, $E0, $15, $02, $19, $35, $03, $E0, $82, $19, $00, $08, $09,
    $0B, $35, $00, $15, $E0, $17, $2A, $C1, $DA, $1B, $E0, $93, $0B, $CB, $01, $E9, $86, $E0, $17,
    $0D, $0E, $D3, $E0, $92, $00, $58, $59, $EF, $8D, $E0, $15, $1D, $1E, $E0, $17, $E8, $25, $2A,
    $2A, $D2, $1B, $3A, $E0, $3A, $2A, $1B, $3A, $E0, $3A, $E8, $1B, $70, $72, $72, $71, $E0, $3B,
    $00, $75, $75, $E0, $BC, $E0, $35]
}

; Layout 0011: 64 by 40 tiles
dataStruct MapPiece0011Potos, {
  width_and_flags = $7E,
  height_and_flags = $4E,
  compressed_tiles = [$01, $E8, $7F, $E0, $7F, $E0, $47, $57, $58, $C7, $59, $E0, $1B, $57, $58,
    $C7, $59, $E0, $0D, $67, $56, $50, $C1, $33, $74, $75, $50, $33, $69, $E5, $57, $58, $C6, $59,
    $E0, $0B, $67, $56, $50, $C3, $32, $50, $33, $69, $E0, $09, $57, $58, $C1, $6B, $03, $04, $60,
    $60, $41, $84, $85, $60, $41, $E6, $67, $56, $50, $54, $55, $D2, $33, $EF, $86, $C1, $57, $58,
    $C1, $6B, $03, $04, $60, $C2, $40, $60, $41, $E0, $0A, $67, $7C, $7D, $7D, $7E, $13, $14, $12,
    $70, $43, $CA, $43, $E7, $03, $04, $64, $65, $05, $F2, $E0, $08, $67, $7C, $7D, $7D, $7E, $13,
    $14, $70, $C2, $42, $70, $43, $E0, $0B, $AD, $09, $0A, $AE, $23, $24, $22, $86, $BC, $C2, $B8,
    $E7, $13, $14, $70, $12, $15, $F2, $E0, $09, $AC, $09, $0A, $AE, $23, $24, $BC, $C1, $3B, $3C,
    $50, $50, $E0, $0C, $19, $1A, $AE, $A9, $BA, $BA, $B5, $0D, $0F, $D1, $E0, $08, $23, $24, $99,
    $22, $F2, $27, $E0, $0A, $19, $1A, $AE, $A9, $BC, $C2, $B8, $4F, $5E, $60, $E0, $0B, $AA, $9A,
    $99, $9A, $99, $E1, $29, $1D, $1F, $2A, $BA, $99, $E7, $0C, $90, $91, $C2, $92, $0C, $E0, $09,
    $BC, $C7, $B8, $C2, $E0, $0C, $99, $C2, $B7, $BA, $BA, $3D, $3F, $D1, $E0, $08, $1C, $E5, $1C,
    $E0, $09, $AA, $B7, $C6, $BC, $C1, $9A, $E0, $0B, $AF, $AF, $99, $C9, $E2, $C3, $E0, $08, $2C,
    $0B, $C4, $1B, $E0, $0B, $0D, $0F, $D4, $99, $C2, $E0, $0D, $AA, $C9, $A3, $E0, $0E, $3D, $3E,
    $C4, $3F, $E0, $0A, $29, $2D, $2F, $2A, $E4, $9B, $E0, $13, $B7, $C4, $E0, $08, $83, $BA, $C4,
    $BC, $E0, $09, $86, $BA, $3D, $3F, $D1, $E0, $91, $77, $78, $C6, $99, $99, $D2, $79, $E6, $86,
    $E0, $0F, $77, $78, $C4, $99, $99, $D4, $79, $E0, $09, $E8, $08, $E1, $ED, $89, $67, $AA, $B7,
    $C4, $99, $E0, $08, $C6, $E1, $EF, $8D, $E0, $0A, $7F, $7F, $E0, $09, $77, $78, $C1, $99, $99,
    $D2, $79, $E0, $0E, $BF, $BF, $E0, $18, $E8, $0F, $E1, $EF, $8D, $E8, $2F, $7F, $7F, $E0, $3D,
    $E8, $7F, $E0, $26, $57, $58, $58, $59, $E9, $82, $E8, $09, $59, $E0, $2D, $67, $56, $33, $69,
    $67, $56, $35, $50, $32, $54, $55, $32, $50, $50, $33, $7D, $7D, $69, $E0, $16, $57, $58, $C4,
    $59, $E0, $0F, $66, $41, $6A, $6B, $66, $45, $60, $40, $64, $65, $03, $04, $03, $04, $09, $0A,
    $E0, $17, $67, $50, $C1, $38, $39, $33, $69, $E0, $0F, $76, $43, $32, $33, $76, $70, $70, $0C,
    $C9, $13, $14, $13, $14, $19, $1A, $E0, $16, $57, $6B, $5E, $60, $60, $48, $49, $41, $E0, $10,
    $AA, $BC, $40, $41, $86, $D9, $1C, $AA, $99, $23, $24, $23, $24, $4D, $BB, $E0, $16, $67, $5F,
    $4F, $5E, $70, $C1, $43, $E0, $11, $B5, $42, $43, $A4, $D9, $E2, $C3, $BB, $0D, $E0, $17, $83,
    $5F, $4E, $BC, $C1, $B8, $E0, $12, $C4, $E7, $2D, $E0, $18, $83, $21, $E0, $16, $0D, $0F, $D1,
    $29, $2C, $0B, $C4, $0D, $0F, $E0, $18, $B8, $B8, $E0, $15, $29, $1D, $1F, $2A, $BA, $BA, $3D,
    $3E, $C4, $2D, $2F, $E0, $17, $AA, $99, $BC, $E0, $14, $86, $BA, $3D, $3F, $D3, $28, $E9, $83,
    $BC, $3D, $3F, $E0, $99, $99, $C2, $E0, $92, $BA, $E8, $0A, $BC, $C1, $E0, $1C, $D9, $E0, $3A,
    $C4, $E0, $11, $B7, $E8, $0A, $9B, $99, $99, $E0, $16, $77, $78, $C5, $79, $E0, $0E, $77, $78,
    $C3, $99, $99, $D7, $78, $79, $E0, $15, $E8, $1D, $E1, $EF, $8D, $E0, $2F, $7F, $7F, $E0, $32]
}

; Layout 0012: 32 by 24 tiles
dataStruct MapPiece0012Potos, {
  width_and_flags = $3E,
  height_and_flags = $2E,
  compressed_tiles = [$00, $E8, $7F, $E0, $44, $06, $38, $39, $D1, $00, $EA, $02, $E0, $16, $16,
    $48, $49, $D1, $05, $EA, $02, $E4, $07, $E0, $10, $26, $27, $19, $26, $27, $15, $26, $27, $ED,
    $83, $05, $E0, $92, $36, $37, $E9, $05, $2A, $00, $06, $00, $15, $00, $3A, $E0, $10, $46, $47,
    $E9, $06, $00, $16, $CC, $25, $E0, $0E, $56, $57, $E9, $06, $C6, $35, $E0, $0E, $E8, $08, $2B,
    $F1, $EF, $8C, $E0, $09, $04, $CC, $3B, $F1, $E0, $16, $C5, $4B, $F1, $E0, $14, $02, $19, $0B,
    $03, $ED, $06, $70, $60, $60, $71, $E0, $91, $08, $09, $ED, $08, $75, $75, $E0, $91, $E8, $0B,
    $E0, $1F, $E8, $7F, $E0, $2C]
}

; Layout 0013: 32 by 24 tiles
dataStruct MapPiece0013Potos, {
  width_and_flags = $3E,
  height_and_flags = $2E,
  compressed_tiles = [$01, $E8, $7F, $E0, $23, $57, $58, $C7, $59, $ED, $86, $59, $01, $E0, $0B,
    $67, $56, $54, $55, $50, $32, $50, $54, $55, $33, $69, $01, $67, $32, $35, $50, $50, $EB, $82,
    $E0, $0C, $66, $64, $65, $60, $40, $60, $64, $65, $41, $E2, $40, $45, $60, $03, $04, $E0, $0E,
    $76, $70, $12, $70, $40, $12, $70, $70, $43, $6A, $58, $6B, $0C, $70, $70, $13, $14, $E0, $0E,
    $AF, $AF, $22, $E9, $04, $B9, $32, $50, $33, $1C, $90, $91, $23, $24, $E0, $10, $A4, $E9, $05,
    $40, $60, $41, $E2, $91, $92, $E0, $17, $42, $70, $43, $2C, $0B, $C2, $E0, $0E, $AA, $B7, $C6,
    $BC, $C1, $3D, $3E, $C1, $3F, $E0, $1A, $C4, $E0, $11, $2B, $E0, $1C, $B5, $0D, $0F, $D1, $B7,
    $5A, $78, $C2, $5B, $99, $99, $5A, $78, $79, $E0, $0E, $29, $2D, $1F, $2A, $BA, $B7, $8A, $68,
    $C3, $E1, $D1, $4B, $E0, $0E, $BA, $3D, $3F, $D1, $E6, $BF, $BF, $E0, $0F, $77, $78, $C5, $79,
    $EF, $86, $E8, $0F, $4A, $68, $C5, $4B, $E0, $36, $E8, $5A]
}

; Layout 0014: 30 by 30
dataStruct MapPiece0014PotosPit, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tiles = [$05, $E8, $22, $4E, $08, $08, $4F, $EC, $0D, $E0, $09, $4E, $08, $09, $0B,
    $0B, $07, $08, $08, $4F, $EC, $05, $4F, $E0, $0D, $06, $0B, $0C, $0E, $0E, $0A, $0B, $0B, $07,
    $09, $EC, $04, $07, $4F, $E0, $0D, $0E, $0F, $11, $11, $0D, $0E, $0E, $0A, $0C, $EC, $04, $0A,
    $04, $E0, $0C, $5E, $03, $12, $9A, $9A, $10, $11, $11, $0D, $0F, $11, $EC, $03, $0D, $07, $08,
    $4F, $E0, $0A, $05, $06, $15, $99, $92, $96, $9A, $9A, $10, $12, $9A, $97, $90, $90, $96, $10,
    $0A, $0B, $04, $E0, $09, $4E, $4F, $5E, $49, $40, $46, $92, $90, $90, $96, $97, $90, $93, $99,
    $99, $92, $96, $0D, $01, $5F, $E0, $09, $F3, $90, $32, $46, $99, $99, $92, $90, $93, $46, $C1,
    $95, $90, $10, $04, $05, $E0, $0A, $0B, $0B, $0C, $93, $99, $46, $84, $F1, $99, $46, $C2, $30,
    $90, $96, $07, $08, $4F, $E6, $4E, $08, $09, $0E, $0E, $0F, $46, $C1, $8A, $8F, $9E, $85, $86,
    $E1, $40, $92, $90, $90, $0A, $0B, $07, $4F, $E5, $5E, $03, $01, $03, $11, $12, $32, $E1, $46,
    $8A, $8B, $8B, $8C, $E0, $82, $46, $99, $92, $01, $F3, $C5, $5E, $5F, $06, $14, $97, $93, $E2,
    $C4, $29, $00, $46, $47, $02, $5F, $05, $5E, $5F, $05, $C6, $4E, $09, $85, $86, $00, $E7, $EC,
    $02, $04, $05, $05, $4E, $08, $4F, $DC, $4E, $4F, $05, $06, $0C, $88, $9E, $85, $85, $86, $46,
    $40, $C9, $84, $EB, $02, $47, $5F, $4E, $08, $09, $0B, $07, $4F, $E3, $09, $07, $F1, $0F, $8B,
    $8F, $88, $88, $89, $E0, $83, $8A, $8F, $89, $46, $07, $F1, $0B, $0C, $0E, $01, $5F, $E3, $02,
    $03, $0B, $0C, $11, $29, $8A, $8F, $88, $9E, $86, $E2, $46, $8A, $8C, $98, $0A, $F1, $0E, $01,
    $02, $5F, $05, $C4, $5E, $03, $01, $02, $49, $00, $87, $88, $88, $89, $E3, $46, $30, $90, $0D,
    $F1, $11, $04, $05, $4E, $4F, $D5, $5E, $5F, $4E, $09, $84, $9F, $E6, $95, $90, $90, $10, $F1,
    $9A, $07, $F1, $04, $E5, $C1, $06, $0C, $87, $88, $88, $8E, $8C, $E1, $47, $02, $49, $92, $90,
    $96, $9A, $97, $90, $0A, $0B, $01, $5F, $E7, $5E, $03, $8A, $8B, $8B, $8C, $00, $00, $46, $07,
    $4F, $06, $95, $90, $93, $50, $93, $00, $F1, $5F, $05, $E8, $08, $5E, $02, $49, $46, $46, $47,
    $02, $02, $F1, $5E, $49, $99, $29, $EC, $02, $5F, $05, $E8, $0C, $5E, $02, $02, $5F, $EA, $82,
    $5F, $05, $EC, $05, $E8, $7F, $E0, $59]
}

; Layout 0015: 30 by 30
dataStruct MapPiece0015PotosPit, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tiles = [$00, $E8, $7F, $E0, $7F, $E0, $66, $37, $E8, $0F, $38, $E8, $1B, $39, $E8,
    $0C, $00, $E8, $3A, $37, $E8, $1C, $39, $E8, $1C, $00, $E8, $3A, $3A, $E8, $09, $3B, $C3, $38,
    $E8, $0C, $37, $E8, $1C, $00, $E8, $7F, $E0, $6E]
}

; 70 by 116 tiles
dataStruct MapPiece0016Potos, {
  width_and_flags = $8A,
  height_and_flags = $E6,
  compressed_tiles = [$BB, $E8, $15, $0E, $01, $94, $94, $01, $0E, $E8, $0B, $5A, $AD, $59, $DD,
    $0D, $A0, $0D, $DF, $E8, $08, $E0, $30, $3C, $0D, $B9, $E0, $42, $E0, $81, $E0, $3A, $3C, $E3,
    $3B, $E4, $A0, $0D, $EB, $84, $E0, $BE, $E1, $E0, $B8, $E0, $08, $3C, $0D, $B9, $E0, $42, $E0,
    $81, $E0, $3A, $4E, $E3, $3B, $E4, $A0, $0D, $EB, $84, $E0, $BE, $E1, $E0, $90, $E8, $17, $E0,
    $18, $3C, $0D, $B9, $E0, $42, $E0, $81, $E0, $3A, $3C, $E3, $3B, $E4, $A0, $0D, $EB, $84, $E0,
    $BE, $E1, $E0, $AC, $3B, $E0, $13, $3C, $0D, $B9, $E0, $2D, $E0, $96, $E0, $12, $3C, $E8, $16,
    $E0, $8F, $3C, $E3, $3B, $E4, $A0, $0D, $EB, $84, $E0, $BE, $E1, $E0, $90, $E0, $1B, $E0, $8B,
    $E0, $08, $3C, $0D, $B9, $E0, $2D, $E0, $94, $01, $E1, $01, $E0, $10, $3C, $C6, $94, $C7, $00,
    $C2, $94, $94, $08, $E0, $0F, $3C, $E3, $3B, $E4, $A0, $01, $EB, $83, $E0, $9D, $94, $E2, $C1,
    $E0, $10, $E0, $9D, $E0, $11, $C2, $E3, $B2, $B2, $01, $3B, $E0, $13, $3C, $2F, $E0, $81, $E0,
    $10, $3C, $E8, $0F, $E0, $81, $94, $00, $00, $94, $18, $01, $1F, $B9, $E0, $96, $B2, $B2, $E0,
    $A1, $00, $94, $16, $17, $16, $17, $18, $14, $01, $0D, $E0, $0D, $3C, $E3, $3B, $E3, $B9, $B9,
    $01, $EB, $83, $E0, $0C, $3B, $C7, $3C, $E8, $85, $94, $18, $12, $13, $12, $13, $14, $24, $0D,
    $2F, $B9, $0D, $E0, $95, $1F, $A0, $E0, $91, $17, $C6, $04, $04, $16, $17, $04, $17, $16, $04,
    $18, $14, $22, $23, $22, $23, $24, $1A, $AE, $B9, $C1, $3B, $E6, $3B, $3C, $3B, $3C, $5D, $5E,
    $E6, $3C, $AE, $E0, $12, $12, $C6, $13, $13, $12, $13, $E8, $83, $14, $24, $32, $33, $32, $33,
    $1A, $AE, $0D, $E1, $1E, $1D, $E0, $88, $2F, $5D, $63, $64, $E6, $1D, $0D, $B9, $A0, $E0, $10,
    $22, $C6, $23, $23, $22, $23, $E8, $83, $24, $1A, $01, $0D, $0D, $AE, $40, $44, $42, $E1, $0D,
    $6C, $E5, $3B, $3C, $2F, $5D, $63, $64, $AD, $E2, $3B, $CA, $6D, $AE, $E1, $3B, $3C, $E0, $0E,
    $32, $C6, $33, $33, $32, $33, $E8, $83, $1A, $0D, $AE, $9E, $AE, $40, $44, $C1, $E1, $AE, $0E,
    $C6, $2F, $5D, $63, $64, $AD, $AD, $A2, $E0, $85, $0E, $0D, $A0, $1E, $0F, $E0, $8F, $E8, $0D,
    $01, $AE, $01, $9E, $0F, $C1, $46, $E2, $42, $B9, $2E, $3B, $3C, $E3, $3B, $3C, $5D, $63, $64,
    $AD, $A2, $E0, $83, $EE, $84, $2F, $B9, $2E, $01, $3B, $E0, $1C, $0E, $01, $AE, $0F, $C3, $46,
    $E1, $48, $B9, $B9, $0F, $E0, $84, $94, $2F, $63, $64, $A2, $AD, $C2, $E0, $85, $1D, $B9, $A0,
    $B9, $0E, $01, $E0, $18, $3B, $3C, $E8, $83, $0D, $C1, $E2, $C2, $B9, $B9, $00, $2E, $3B, $3C,
    $E8, $83, $63, $64, $AD, $C4, $E1, $3B, $3C, $D1, $6D, $98, $F1, $B1, $01, $3B, $3C, $E8, $8C,
    $E0, $8B, $AE, $01, $01, $0F, $E7, $2F, $E1, $B9, $00, $2E, $0F, $01, $01, $5D, $63, $64, $AD,
    $55, $52, $C1, $53, $E0, $86, $0E, $A8, $93, $AA, $B0, $BC, $C4, $B2, $2E, $1D, $1D, $A0, $A0,
    $D3, $3C, $3B, $E8, $8A, $B1, $01, $1D, $BA, $BA, $0F, $C2, $00, $5D, $62, $C1, $04, $62, $04,
    $04, $62, $62, $F1, $AD, $55, $56, $94, $0E, $94, $5A, $E5, $3B, $3C, $E2, $A0, $1E, $0D, $AE,
    $6C, $6D, $6C, $EF, $83, $C5, $01, $E8, $0B, $B0, $E0, $81, $C3, $0D, $B9, $5D, $63, $66, $C7,
    $67, $AD, $55, $56, $94, $0E, $E0, $08, $0E, $1D, $9B, $F1, $1E, $0D, $9E, $01, $01, $EE, $84,
    $C6, $94, $C5, $B6, $CA, $B9, $B9, $D1, $E4, $2F, $5D, $63, $64, $AD, $A2, $A2, $D2, $E9, $83,
    $55, $56, $1E, $0E, $E6, $3B, $3C, $D1, $6D, $B9, $A0, $1E, $0D, $9E, $AE, $6C, $0E, $0E, $E0,
    $0A, $E0, $8A, $98, $F1, $94, $0D, $9E, $C9, $2F, $5D, $63, $64, $AD, $55, $52, $C7, $56, $1E,
    $0E, $E7, $C4, $E1, $0D, $AE, $C9, $ED, $85, $E8, $0E, $01, $9E, $94, $B9, $A8, $93, $A6, $9A,
    $2E, $0D, $0D, $2F, $5D, $63, $64, $A2, $55, $56, $00, $C4, $0E, $C6, $3C, $08, $E6, $3B, $3C,
    $E1, $2E, $6C, $6D, $6C, $E0, $14, $0E, $01, $E3, $93, $AA, $B9, $C1, $5D, $63, $64, $AD, $55,
    $56, $94, $94, $1E, $0E, $E8, $0B, $E7, $0E, $1D, $1F, $B9, $B9, $EC, $04, $E0, $14, $01, $94,
    $E1, $96, $9D, $B9, $00, $5D, $63, $64, $AD, $55, $56, $94, $0E, $E8, $0E, $E2, $5B, $0E, $3B,
    $3C, $3B, $0E, $6D, $0D, $B9, $1E, $3B, $0E, $E8, $17, $01, $1F, $9B, $F1, $00, $B9, $5D, $63,
    $64, $AD, $55, $56, $00, $0E, $0E, $E0, $0F, $57, $58, $60, $61, $5D, $01, $EC, $82, $AE, $A0,
    $AE, $1D, $E0, $19, $9E, $B9, $B9, $00, $B9, $5D, $63, $64, $AD, $55, $56, $00, $EF, $82, $E0,
    $0D, $3C, $08, $1F, $57, $58, $60, $61, $5D, $01, $3B, $3C, $2F, $A0, $0F, $6C, $E0, $18, $0E,
    $0D, $E2, $5D, $63, $64, $AD, $55, $56, $94, $0E, $0E, $94, $05, $CF, $C5, $0D, $08, $0E, $1F,
    $57, $58, $60, $61, $01, $0F, $2F, $A0, $B9, $0F, $0E, $E0, $17, $3B, $3C, $2F, $E1, $5D, $63,
    $64, $A2, $55, $56, $00, $EF, $83, $3C, $3B, $E8, $8C, $2F, $18, $0E, $0E, $1F, $57, $58, $60,
    $61, $5C, $B9, $E1, $AE, $3B, $E0, $98, $1D, $B9, $B9, $5D, $63, $64, $AD, $55, $56, $1E, $EF,
    $04, $15, $2E, $0D, $C6, $2F, $18, $12, $13, $12, $13, $14, $E1, $0E, $1F, $57, $58, $60, $61,
    $5C, $B9, $B9, $2E, $0F, $E0, $18, $6D, $1F, $5D, $63, $64, $AD, $55, $56, $00, $EE, $03, $3B,
    $3C, $11, $15, $04, $17, $16, $17, $E9, $82, $04, $18, $14, $22, $23, $22, $23, $24, $E2, $0E,
    $1F, $57, $58, $60, $61, $5C, $B9, $B9, $2E, $3B, $3C, $E8, $8D, $E0, $08, $0E, $0D, $6C, $64,
    $AD, $55, $56, $94, $EE, $86, $21, $11, $F1, $E8, $85, $14, $24, $32, $33, $32, $33, $34, $E3,
    $0E, $1F, $57, $58, $60, $F1, $62, $00, $00, $04, $DB, $EA, $04, $C4, $3C, $E8, $08, $0D, $5A,
    $A2, $AD, $59, $01, $C7, $31, $21, $F1, $E8, $85, $24, $1A, $0E, $E8, $09, $1F, $57, $58, $65,
    $66, $66, $E1, $D7, $C6, $E0, $88, $1D, $E1, $AD, $A2, $59, $EF, $08, $0E, $31, $F1, $E8, $85,
    $1A, $0D, $E0, $0A, $0E, $1F, $57, $58, $9F, $AD, $E1, $D1, $A2, $A2, $D4, $9F, $9F, $AD, $C2,
    $E0, $08, $6D, $2F, $E1, $E0, $81, $0E, $3C, $C4, $3B, $E8, $82, $BA, $C1, $0D, $0E, $C2, $0D,
    $9E, $EE, $83, $E8, $82, $E4, $5C, $01, $57, $52, $52, $E1, $D7, $C6, $E0, $08, $0E, $B9, $E4,
    $EE, $07, $B9, $BA, $98, $99, $99, $9A, $3B, $3C, $3B, $3C, $0F, $C7, $E4, $01, $01, $94, $00,
    $00, $B9, $C1, $1E, $0D, $0D, $01, $01, $EF, $02, $CD, $3C, $E8, $08, $E1, $9F, $E1, $3B, $3C,
    $E8, $83, $0F, $0F, $98, $99, $99, $A7, $93, $93, $AA, $B9, $B9, $0F, $0F, $1D, $C6, $9E, $3B,
    $3C, $E8, $83, $40, $44, $44, $42, $E2, $9E, $0D, $01, $0E, $E8, $12, $1D, $B6, $E0, $81, $9F,
    $59, $01, $01, $BA, $E0, $81, $0F, $2F, $BC, $A8, $93, $C3, $A6, $99, $9A, $0D, $9E, $6C, $6D,
    $E8, $83, $0D, $2F, $B9, $0F, $E0, $83, $2F, $44, $C1, $48, $E1, $1E, $0D, $6C, $EE, $83, $E0,
    $10, $6D, $E0, $81, $AD, $E0, $81, $B1, $01, $01, $3B, $3C, $2F, $BC, $94, $93, $9C, $97, $D4,
    $AA, $2E, $0D, $0E, $C4, $BB, $94, $94, $2E, $3B, $3C, $3B, $3C, $B9, $E1, $45, $DA, $AE, $0D,
    $0E, $E8, $15, $E4, $B0, $01, $94, $0F, $0F, $98, $F1, $9C, $94, $9B, $9C, $E4, $B9, $0D, $3B,
    $3C, $E8, $83, $B1, $BB, $B7, $C1, $0F, $2F, $B9, $B9, $46, $F1, $DA, $0D, $6C, $E0, $0C, $3C,
    $E8, $08, $B9, $00, $C2, $94, $C1, $2E, $2F, $A8, $93, $AA, $94, $6C, $6D, $94, $E5, $9E, $1D,
    $E0, $83, $01, $B0, $01, $A8, $93, $AA, $BC, $C2, $B9, $C2, $1E, $9E, $0D, $0E, $E0, $95, $1D,
    $E4, $B9, $C3, $9B, $F1, $94, $2D, $2D, $94, $9C, $C2, $9D, $1E, $0D, $6C, $E3, $6D, $B9, $94,
    $9B, $F1, $6C, $6D, $6C, $6D, $1F, $BC, $1E, $1D, $0D, $0D, $6C, $E0, $0D, $01, $E8, $08, $1F,
    $7D, $7E, $7E, $8E, $1E, $0D, $0D, $9E, $0D, $94, $B9, $B9, $3D, $F1, $4F, $B9, $B9, $B9, $EF,
    $02, $0D, $0E, $C4, $B9, $B9, $94, $1E, $0D, $EC, $03, $0D, $0D, $AE, $CA, $EC, $83, $E8, $14,
    $0D, $5A, $AD, $AD, $59, $6C, $6D, $E8, $83, $1F, $B9, $49, $F2, $E1, $1E, $9E, $EE, $82, $3B,
    $3C, $E8, $83, $E1, $6C, $01, $6C, $E3, $6D, $6C, $E8, $83, $E0, $0E, $3C, $E8, $08, $01, $E1,
    $9F, $59, $0E, $C4, $9E, $1F, $BC, $C3, $1E, $0D, $0D, $EF, $85, $BA, $BA, $2F, $1E, $0D, $ED,
    $05, $E8, $20, $E3, $3B, $3C, $C3, $6D, $6C, $E8, $87, $3B, $C3, $3C, $B9, $B9, $94, $0D, $6C,
    $E0, $1B, $01, $E8, $09, $E1, $AD, $E0, $86, $E8, $0E, $2F, $B9, $1E, $6C, $6D, $EF, $8A, $E0,
    $9B, $0D, $E3, $3B, $E8, $12, $3C, $B9, $1E, $0D, $0E, $0E, $3B, $3C, $3B, $E0, $19, $3C, $E8,
    $08, $0E, $5A, $9F, $E0, $95, $2F, $B9, $0D, $6C, $EF, $8B, $C6, $05, $94, $E8, $09, $E0, $89,
    $E1, $AD, $9F, $E0, $81, $3C, $E8, $11, $B9, $1E, $0D, $0E, $C2, $05, $00, $94, $C4, $4D, $4E,
    $0D, $0D, $EA, $83, $E0, $18, $E0, $94, $0F, $B9, $9E, $6C, $E2, $3C, $E1, $C1, $E2, $9E, $0D,
    $C1, $94, $16, $17, $D1, $E0, $1B, $E0, $8F, $3B, $3C, $2F, $1E, $1D, $0E, $C3, $15, $16, $04,
    $E0, $82, $9E, $E2, $94, $18, $12, $13, $15, $94, $15, $16, $17, $E0, $A7, $0F, $C1, $B9, $1D,
    $6C, $E1, $3B, $3C, $0E, $11, $F1, $15, $3B, $3C, $3B, $3C, $0D, $01, $18, $14, $22, $23, $11,
    $05, $EF, $83, $E7, $3C, $E8, $19, $3B, $E8, $82, $09, $09, $0D, $1F, $1D, $0E, $C4, $21, $F1,
    $11, $15, $F1, $04, $17, $18, $14, $24, $32, $33, $21, $05, $EF, $84, $04, $17, $17, $E9, $02,
    $17, $E0, $8A, $E8, $0E, $1D, $0F, $C3, $09, $09, $1D, $9E, $3B, $3C, $E8, $83, $19, $32, $33,
    $21, $11, $F1, $13, $12, $14, $24, $1A, $06, $01, $19, $05, $31, $EF, $85, $E8, $84, $E0, $19,
    $6D, $AE, $0D, $0D, $09, $2E, $0D, $09, $AE, $0F, $C6, $AE, $0F, $19, $21, $F1, $23, $22, $24,
    $34, $0E, $3B, $3C, $01, $05, $4D, $4E, $94, $31, $EF, $82, $E8, $84, $E0, $19, $0E, $0D, $2F,
    $09, $B9, $B9, $2E, $D9, $1D, $1D, $AE, $1F, $BC, $BC, $1E, $1D, $1D, $1D, $0F, $19, $32, $33,
    $33, $32, $1A, $0E, $0E, $0F, $0F, $01, $15, $00, $00, $4D, $4E, $31, $F1, $E8, $84, $E0, $0F,
    $5A, $AD, $59, $DD, $3B, $3C, $2F, $B9, $C1, $09, $E9, $83, $6C, $6D, $E8, $85, $0D, $1F, $94,
    $94, $9E, $9E, $0D, $0D, $3B, $3C, $E1, $2F, $11, $15, $04, $17, $17, $D1, $E9, $82, $17, $04,
    $94, $E0, $18, $0E, $09, $62, $C1, $5C, $B9, $B9, $09, $0D, $0D, $EF, $85, $C1, $0D, $0D, $C4,
    $AE, $0F, $0F, $2F, $B9, $B9, $21, $11, $F1, $E8, $87, $E0, $18, $3B, $3C, $6C, $66, $C1, $6D,
    $B9, $1E, $0D, $AE, $6C, $E7, $6D, $6C, $E8, $84, $0D, $2F, $98, $99, $99, $9A, $31, $21, $F1,
    $E8, $86, $0E, $E8, $10, $E0, $88, $1D, $5A, $A2, $9F, $AD, $59, $B9, $0D, $C1, $EF, $85, $E8,
    $09, $0D, $B9, $A8, $93, $93, $AA, $1E, $19, $32, $33, $E8, $86, $E0, $14, $3B, $EC, $86, $9F,
    $AD, $55, $56, $1E, $6C, $6D, $6C, $E0, $08, $3C, $3B, $E8, $84, $2F, $B9, $9B, $9C, $9C, $9D,
    $2E, $0D, $0D, $01, $C1, $0E, $E8, $13, $3C, $E0, $89, $E3, $59, $B9, $0D, $EE, $06, $C4, $16,
    $04, $16, $17, $04, $17, $04, $04, $B0, $C3, $00, $2E, $0D, $0E, $01, $3B, $E0, $14, $E0, $84,
    $DD, $3C, $57, $52, $52, $56, $B9, $6C, $E0, $0B, $13, $12, $E8, $85, $15, $F1, $E1, $C1, $2E,
    $3B, $3C, $E0, $95, $0E, $01, $E0, $08, $1D, $1F, $B9, $C1, $1E, $ED, $85, $C6, $23, $22, $E8,
    $85, $11, $13, $12, $BD, $BD, $15, $F1, $16, $04, $16, $4D, $4E, $3B, $3C, $E8, $82, $E0, $0E,
    $94, $5A, $9F, $59, $3B, $3C, $E8, $83, $01, $1D, $1F, $B9, $1E, $1D, $ED, $85, $E6, $33, $32,
    $E8, $85, $21, $23, $22, $E1, $11, $F1, $E8, $89, $E0, $0D, $3C, $E0, $86, $17, $16, $17, $04,
    $04, $16, $04, $16, $17, $04, $E8, $82, $E0, $88, $C7, $31, $33, $32, $E1, $21, $F1, $E8, $89,
    $E0, $0D, $2F, $5D, $5E, $E4, $12, $13, $E8, $8B, $E0, $0F, $01, $01, $B9, $E1, $19, $32, $33,
    $E8, $89, $E0, $0C, $3C, $5D, $63, $64, $55, $56, $E2, $22, $23, $E8, $8B, $E0, $0F, $0E, $40,
    $44, $42, $0D, $1F, $00, $00, $01, $01, $EF, $86, $E8, $0D, $2F, $6C, $64, $55, $56, $1E, $E2,
    $32, $33, $E8, $8B, $E0, $0C, $3B, $3C, $3B, $3C, $44, $C2, $42, $0F, $0F, $00, $3B, $E0, $11,
    $3C, $3B, $3C, $01, $5A, $AD, $59, $01, $EF, $87, $0E, $01, $01, $0F, $ED, $88, $E0, $8A, $40,
    $44, $C5, $0F, $00, $0D, $E0, $92, $0F, $C1, $E0, $0B, $3C, $3B, $3C, $01, $AE, $3B, $3C, $E0,
    $0D, $3B, $3C, $3B, $3C, $44, $C5, $48, $E0, $82, $E0, $11, $3C, $0F, $2F, $B9, $B9, $E2, $BA,
    $01, $E0, $87, $C1, $0F, $0F, $E0, $8F, $0F, $0F, $40, $E2, $48, $0F, $0F, $C1, $2F, $2E, $0D,
    $0E, $0E, $E0, $0F, $1D, $1D, $98, $F1, $00, $C1, $B9, $2E, $3B, $3C, $E8, $83, $E1, $0F, $C1,
    $0D, $EB, $83, $E0, $09, $3B, $3C, $E1, $44, $C1, $48, $0F, $0F, $C1, $2F, $B9, $B9, $00, $3B,
    $E0, $10, $6D, $2F, $A8, $93, $AA, $E3, $B9, $2E, $0F, $C6, $2F, $2E, $0E, $E0, $8E, $0F, $0F,
    $40, $E2, $0F, $2F, $5D, $62, $C1, $5C, $E1, $1D, $E0, $10, $0E, $B9, $E2, $7D, $7E, $8E, $E1,
    $C3, $2E, $E2, $2F, $B9, $B9, $D9, $3B, $3C, $E8, $8B, $E1, $44, $C1, $48, $0F, $94, $6C, $66,
    $C1, $6D, $1E, $0D, $6C, $E0, $10, $3C, $B9, $9B, $F1, $5A, $AD, $59, $BA, $E4, $98, $99, $C1,
    $9A, $E3, $1D, $C3, $2F, $BC, $C4, $2E, $0F, $0F, $0F, $46, $F1, $D9, $94, $5E, $A2, $9F, $AD,
    $59, $0D, $0D, $0E, $E0, $10, $1D, $1F, $B9, $C1, $5A, $9F, $59, $0D, $BA, $EC, $03, $A8, $93,
    $C1, $AA, $E1, $AE, $0D, $6C, $6D, $E8, $87, $0D, $AE, $AE, $0D, $0D, $AE, $0F, $C2, $2F, $6C,
    $64, $9F, $AD, $E2, $6C, $E0, $11, $6D, $AE, $1F, $E2, $A2, $E1, $C2, $1F, $B9, $9B, $9C, $C1,
    $9D, $B9, $1E, $0D, $9E, $0E, $E8, $08, $01, $1D, $C7, $1F, $5A, $9F, $E3, $2E, $0E, $E8, $12,
    $09, $AE, $E2, $AD, $59, $6C, $6D, $6C, $6D, $0D, $AE, $1F, $B9, $B9, $BA, $BA, $1E, $AE, $0D,
    $6C, $E0, $09, $0E, $6C, $6D, $E8, $87, $57, $52, $C2, $56, $6C, $E0, $13, $6D, $0D, $09, $E3,
    $ED, $03, $0D, $E8, $08, $EE, $83, $E8, $11, $1F, $94, $C1, $1E, $0D, $EF, $89, $E8, $0B, $09,
    $E0, $84, $3B, $E2, $6D, $6C, $E8, $87, $E6, $3C, $3B, $E8, $84, $C7, $6D, $6C, $E8, $83, $E0,
    $15, $6D, $E0, $82, $A2, $E0, $84, $E8, $10, $0F, $C4, $EF, $89, $E8, $1B, $E0, $84, $BA, $3B,
    $3C, $E8, $91, $0F, $40, $44, $44, $42, $0F, $EC, $82, $E8, $0A, $E0, $14, $3C, $3B, $3C, $E5,
    $BA, $B9, $B9, $2E, $0F, $E8, $0F, $46, $E1, $44, $42, $1D, $C1, $E0, $9F, $1D, $0F, $2F, $E1,
    $00, $C1, $BC, $C7, $2E, $0D, $C3, $AE, $0D, $AE, $1F, $94, $94, $B9, $C1, $46, $44, $48, $E1,
    $6C, $E0, $1F, $6D, $AE, $BC, $C1, $E3, $1E, $6C, $6D, $E8, $83, $1F, $EF, $02, $1E, $9E, $ED,
    $85, $B9, $C5, $B1, $01, $0E, $E8, $20, $0D, $0D, $1F, $01, $7D, $7E, $8E, $BA, $BA, $EF, $06,
    $9E, $C9, $AE, $0D, $ED, $86, $1F, $94, $94, $E1, $B0, $B0, $01, $3B, $E8, $0A, $E0, $15, $6D,
    $6C, $0E, $0D, $5A, $AD, $5B, $5C, $BA, $3B, $EF, $06, $E8, $83, $E5, $EC, $82, $1F, $E0, $82,
    $B9, $01, $9E, $E0, $A0, $C3, $57, $58, $60, $61, $5C, $2E, $EF, $89, $E8, $09, $9E, $01, $E1,
    $D1, $6C, $E0, $24, $1F, $57, $58, $60, $61, $5C, $3B, $3C, $3B, $3C, $E0, $0F, $6D, $01, $1F,
    $E2, $EF, $89, $E8, $1C, $1F, $57, $58, $60, $61, $5C, $2E, $0D, $E0, $90, $0E, $01, $2F, $E1,
    $B9, $3B, $E0, $25, $0E, $1F, $57, $58, $60, $61, $5C, $2E, $3B, $3C, $E0, $0D, $3B, $3C, $01,
    $B2, $B2, $01, $1E, $0D, $E0, $26, $0E, $1F, $57, $58, $60, $61, $5C, $2E, $E0, $8F, $0D, $01,
    $B9, $E0, $81, $9E, $6C, $E0, $27, $0E, $1F, $57, $58, $60, $61, $5C, $3B, $3C, $3B, $3C, $E0,
    $0B, $0E, $E3, $0D, $EF, $8A, $E8, $1F, $1F, $57, $58, $60, $61, $5C, $2E, $0D, $E0, $8C, $E4,
    $6C, $E0, $2A, $0E, $1F, $57, $58, $60, $61, $5C, $2E, $3B, $3C, $E0, $09, $3B, $3C, $E3, $EF,
    $89, $E8, $23, $1F, $57, $58, $60, $61, $5C, $2E, $E0, $90, $3B, $E0, $2C, $0E, $1F, $57, $58,
    $60, $61, $5C, $3B, $3C, $3B, $3C, $E0, $0C, $E0, $AD, $C1, $1F, $57, $58, $60, $61, $5C, $2E,
    $0D, $E0, $8D, $E0, $2F, $0E, $1F, $57, $58, $60, $61, $5C, $2E, $3B, $E7, $3C, $E0, $1C]
}

; 70 by 116 tiles
dataStruct MapPiece0017Potos, {
  width_and_flags = $8A,
  height_and_flags = $E6,
  compressed_tiles = [$5B, $E8, $16, $00, $C2, $5C, $5B, $E8, $89, $5A, $A0, $9F, $A1, $00, $59,
    $EC, $82, $68, $00, $C1, $EB, $83, $E8, $8C, $E0, $1B, $6C, $6B, $E8, $89, $6A, $E3, $69, $EC,
    $82, $00, $C2, $EB, $83, $E8, $8C, $E0, $1B, $5B, $5C, $E8, $89, $68, $E3, $67, $EC, $82, $5A,
    $E2, $EB, $83, $E8, $8D, $E0, $1A, $6B, $6C, $E8, $89, $00, $E3, $00, $EC, $82, $6A, $E2, $EB,
    $83, $E8, $8C, $E0, $1B, $5C, $5B, $E8, $89, $5A, $E3, $59, $EC, $82, $68, $E2, $59, $67, $5B,
    $5C, $E8, $8C, $E0, $1B, $6C, $6B, $E8, $89, $6A, $E3, $69, $EC, $82, $00, $C2, $EB, $83, $E8,
    $8C, $E0, $1B, $5B, $5C, $E8, $89, $68, $E3, $67, $EC, $82, $5A, $E2, $67, $5B, $E8, $83, $5C,
    $5B, $E8, $83, $EB, $85, $E0, $1A, $6B, $6C, $E8, $89, $00, $E3, $00, $EC, $82, $6A, $E2, $EB,
    $83, $E8, $8C, $E0, $1B, $5C, $5B, $E8, $89, $5A, $E3, $59, $EC, $82, $68, $E2, $59, $67, $5B,
    $5C, $E8, $8C, $E0, $1B, $6C, $6B, $E8, $89, $6A, $E3, $69, $EC, $82, $00, $C2, $EB, $83, $E8,
    $8C, $E0, $1B, $59, $5C, $5B, $E8, $88, $68, $E3, $67, $EC, $82, $5A, $E2, $67, $5B, $E8, $83,
    $5C, $5B, $E8, $83, $EB, $85, $E0, $1A, $69, $6C, $6B, $E8, $88, $00, $E3, $00, $EC, $82, $6A,
    $E2, $EB, $83, $E8, $8C, $E0, $08, $5C, $E8, $8C, $5A, $E3, $67, $EF, $08, $5C, $5B, $5A, $E3,
    $59, $EC, $82, $68, $E2, $59, $67, $5B, $5C, $E8, $8C, $C7, $6B, $6C, $E8, $8C, $6A, $E3, $00,
    $EF, $08, $6C, $6B, $6A, $E3, $69, $EC, $82, $00, $C2, $EB, $83, $E8, $8C, $E7, $5C, $E8, $8C,
    $67, $68, $E3, $59, $EF, $07, $E8, $82, $68, $E3, $67, $EC, $82, $5A, $E2, $67, $5B, $E8, $83,
    $5C, $5B, $E8, $83, $EB, $85, $C6, $6C, $6B, $E8, $8C, $00, $C3, $69, $EF, $08, $6B, $6C, $00,
    $E3, $00, $EC, $82, $6A, $E2, $EB, $83, $E8, $8C, $E7, $5B, $5C, $E8, $8C, $5A, $E3, $67, $EF,
    $08, $5C, $5B, $5A, $E3, $59, $EC, $82, $68, $E2, $EB, $83, $E8, $8C, $C7, $6B, $6C, $E8, $8C,
    $6A, $E3, $00, $EF, $08, $6C, $6B, $6A, $E3, $69, $EC, $82, $00, $C2, $EB, $83, $E8, $8C, $E7,
    $14, $E8, $0D, $16, $E3, $59, $5C, $5B, $E8, $88, $68, $E3, $67, $EC, $82, $5A, $E2, $EB, $83,
    $E8, $8D, $C6, $5A, $59, $E8, $86, $07, $C2, $00, $C5, $69, $6C, $6B, $E8, $88, $00, $E3, $00,
    $EC, $82, $6A, $E2, $EB, $83, $E8, $8C, $E7, $6A, $69, $E8, $86, $00, $08, $07, $E8, $82, $E4,
    $67, $5B, $5C, $E8, $88, $5A, $E3, $59, $EC, $82, $68, $E2, $EB, $83, $E8, $8C, $E8, $08, $EF,
    $05, $5C, $68, $00, $C2, $08, $07, $D5, $6B, $6C, $E8, $88, $6A, $E3, $69, $EC, $82, $00, $C2,
    $EB, $83, $E8, $8C, $E7, $EF, $06, $6C, $00, $E0, $81, $00, $07, $08, $00, $C4, $59, $5C, $5B,
    $E8, $88, $68, $E3, $67, $EC, $82, $5A, $E2, $EB, $83, $E8, $8D, $C6, $67, $68, $E8, $85, $07,
    $E0, $83, $C6, $69, $6C, $6B, $E8, $88, $00, $E3, $00, $EC, $82, $6A, $E2, $EB, $83, $E8, $8C,
    $E7, $00, $E8, $12, $67, $5B, $5C, $E8, $85, $68, $5C, $68, $E4, $59, $ED, $83, $E2, $EB, $83,
    $E8, $8C, $6B, $6C, $E8, $85, $E0, $13, $00, $6B, $6C, $E8, $85, $ED, $83, $AD, $E2, $69, $ED,
    $86, $EB, $83, $E8, $8C, $5C, $5B, $E8, $85, $5A, $E0, $12, $59, $5C, $5B, $E8, $84, $68, $E2,
    $92, $93, $E2, $67, $EE, $82, $5A, $E2, $EB, $83, $E8, $8C, $6C, $6B, $E8, $85, $6A, $E0, $0C,
    $54, $B1, $55, $DA, $69, $6C, $6B, $E8, $84, $ED, $02, $92, $93, $9F, $E2, $00, $EE, $82, $6A,
    $E2, $EB, $83, $E8, $8C, $5B, $5C, $E8, $86, $5A, $59, $E8, $84, $E4, $54, $B4, $B4, $B5, $E2,
    $67, $5B, $5C, $E8, $83, $68, $E1, $92, $93, $9F, $9F, $BF, $E1, $59, $EE, $85, $C1, $67, $5B,
    $5C, $E8, $8C, $6B, $6C, $E8, $86, $6A, $69, $E8, $84, $E4, $57, $E1, $B4, $B2, $EB, $82, $6B,
    $6C, $E8, $83, $00, $00, $92, $93, $9F, $BF, $E0, $83, $69, $EE, $84, $C3, $6B, $6C, $E8, $8C,
    $5C, $5B, $E8, $8A, $68, $67, $68, $E4, $00, $57, $B7, $B7, $B8, $E2, $67, $68, $E8, $83, $00,
    $92, $93, $BF, $9F, $C2, $E1, $67, $5B, $5C, $5B, $5A, $E2, $5D, $5E, $67, $68, $E8, $8C, $6C,
    $6B, $E8, $8A, $00, $E8, $0C, $65, $CE, $92, $93, $9F, $C4, $E1, $00, $6B, $6C, $6B, $6A, $E2,
    $6D, $6E, $D7, $C6, $68, $67, $E8, $8A, $5D, $5E, $00, $03, $04, $E0, $08, $00, $64, $CC, $92,
    $93, $9F, $9A, $A3, $C1, $99, $E2, $59, $5C, $5B, $5C, $68, $E2, $C3, $59, $5A, $E8, $8A, $EF,
    $82, $E8, $09, $6D, $6E, $00, $05, $06, $D3, $64, $CF, $C1, $92, $93, $9F, $9A, $9B, $EB, $82,
    $A0, $E2, $69, $6C, $6B, $6C, $ED, $02, $C4, $69, $6A, $E8, $8A, $E0, $0C, $E8, $09, $92, $A2,
    $C7, $93, $9F, $9A, $9B, $00, $59, $5A, $E4, $67, $5B, $5C, $5B, $5A, $E5, $59, $5C, $5B, $E8,
    $8A, $E0, $15, $92, $93, $9F, $BF, $BF, $D2, $E9, $83, $9A, $9B, $00, $00, $69, $6A, $E4, $00,
    $6B, $6C, $6B, $6A, $E5, $69, $6C, $6B, $E8, $8A, $59, $5A, $E8, $85, $E0, $0C, $92, $93, $90,
    $9A, $A3, $C7, $9B, $59, $5A, $59, $5C, $68, $16, $E3, $59, $5C, $5B, $5C, $68, $E2, $59, $5A,
    $EC, $83, $E8, $88, $67, $5B, $69, $6A, $E8, $85, $E0, $0B, $92, $93, $BF, $9A, $9B, $07, $08,
    $E8, $83, $EF, $03, $69, $6A, $69, $6C, $00, $00, $E3, $69, $6C, $6B, $EC, $82, $C1, $69, $6A,
    $EC, $83, $E8, $8A, $5C, $5B, $E8, $85, $5A, $E0, $09, $92, $93, $90, $9A, $9B, $59, $5A, $E8,
    $88, $5C, $5B, $5C, $5B, $5A, $E4, $67, $68, $67, $EC, $82, $C1, $67, $5B, $E8, $83, $5C, $E8,
    $86, $EC, $82, $6C, $6B, $E8, $85, $6A, $E6, $64, $00, $92, $93, $90, $9A, $9B, $00, $69, $6A,
    $E8, $88, $6C, $6B, $6C, $6B, $6A, $E2, $AC, $DB, $EC, $82, $EA, $83, $6C, $E8, $8D, $5B, $5C,
    $E8, $86, $5A, $E3, $65, $C9, $92, $93, $90, $9A, $9B, $08, $59, $5C, $5B, $E8, $8C, $68, $00,
    $98, $99, $94, $95, $E2, $67, $68, $00, $C1, $59, $5C, $5B, $E8, $85, $67, $E8, $82, $EB, $83,
    $6B, $6C, $E8, $86, $6A, $E2, $65, $C9, $92, $93, $90, $9A, $9B, $08, $00, $69, $6C, $6B, $E8,
    $8C, $00, $C1, $98, $99, $94, $95, $EB, $02, $C3, $69, $6C, $6B, $E8, $8D, $5C, $5B, $E8, $86,
    $68, $E2, $64, $00, $92, $93, $9F, $9A, $9B, $59, $5A, $59, $5C, $68, $67, $E8, $8C, $E2, $00,
    $98, $99, $94, $95, $E5, $67, $5B, $5C, $5B, $E9, $83, $E8, $85, $EC, $82, $6C, $6B, $E8, $86,
    $00, $C3, $92, $93, $BF, $9A, $9B, $08, $69, $6A, $69, $EF, $05, $E8, $0E, $98, $99, $94, $95,
    $EC, $85, $6B, $6C, $E8, $8D, $5B, $5C, $E8, $86, $5A, $E2, $92, $93, $9F, $9A, $9B, $00, $59,
    $EF, $02, $68, $E0, $0C, $59, $5A, $E8, $85, $98, $99, $94, $95, $E4, $67, $68, $E8, $8D, $6B,
    $6C, $E8, $86, $6A, $E1, $92, $93, $9F, $9A, $9B, $08, $00, $69, $EF, $02, $00, $00, $E0, $0B,
    $69, $6A, $E8, $85, $00, $98, $99, $94, $95, $E3, $E8, $0F, $5C, $5B, $E8, $86, $68, $00, $AE,
    $93, $9F, $9A, $9B, $59, $5A, $59, $EF, $03, $5A, $59, $5A, $E0, $09, $59, $5C, $5B, $E8, $85,
    $5A, $00, $98, $99, $94, $95, $E1, $70, $71, $E0, $0E, $6C, $6B, $E8, $86, $00, $00, $A0, $BF,
    $9F, $A1, $00, $69, $6A, $69, $EF, $03, $6A, $69, $6A, $E3, $59, $5A, $59, $5A, $E1, $69, $6C,
    $6B, $E8, $85, $6A, $00, $00, $98, $99, $9F, $A2, $A2, $80, $81, $D7, $C6, $5B, $5C, $E8, $86,
    $5A, $E1, $9F, $BF, $A1, $59, $EE, $04, $68, $67, $E8, $82, $E3, $69, $6A, $69, $6A, $E1, $EE,
    $83, $E8, $82, $5B, $5C, $F0, $82, $5A, $98, $99, $AF, $9F, $E1, $D1, $BF, $BF, $D4, $AF, $AF,
    $9F, $C2, $6B, $6C, $E8, $86, $6A, $E2, $E0, $81, $69, $EE, $04, $52, $53, $00, $C1, $07, $08,
    $07, $00, $67, $68, $67, $68, $ED, $02, $C5, $6B, $6C, $F0, $82, $6A, $00, $98, $A3, $A3, $82,
    $83, $D7, $C6, $5C, $5B, $E8, $86, $68, $E4, $67, $68, $67, $ED, $02, $62, $63, $E1, $08, $CF,
    $E0, $08, $67, $5B, $5C, $5B, $5C, $68, $00, $00, $64, $65, $D7, $E8, $08, $6C, $6B, $E8, $86,
    $00, $00, $A0, $AF, $E1, $00, $00, $00, $6B, $6A, $D1, $30, $F1, $32, $33, $E6, $59, $5A, $E8,
    $83, $EC, $83, $6B, $6C, $6B, $6C, $00, $54, $B1, $B1, $B2, $E3, $59, $5A, $E8, $8A, $5B, $5C,
    $E8, $86, $5A, $E0, $82, $AF, $A1, $5D, $5E, $65, $67, $68, $E1, $40, $F1, $3E, $43, $44, $E5,
    $69, $6A, $E8, $83, $E3, $67, $68, $67, $68, $00, $B3, $B4, $B4, $B8, $E3, $69, $6A, $E8, $8A,
    $6B, $6C, $E8, $86, $6A, $E2, $E0, $81, $6D, $6E, $00, $C3, $3A, $3D, $42, $37, $4C, $3B, $E5,
    $67, $5B, $5C, $5B, $5C, $68, $5D, $5E, $EE, $85, $E2, $B5, $DB, $59, $5C, $5B, $E8, $8A, $EC,
    $08, $68, $E4, $00, $C4, $40, $3C, $41, $4E, $42, $41, $42, $44, $EE, $85, $6B, $6C, $6B, $6C,
    $00, $6D, $6E, $0B, $F1, $E3, $B6, $F1, $DB, $69, $6C, $6B, $E8, $8A, $EC, $08, $00, $00, $74,
    $75, $75, $76, $E5, $35, $4C, $42, $41, $42, $4C, $4E, $39, $E4, $59, $5C, $5B, $5C, $5B, $5A,
    $ED, $05, $5A, $59, $5A, $EC, $04, $00, $59, $5C, $5B, $E8, $8B, $EC, $08, $5A, $00, $84, $85,
    $85, $86, $E5, $4A, $46, $F1, $48, $47, $48, $4B, $E4, $69, $6C, $6B, $6C, $6B, $6A, $ED, $05,
    $6A, $69, $6A, $E5, $69, $6C, $6B, $E8, $8B, $EC, $08, $6A, $00, $AB, $9C, $9C, $AA, $59, $5A,
    $E8, $83, $00, $E8, $08, $EE, $82, $5C, $5B, $5C, $68, $67, $68, $ED, $07, $F0, $82, $E8, $83,
    $EC, $83, $E8, $8A, $EC, $08, $68, $00, $A0, $9F, $9F, $A1, $69, $6A, $E8, $83, $E0, $09, $EE,
    $82, $6C, $6B, $6C, $ED, $0A, $F0, $82, $E8, $83, $EC, $83, $E8, $8A, $EC, $08, $00, $E2, $AF,
    $A1, $67, $5B, $5C, $E8, $82, $5A, $59, $E8, $87, $EE, $83, $5C, $68, $07, $08, $E1, $ED, $05,
    $E8, $96, $EC, $08, $5A, $E4, $00, $6B, $6C, $E8, $82, $6A, $69, $E8, $87, $EE, $83, $6C, $00,
    $C1, $59, $5A, $ED, $05, $E8, $96, $EC, $08, $6A, $E2, $9F, $A1, $59, $5C, $68, $67, $68, $67,
    $5B, $5C, $E8, $8B, $68, $E2, $69, $6A, $67, $68, $67, $EF, $05, $E8, $93, $EC, $08, $68, $E4,
    $69, $6C, $6B, $E8, $90, $00, $C1, $59, $5C, $5B, $5A, $00, $00, $EF, $05, $E8, $93, $EC, $08,
    $00, $E4, $67, $5B, $5C, $E8, $8F, $68, $E2, $69, $6C, $6B, $6A, $13, $F1, $E8, $84, $67, $68,
    $EA, $89, $C9, $EA, $03, $14, $15, $5B, $5C, $E8, $86, $5A, $E2, $AF, $A1, $00, $6B, $6C, $E8,
    $8F, $00, $C1, $59, $5C, $5B, $5C, $68, $00, $64, $EC, $02, $5A, $59, $5A, $EF, $82, $E8, $10,
    $6B, $6C, $E8, $86, $6A, $E0, $84, $59, $5C, $5B, $E8, $8C, $68, $67, $68, $E2, $69, $6C, $6B,
    $6C, $00, $00, $64, $65, $65, $69, $6A, $69, $6A, $E0, $13, $5C, $5B, $E8, $87, $5A, $E3, $69,
    $6C, $6B, $E8, $8C, $00, $C3, $59, $5C, $5B, $5C, $5B, $5A, $EC, $83, $67, $68, $67, $68, $E0,
    $13, $6C, $6B, $E8, $91, $5B, $5C, $E8, $83, $68, $67, $E8, $82, $E4, $69, $6C, $6B, $6C, $6B,
    $6A, $ED, $04, $C6, $59, $5A, $E9, $85, $C7, $5B, $5C, $E8, $91, $6B, $6C, $E8, $83, $00, $E8,
    $08, $67, $68, $E8, $83, $E0, $0B, $69, $6A, $E9, $83, $59, $5A, $E7, $6B, $6C, $E8, $91, $5C,
    $5B, $E8, $83, $5A, $E0, $08, $E8, $0F, $59, $5A, $67, $68, $E1, $67, $68, $F1, $E7, $5C, $5B,
    $E8, $91, $6C, $6B, $E8, $83, $6A, $E0, $18, $69, $6A, $D5, $67, $68, $D1, $59, $5A, $E8, $83,
    $6C, $6B, $E8, $92, $5C, $5B, $E8, $82, $68, $E0, $08, $59, $5A, $E8, $85, $E7, $67, $68, $D3,
    $64, $64, $D3, $69, $6A, $E8, $83, $5B, $5C, $E8, $92, $6C, $6B, $E8, $82, $00, $E0, $08, $69,
    $6A, $E8, $85, $E7, $E8, $0A, $59, $5C, $5B, $E8, $83, $6B, $6C, $E8, $88, $6A, $69, $6A, $00,
    $00, $A0, $9F, $A1, $59, $5C, $5B, $E8, $82, $68, $E0, $08, $EF, $85, $E8, $82, $5A, $59, $E8,
    $84, $E0, $0B, $69, $6C, $6B, $E8, $83, $5C, $5B, $E8, $8B, $5A, $E3, $69, $6C, $6B, $E8, $82,
    $00, $AE, $A2, $C1, $9E, $E3, $EF, $85, $E8, $82, $6A, $69, $E8, $84, $E0, $0A, $59, $5C, $5B,
    $E8, $84, $6C, $6B, $E8, $8B, $6A, $E3, $67, $5B, $5C, $E8, $82, $5A, $A0, $BF, $AF, $9F, $A1,
    $00, $59, $5A, $59, $EE, $83, $E8, $84, $68, $67, $E8, $84, $E0, $08, $59, $5A, $69, $6C, $6B,
    $E8, $84, $5B, $5C, $E8, $8B, $68, $E3, $00, $6B, $6C, $E8, $82, $6A, $A0, $AF, $9F, $9A, $9B,
    $00, $69, $6A, $69, $EE, $83, $E8, $84, $00, $E8, $0E, $69, $6A, $67, $5B, $5C, $E8, $84, $6B,
    $6C, $E8, $8B, $00, $E3, $59, $5C, $5B, $E8, $82, $68, $E2, $A1, $00, $ED, $85, $E8, $86, $5A,
    $E0, $0B, $65, $C9, $67, $68, $00, $6B, $6C, $E8, $84, $5C, $5B, $E8, $8B, $5A, $E3, $69, $6C,
    $6B, $E8, $82, $00, $98, $A3, $A3, $9B, $00, $ED, $85, $E8, $86, $6A, $E0, $8E, $C2, $67, $68,
    $E8, $84, $6C, $6B, $E8, $8B, $6A, $E3, $67, $5B, $5C, $68, $67, $68, $00, $C4, $67, $68, $E8,
    $82, $5B, $5C, $E8, $86, $5A, $59, $E8, $84, $E2, $77, $78, $D7, $C4, $5B, $5C, $E8, $8B, $68,
    $E1, $AF, $A1, $00, $6B, $6C, $D7, $C5, $6B, $6C, $E8, $86, $6A, $69, $E8, $84, $E2, $79, $7A,
    $E0, $0C, $6B, $6C, $E8, $8B, $00, $00, $E0, $82, $59, $5C, $5B, $5A, $E0, $0B, $EF, $82, $E8,
    $8D, $5A, $E7, $59, $5A, $E8, $86, $5C, $5B, $E8, $8A, $68, $E1, $AD, $E1, $69, $6C, $6B, $6C,
    $E0, $0B, $EF, $83, $E8, $8C, $6A, $E1, $89, $8A, $D3, $69, $6A, $E8, $86, $6C, $6B, $E8, $8A,
    $00, $00, $92, $93, $9A, $9B, $67, $5B, $5C, $F0, $82, $E8, $82, $E1, $EA, $83, $59, $5C, $5B,
    $E8, $8C, $68, $67, $68, $54, $B1, $55, $00, $00, $65, $65, $00, $67, $EF, $83, $E8, $8D, $68,
    $67, $68, $00, $AE, $93, $9A, $9B, $00, $00, $6B, $6C, $F0, $82, $E8, $82, $E1, $EA, $83, $69,
    $6C, $6B, $E8, $8C, $00, $C1, $B3, $B4, $B4, $B1, $55, $E0, $81, $65, $00, $EF, $83, $E8, $8D,
    $00, $C2, $A0, $9F, $A1, $D9, $59, $5C, $5B, $E8, $82, $68, $67, $68, $E1, $67, $EC, $83, $E8,
    $8B, $68, $67, $68, $54, $B1, $B1, $B9, $E1, $B9, $B5, $00, $64, $00, $59, $5C, $5B, $E8, $8E,
    $68, $E0, $08, $69, $6C, $6B, $E8, $82, $00, $00, $52, $53, $D1, $EC, $83, $E8, $8B, $00, $C1,
    $B3, $B4, $C2, $B7, $B7, $58, $E0, $81, $64, $69, $6C, $6B, $E8, $8E, $00, $E6, $08, $00, $67,
    $68, $E8, $83, $52, $53, $62, $63, $E1, $67, $5B, $5C, $E8, $8B, $68, $E1, $54, $B4, $C1, $58,
    $00, $00, $C4, $67, $5B, $5C, $E8, $8E, $5A, $E3, $74, $F1, $DF, $62, $63, $D2, $52, $53, $6B,
    $6C, $E8, $8B, $00, $C1, $B3, $E1, $58, $EB, $02, $C3, $64, $00, $6B, $6C, $E8, $8E, $6A, $E3,
    $84, $F1, $DF, $C4, $62, $63, $67, $68, $E8, $8B, $E1, $54, $B4, $B9, $B5, $00, $00, $E6, $59,
    $5C, $5B, $E8, $8E, $68, $E3, $AB, $A5, $AA, $E0, $0C, $E8, $11, $B3, $B4, $B4, $58, $E1, $AE,
    $A2, $C1, $9E, $00, $00, $69, $6C, $6B, $E8, $8E, $00, $C3, $A0, $9F, $A1, $07, $E0, $0D, $59,
    $5A, $E8, $87, $E5, $57, $B7, $58, $DA, $AD, $BF, $AF, $9F, $A1, $00, $59, $5C, $5B, $E8, $8F,
    $5A, $E4, $AF, $A1, $00, $08, $E0, $0C, $69, $6A, $E8, $87, $E5, $C4, $AE, $93, $AF, $9F, $E2,
    $69, $6C, $6B, $E8, $8F, $6A, $E4, $BF, $A1, $59, $5A, $59, $5A, $E0, $09, $59, $5C, $5B, $E8,
    $87, $5A, $59, $E8, $88, $A0, $AF, $E3, $59, $5C, $5B, $E8, $91, $5A, $E3, $9F, $A1, $69, $6A,
    $69, $6A, $E4, $07, $07, $D2, $69, $6C, $6B, $E8, $87, $6A, $69, $E8, $88, $98, $A3, $C2, $9B,
    $69, $6C, $6B, $E8, $91, $6A, $E5, $67, $5B, $5C, $F0, $82, $E8, $87, $5C, $5B, $E8, $84, $68,
    $67, $E8, $83, $ED, $85, $E8, $82, $5A, $59, $E8, $83, $EE, $87, $E8, $8D, $5A, $E4, $00, $6B,
    $6C, $F0, $82, $E8, $87, $6C, $6B, $E8, $84, $00, $C4, $ED, $85, $E8, $82, $6A, $69, $E8, $83,
    $EE, $87, $E8, $8D, $6A, $E2, $BF, $E1, $67, $68, $E8, $91, $E5, $EC, $82, $5B, $5C, $E8, $9D,
    $68, $67, $68, $E0, $84, $07, $00, $00, $E8, $12, $54, $B1, $B1, $55, $EB, $83, $6B, $6C, $E8,
    $9D, $00, $C3, $E3, $08, $E0, $13, $57, $B7, $B4, $B4, $55, $E1, $59, $5C, $5B, $E8, $9D, $5A,
    $E3, $74, $F1, $D9, $59, $5A, $E8, $83, $E5, $ED, $89, $B6, $B7, $58, $5D, $5E, $69, $6C, $6B,
    $E8, $9D, $6A, $E3, $84, $F1, $D9, $69, $6A, $E8, $83, $E5, $ED, $8B, $00, $6D, $6E, $67, $5B,
    $5C, $E8, $9E, $5A, $59, $5A, $00, $AB, $9C, $AA, $08, $07, $67, $EF, $07, $E8, $82, $EC, $83,
    $ED, $84, $E3, $C2, $6B, $6C, $E8, $9E, $6A, $69, $6A, $00, $A0, $9F, $AC, $00, $08, $00, $EF,
    $07, $E8, $82, $EC, $83, $ED, $84, $E5, $59, $5C, $5B, $E8, $A1, $5A, $98, $99, $94, $95, $00,
    $00, $67, $68, $67, $EF, $04, $E8, $8B, $5A, $E4, $69, $6C, $6B, $E8, $A1, $6A, $00, $98, $99,
    $94, $95, $00, $C2, $EF, $04, $E8, $8B, $6A, $E4, $67, $5B, $5C, $E8, $A2, $5A, $00, $98, $99,
    $94, $95, $E2, $67, $EF, $04, $E8, $8A, $68, $E4, $00, $6B, $6C, $E8, $A2, $6A, $00, $00, $98,
    $99, $94, $95, $E1, $00, $EF, $04, $E8, $8A, $00, $C4, $59, $5C, $5B, $E8, $A3, $5A, $59, $5A,
    $98, $99, $94, $95, $E1, $67, $68, $67, $EF, $02, $E8, $89, $5A, $E4, $69, $6C, $6B, $E8, $A3,
    $6A, $69, $6A, $00, $98, $99, $94, $95, $00, $C2, $EF, $02, $E8, $89, $6A, $E3, $59, $5C, $5B,
    $E8, $A7, $5A, $00, $98, $99, $94, $95, $E2, $67, $EF, $04, $E8, $86, $68, $E3, $69, $6C, $6B,
    $E8, $A7, $6A, $00, $00, $98, $99, $94, $95, $E1, $00, $EF, $04, $E8, $86, $EF, $02, $C1, $67,
    $5B, $5C, $E8, $A8, $5A, $59, $5A, $98, $99, $94, $95, $E1, $67, $68, $67, $EF, $02, $E8, $85,
    $5A, $E3, $00, $69, $6C, $6B, $E8, $A7, $6A, $69, $6A, $00, $98, $99, $94, $95, $00, $C2, $EF,
    $02, $E8, $85, $6A, $E3, $59, $5C, $5B, $E8, $AB, $5A, $00, $98, $99, $94, $95, $E2, $67, $EF,
    $04, $E8, $82, $68, $E3, $69, $6C, $6B, $E8, $AB, $6A, $00, $00, $98, $99, $94, $95, $E1, $00,
    $EF, $04, $E8, $82, $ED, $02, $C1, $67, $5B, $5C, $E8, $95]
}

dataStruct RoomMapPiece018: RoomMapPieceStorage, {
  width_and_flags = $5E,
  height_and_flags = $56,
  tile_commands = [
    $AD, $E8, $16, $59, $94, $94, $5A, $EF, $8B, $E8, $1F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $40, $A0, $A0, $E0, $DD, $E0, $5F, $A0, $A0, $E0, $5D, $94,
    $94, $E0, $2D, $B2, $B2, $E0, $2A, $82, $E0, $86, $82, $AD, $E0, $21, $82, $E0,
    $85, $A0, $A0, $E0, $A1, $A2, $CA, $9F, $E2, $E9, $02, $E3, $9F, $AD, $A2, $E0,
    $9F, $9F, $CE, $55, $56, $E1, $57, $58, $EF, $82, $C1, $D9, $A2, $E0, $10, $A2,
    $C9, $9F, $EA, $03, $E0, $83, $CB, $55, $56, $94, $E1, $94, $57, $53, $ED, $83,
    $E0, $8B, $A2, $EC, $8F, $A2, $9F, $AD, $51, $52, $C1, $56, $94, $98, $99, $99,
    $9A, $94, $57, $ED, $02, $C2, $53, $AD, $A2, $E0, $8D, $EF, $02, $51, $52, $C7,
    $56, $00, $94, $C2, $A8, $93, $93, $AA, $EB, $02, $00, $C1, $94, $01, $57, $53,
    $E0, $87, $E8, $08, $55, $56, $94, $E8, $0A, $A0, $E5, $A0, $EB, $82, $C1, $B1,
    $01, $94, $57, $52, $C6, $E7, $9F, $59, $94, $C1, $AB, $CC, $A0, $C2, $E0, $89,
    $A0, $A0, $B0, $B0, $01, $E8, $09, $E0, $88, $59, $B9, $94, $AB, $B3, $AB, $A0,
    $94, $CA, $DD, $9B, $9C, $9C, $9D, $EB, $83, $00, $C9, $01, $6C, $6D, $D4, $0E,
    $C1, $E5, $A2, $C9, $5B, $5C, $BC, $E8, $0E, $00, $94, $C3, $98, $99, $99, $9A,
    $0D, $0E, $E8, $08, $E0, $88, $60, $F1, $C6, $5C, $94, $00, $00, $6C, $6D, $6C,
    $6D, $94, $00, $CB, $A8, $93, $93, $AA, $0D, $3B, $E8, $08, $E0, $08, $AD, $60,
    $66, $C6, $61, $5C, $94, $00, $0E, $C2, $94, $C3, $00, $9B, $9C, $9C, $9D, $2E,
    $0F, $E0, $91, $C5, $9F, $A2, $D1, $60, $61, $5C, $01, $3B, $3C, $3B, $3C, $6D,
    $6C, $E8, $82, $94, $1E, $0D, $1F, $D9, $2E, $E0, $92, $C2, $9F, $EA, $05, $60,
    $6D, $0E, $C2, $01, $CC, $01, $01, $0D, $0D, $1F, $94, $94, $EE, $05, $E0, $91,
    $C3, $9F, $AD, $59, $E3, $C7, $01, $C1, $E2, $E0, $94, $C7, $E0, $0C, $C1, $01,
    $AF, $AF, $E0, $9B, $E0, $11, $E0, $82, $E0, $5A, $3C, $E3, $3B, $C6, $E0, $D2,
    $E0, $0A, $E0, $B3
  ]
}

dataStruct RoomMapPiece019: RoomMapPieceStorage, {
  width_and_flags = $5E,
  height_and_flags = $56,
  tile_commands = [
    $9F, $E8, $16, $A1, $00, $00, $A0, $EF, $8B, $E8, $1F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $14, $BF, $CA, $AF,
    $E0, $09, $AF, $9F, $BF, $E0, $9F, $AF, $CE, $9A, $9B, $E1, $98, $99, $EF, $82,
    $C1, $D9, $BF, $E0, $10, $BF, $C9, $AF, $EA, $03, $E0, $87, $9A, $9B, $00, $C2,
    $98, $99, $ED, $83, $E0, $95, $BF, $EB, $06, $AF, $9F, $9A, $A3, $C1, $9B, $00,
    $C4, $98, $ED, $02, $C2, $99, $9F, $BF, $E0, $0D, $EF, $02, $9A, $A3, $C7, $9B,
    $65, $00, $E8, $09, $65, $C1, $5D, $5E, $98, $99, $E0, $90, $9A, $9B, $00, $00,
    $20, $CF, $E8, $0D, $6D, $6E, $00, $98, $A3, $C6, $E7, $AF, $A1, $00, $00, $20,
    $E8, $82, $E8, $15, $59, $5A, $E8, $87, $E0, $88, $E2, $E8, $15, $64, $CA, $69,
    $6A, $E8, $87, $E5, $BF, $C9, $AC, $E0, $0C, $59, $5A, $59, $5A, $64, $E0, $89,
    $67, $5B, $5C, $E8, $86, $E0, $88, $94, $95, $E0, $09, $65, $65, $69, $6A, $69,
    $6A, $00, $64, $E0, $08, $00, $6B, $6C, $E8, $86, $E0, $08, $9F, $94, $A2, $C6,
    $95, $E0, $81, $65, $67, $5B, $5C, $F0, $82, $E8, $82, $64, $E5, $EF, $83, $E8,
    $84, $E0, $09, $C4, $AF, $BF, $D1, $94, $95, $00, $C1, $6B, $6C, $69, $6A, $E8,
    $83, $E0, $86, $EF, $82, $E8, $85, $E0, $0C, $AF, $EA, $05, $94, $9E, $00, $59,
    $5C, $5B, $E8, $85, $5A, $59, $5A, $E4, $67, $EF, $86, $E0, $8E, $C3, $AF, $9F,
    $A1, $00, $69, $6C, $6B, $E8, $85, $6A, $69, $6A, $E4, $00, $EF, $86, $E0, $12,
    $C1, $A1, $59, $5C, $5B, $E8, $89, $5A, $E3, $59, $EE, $86, $E0, $15, $69, $6C,
    $6B, $E8, $89, $6A, $E3, $69, $EE, $86, $E0, $15, $67, $5B, $5C, $E8, $89, $68,
    $E3, $67, $EE, $86, $E0, $15, $00, $6B, $6C, $E8, $89, $00, $C4, $EE, $86, $E0,
    $15, $59, $5C, $5B, $E8, $89, $5A, $E3, $59, $EE, $86, $E0, $15, $69, $6C, $6B,
    $E8, $89, $6A, $E3, $69, $EE, $86, $E0, $15, $67, $5B, $5C, $E8, $89, $68, $E3,
    $67, $EE, $86, $E1
  ]
}

; 24 by 24 tiles
dataStruct MapPiece001APotos, {
  width_and_flags = $2E,
  height_and_flags = $2E,
  compressed_tiles = [$74, $75, $E8, $95, $84, $85, $E8, $95, $75, $74, $E8, $95, $85, $84, $E8,
    $95, $74, $75, $E8, $95, $84, $85, $E8, $95, $75, $74, $E8, $86, $73, $0A, $45, $C3, $0D, $EF,
    $86, $85, $84, $E8, $86, $BA, $1A, $45, $BB, $C1, $45, $1D, $EF, $86, $74, $75, $E8, $86, $25,
    $E6, $72, $EF, $85, $84, $85, $E8, $86, $35, $E1, $C3, $1D, $BA, $EF, $85, $75, $74, $E8, $86,
    $73, $2A, $2B, $E1, $2B, $F1, $20, $EF, $85, $85, $84, $E8, $86, $BA, $31, $32, $67, $67, $32,
    $F1, $30, $EF, $85, $74, $75, $E8, $85, $73, $BA, $21, $22, $E1, $22, $F1, $72, $EF, $85, $84,
    $85, $E8, $85, $BA, $E0, $87, $BA, $EF, $85, $72, $73, $E8, $85, $62, $63, $41, $42, $E1, $42,
    $F1, $20, $75, $74, $E8, $83, $BA, $C6, $64, $65, $94, $BA, $E1, $95, $D9, $30, $85, $84, $E8,
    $83, $94, $C3, $BA, $45, $C2, $AB, $C4, $20, $75, $74, $E8, $84, $E4, $B9, $8C, $E8, $08, $30,
    $85, $84, $E8, $84, $71, $70, $E8, $82, $B9, $AB, $C7, $70, $75, $74, $E8, $85, $81, $80, $E8,
    $82, $BA, $E0, $08, $80, $85, $84, $E8, $85, $74, $75, $E8, $82, $71, $70, $E8, $87, $EE, $83,
    $E8, $84, $84, $85, $E8, $82, $81, $80, $E8, $87, $EE, $83, $E8, $84, $75, $74, $E8, $95, $85,
    $84, $E8, $95]
}

; 24 by 24 tiles
dataStruct MapPiece001BPotos, {
  width_and_flags = $2E,
  height_and_flags = $2E,
  compressed_tiles = [$BB, $E8, $7F, $E0, $0B, $46, $47, $E0, $09, $36, $44, $05, $06, $05, $06,
    $06, $44, $E0, $8F, $63, $EF, $8E, $E8, $27, $62, $E0, $0E, $36, $E0, $96, $63, $E0, $15, $36,
    $EF, $8E, $C7, $63, $60, $D6, $62, $E0, $0D, $60, $E7, $C6, $62, $63, $E8, $85, $ED, $02, $60,
    $E9, $83, $EA, $03, $E0, $88, $EE, $0A, $E0, $0C, $E8, $0A, $E0, $17, $E8, $0C, $60, $E0, $16,
    $E8, $5A]
}

dataStruct RoomMapPiece01C: RoomMapPieceStorage, {
  width_and_flags = $5E,
  height_and_flags = $4E,
  tile_commands = [
    $BD, $E8, $7F, $E0, $7F, $E0, $58, $8B, $7B, $E8, $89, $E0, $23, $A9, $8F, $C9,
    $EA, $82, $C4, $E0, $1F, $7B, $8B, $7B, $8B, $A9, $7F, $B9, $7F, $EA, $84, $C1,
    $EB, $82, $E8, $83, $35, $E8, $08, $EF, $85, $E8, $83, $E0, $86, $A9, $8F, $C9,
    $B9, $C4, $94, $C2, $B9, $7F, $A9, $A9, $C2, $3F, $E8, $08, $9E, $E0, $8E, $8B,
    $A9, $C1, $00, $00, $02, $02, $03, $03, $00, $02, $BC, $BC, $04, $94, $C1, $A0,
    $94, $B7, $B7, $BA, $BA, $B4, $B7, $BA, $E8, $85, $E0, $0E, $A9, $8F, $C9, $B9,
    $11, $10, $12, $13, $10, $12, $BC, $C2, $E1, $A0, $E8, $82, $94, $35, $E8, $08,
    $E0, $8E, $8B, $A9, $A9, $B9, $00, $94, $21, $20, $22, $23, $20, $24, $E4, $A0,
    $E0, $82, $94, $6C, $3F, $E8, $08, $E0, $0E, $A9, $A9, $6C, $6D, $B9, $00, $09,
    $00, $0A, $C9, $30, $05, $F2, $A4, $E0, $82, $C1, $BD, $E8, $18, $6D, $9E, $BB,
    $BB, $94, $9E, $19, $00, $1A, $C9, $40, $15, $F2, $A4, $A0, $98, $99, $99, $9A,
    $7B, $8B, $7B, $E0, $16, $BB, $00, $4B, $4C, $E1, $29, $2A, $2F, $2A, $2F, $2D,
    $09, $0C, $0D, $30, $E0, $81, $A8, $93, $93, $AA, $8F, $A9, $A9, $E0, $16, $8B,
    $BA, $C2, $00, $BC, $BC, $BD, $E8, $82, $19, $41, $B0, $37, $E0, $81, $E3, $94,
    $9E, $90, $7B, $E0, $15, $B9, $E1, $5D, $62, $62, $5C, $BA, $BA, $C2, $29, $2C,
    $B1, $47, $95, $E0, $84, $94, $00, $90, $A9, $E0, $15, $6D, $E1, $6C, $66, $66,
    $EA, $82, $C3, $9B, $F1, $94, $94, $9B, $9C, $EA, $83, $90, $6C, $E0, $15, $BB,
    $E1, $5A, $AD, $82, $5B, $5C, $94, $BC, $C2, $94, $A0, $CF, $94, $B9, $BD, $E0,
    $15, $8B, $E1, $57, $58, $AD, $60, $61, $5C, $E0, $0E, $6C, $E0, $16, $B9, $E1,
    $5D, $5E, $AD, $AD, $60, $6D, $E4, $C3, $34, $34, $D3, $BD, $E0, $16, $6D, $E1,
    $6C, $64, $E1, $AD, $59, $E0, $87, $43, $F1, $33, $94, $00, $6C, $E0, $17, $BD,
    $9E, $00, $57, $58, $E1, $55, $56, $94, $C2, $91, $92, $D1, $3B, $F2, $9E, $9E,
    $BD, $E0, $18, $6D, $9E, $00, $57, $52, $52, $56, $BA, $C3, $A1, $A2, $00, $9E,
    $C4, $6C, $E0, $19, $BD, $9E, $9E, $94, $C7, $9E, $9E, $C6, $BD, $E0, $1A, $6D,
    $6C, $E8, $91, $E0, $1B, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $38
  ]
}

dataStruct RoomMapPiece01D: RoomMapPieceStorage, {
  width_and_flags = $5E,
  height_and_flags = $4E,
  tile_commands = [
    $5C, $5B, $E8, $AD, $6C, $6B, $E8, $AD, $5B, $5C, $E8, $AD, $6B, $6C, $E8, $AD,
    $5C, $5B, $E8, $AD, $6C, $6B, $E8, $AD, $5B, $5C, $E8, $87, $68, $67, $68, $67,
    $EA, $85, $EB, $83, $E8, $97, $6B, $6C, $E8, $87, $00, $C2, $EA, $85, $EB, $83,
    $E8, $97, $5C, $5B, $E8, $84, $68, $67, $68, $00, $65, $C9, $EA, $82, $C4, $67,
    $68, $E8, $8E, $5B, $5C, $E8, $86, $6C, $6B, $E8, $84, $00, $C2, $27, $00, $26,
    $EA, $83, $01, $02, $EB, $84, $E8, $0D, $6B, $6C, $E8, $86, $5B, $5C, $E8, $83,
    $68, $00, $65, $C9, $08, $CB, $08, $10, $F2, $00, $26, $E0, $0F, $5C, $5B, $E8,
    $86, $6B, $6C, $E8, $83, $00, $C2, $27, $18, $D3, $18, $00, $0B, $0C, $D7, $E0,
    $0A, $6C, $6B, $E8, $86, $5C, $5B, $E8, $82, $68, $00, $65, $CF, $00, $2B, $0D,
    $0E, $2C, $E5, $59, $5A, $E8, $89, $F1, $E8, $86, $6C, $6B, $E8, $82, $00, $00,
    $59, $5A, $27, $DE, $0D, $21, $22, $0E, $E5, $69, $6A, $E8, $89, $F1, $E8, $86,
    $5B, $5C, $E8, $82, $5A, $00, $69, $6A, $00, $16, $00, $5D, $00, $5E, $5F, $D7,
    $C2, $67, $68, $67, $5B, $5C, $E8, $8F, $6B, $6C, $E8, $82, $6A, $00, $67, $68,
    $D2, $6D, $00, $6E, $6F, $E0, $0A, $C2, $6B, $6C, $E8, $8F, $5C, $5B, $E8, $82,
    $68, $27, $00, $C4, $58, $00, $0F, $E0, $0A, $26, $00, $26, $67, $5B, $5C, $E8,
    $8E, $6C, $6B, $E8, $82, $00, $C3, $26, $54, $54, $03, $66, $03, $54, $E3, $30,
    $F1, $32, $F1, $EC, $83, $6B, $6C, $E8, $8E, $5B, $5C, $E8, $82, $5A, $E3, $E8,
    $0A, $40, $42, $3C, $42, $F1, $00, $26, $00, $59, $5C, $5B, $E8, $8E, $6B, $6C,
    $E8, $82, $6A, $E1, $AE, $A2, $A2, $9E, $E0, $08, $3A, $37, $37, $43, $1E, $3B,
    $E0, $82, $69, $6C, $6B, $E8, $8E, $5C, $5B, $E8, $82, $68, $E1, $A0, $9F, $B0,
    $AC, $E1, $56, $66, $56, $66, $E1, $40, $42, $3C, $1D, $42, $4C, $43, $44, $00,
    $59, $5C, $5B, $E8, $8F, $6C, $6B, $E8, $82, $00, $C1, $98, $99, $9F, $94, $95,
    $00, $66, $56, $66, $56, $E1, $35, $36, $1D, $42, $4C, $42, $1D, $39, $00, $69,
    $6C, $6B, $E8, $8F, $5B, $5C, $E8, $82, $5A, $E1, $00, $AD, $9F, $9F, $94, $9E,
    $E0, $85, $00, $45, $46, $2D, $48, $48, $49, $00, $59, $5C, $5B, $E8, $90, $6B,
    $6C, $E8, $82, $6A, $E1, $AE, $93, $E1, $9F, $A1, $E0, $85, $C6, $16, $69, $6C,
    $6B, $E8, $90, $5C, $5B, $E8, $83, $5A, $17, $98, $99, $E1, $9A, $9B, $00, $E8,
    $0B, $59, $5C, $5B, $E8, $91, $6C, $6B, $E8, $83, $6A, $00, $17, $98, $A3, $A3,
    $9B, $00, $C5, $16, $CD, $69, $6C, $6B, $E8, $91, $5B, $5C, $E8, $84, $5A, $59,
    $E8, $91, $5C, $5B, $E8, $92, $6B, $6C, $E8, $84, $6A, $69, $E8, $91, $6C, $6B,
    $E8, $92, $5C, $5B, $E8, $AD, $6C, $6B, $E8, $AD, $5B, $5C, $E8, $AD, $6B, $6C,
    $E8, $AD, $5C, $5B, $E8, $AD, $6C, $6B, $E8, $AD, $5B, $5C, $E8, $AD, $6B, $6C,
    $E8, $AD, $5C, $5B, $E8, $AD, $6C, $6B, $E8, $AD, $5B, $5C, $E8, $AD, $6B, $6C,
    $E8, $AD
  ]
}

dataStruct RoomMapPiece01E: RoomMapPieceStorage, {
  width_and_flags = $33,
  height_and_flags = $36,
  motif_dictionary = [$22, $01, $F1, $11, $F1, $93, $22, $23, $FF],
  tile_commands = [
    $B4, $E8, $51, $3E, $3D, $E8, $92, $E0, $85, $B5, $E8, $10, $AE, $AE, $E5, $B4,
    $AE, $E3, $B3, $94, $C1, $B2, $EE, $03, $CF, $C6, $B3, $94, $C1, $9E, $E9, $83,
    $B2, $EF, $85, $C4, $3E, $CA, $B3, $94, $94, $70, $F1, $5F, $C1, $72, $F1, $94,
    $94, $F8, $C9, $E0, $86, $94, $94, $94, $4D, $4E, $80, $81, $EB, $02, $C2, $84,
    $CC, $E3, $3E, $B4, $01, $F1, $ED, $82, $75, $94, $98, $99, $B5, $99, $9A, $94,
    $85, $94, $98, $C2, $E0, $85, $11, $F1, $6F, $E0, $81, $0D, $94, $A8, $A9, $C1,
    $AA, $94, $0E, $EB, $83, $93, $E2, $3E, $C9, $2A, $22, $23, $6E, $E0, $81, $2D,
    $E1, $93, $C1, $E1, $2E, $E7, $C1, $B3, $17, $94, $C3, $75, $17, $9B, $9C, $C1,
    $9D, $17, $85, $94, $EB, $83, $E1, $3E, $C9, $94, $C3, $4D, $4E, $76, $F1, $00,
    $C1, $78, $F1, $AD, $94, $94, $B0, $B4, $C4, $4E, $E3, $C1, $86, $F1, $5F, $C1,
    $88, $F1, $ED, $82, $B4, $C6, $B1, $94, $4D, $4E, $9E, $DB, $E2, $DC, $B0, $E5,
    $3D, $3E, $D1, $B1, $E0, $81, $9E, $94, $BB, $CF, $94, $B4, $C2, $3D, $3E, $D6,
    $B1, $E0, $81, $B9, $CB, $EA, $04, $E3, $E8, $09, $B9, $C1, $98, $99, $99, $9A,
    $EB, $02, $4D, $4E, $E0, $0D, $94, $E1, $A8, $A9, $93, $AA, $E1, $E0, $81, $B0,
    $E0, $90, $A8, $93, $E3, $C1, $EF, $84, $E0, $8A, $C1, $A8, $B8, $B8, $AA, $EB,
    $02, $94, $E0, $11, $9B, $9C, $9C, $9D, $E2, $B0, $E0, $0E, $B1, $B9, $94, $C4,
    $B9, $B0, $EF, $85, $E8, $0A, $B1, $B9, $C4, $B0, $EF, $87, $E8, $4B
  ]
}

dataStruct RoomMapPiece01F: RoomMapPieceStorage, {
  width_and_flags = $33,
  height_and_flags = $36,
  motif_dictionary = [
    $23, $00, $27, $F1, $1E, $1F, $38, $39, $3B, $00, $C1, $FE, $21, $59, $5A, $69,
    $6A, $67, $68, $FF
  ],
  tile_commands = [
    $5B, $5C, $E8, $97, $6B, $6C, $E8, $97, $5C, $5B, $E8, $82, $68, $67, $E8, $92,
    $6C, $6B, $E8, $82, $00, $E8, $13, $5B, $5C, $E8, $82, $5A, $E0, $13, $6B, $6C,
    $E8, $82, $6A, $E0, $0F, $F8, $CA, $5C, $5B, $E8, $82, $68, $E0, $08, $46, $C1,
    $DF, $6C, $6B, $E8, $82, $F8, $CA, $00, $F9, $CB, $4A, $C1, $DF, $5B, $5C, $5B,
    $5C, $68, $C3, $3F, $C1, $00, $26, $00, $03, $F1, $EA, $82, $C4, $6B, $6C, $6B,
    $6C, $EC, $04, $3C, $C1, $DA, $13, $F1, $DC, $11, $C9, $5C, $5B, $5C, $68, $E4,
    $00, $F9, $CB, $23, $F1, $DF, $6C, $6B, $6A, $DF, $C3, $33, $F1, $DF, $5B, $5C,
    $68, $DC, $F9, $00, $5A, $5A, $D7, $C5, $6B, $6C, $D1, $F9, $E0, $89, $46, $46,
    $47, $DF, $5C, $5B, $5A, $DF, $C3, $42, $43, $43, $DF, $6C, $6B, $6A, $E0, $0B,
    $48, $48, $49, $DA, $F9, $CB, $5B, $5C, $68, $E0, $09, $26, $00, $0A, $0B, $EA,
    $02, $C5, $6B, $6C, $D7, $C1, $26, $C9, $1A, $1B, $EB, $04, $E8, $12, $E3, $E8,
    $11, $26, $CA, $2C, $2D, $EC, $06, $E0, $90, $2A, $2B, $E0, $93, $E8, $1A, $26,
    $EB, $0C, $E0, $8C, $26, $EA, $08, $E8, $6A
  ]
}

dataStruct RoomMapPiece020: RoomMapPieceStorage, {
  width_and_flags = $06,
  height_and_flags = $08,
  tile_commands = [
    $24, $BA, $BA, $24, $25, $D1, $25, $E0, $83, $34, $D1, $34, $80, $D1, $80
  ]
}

dataStruct RoomMapPiece021: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0A,
  tile_commands = [$06, $C1, $16, $C1, $26, $C1, $BB, $C4, $81, $B9, $B9]
}

dataStruct RoomMapPiece022: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0A,
  tile_commands = [$06, $C1, $16, $C1, $26, $C1, $BB, $C4, $B9, $81, $B9]
}

dataStruct RoomMapPiece023: RoomMapPieceStorage, {
  width_and_flags = $37,
  height_and_flags = $3E,
  motif_dictionary = [
    $41, $9F, $65, $10, $E8, $82, $AF, $E8, $82, $FE, $21, $00, $C4, $FF
  ],
  tile_commands = [
    $36, $E8, $1D, $63, $76, $C1, $64, $EB, $08, $E0, $0D, $67, $06, $10, $10, $75,
    $76, $76, $77, $EB, $02, $65, $E0, $11, $39, $10, $20, $6A, $6A, $13, $EB, $02,
    $E0, $0E, $63, $76, $77, $06, $49, $10, $30, $5A, $5B, $23, $EB, $02, $75, $76,
    $64, $E0, $0B, $67, $06, $C1, $10, $E1, $3A, $4A, $E1, $10, $10, $C1, $65, $E0,
    $12, $BA, $BA, $E0, $17, $B9, $30, $BC, $BC, $23, $B9, $06, $10, $E0, $12, $06,
    $B9, $40, $C9, $33, $E1, $C2, $E0, $0D, $9F, $C2, $B9, $C4, $EC, $02, $F8, $9F,
    $E0, $0C, $10, $10, $9F, $AF, $BA, $C4, $9F, $AF, $10, $10, $10, $E0, $0C, $06,
    $06, $E0, $19, $9F, $AF, $C1, $E7, $C2, $E0, $10, $B9, $C4, $E0, $1F, $65, $E0,
    $2C, $BA, $C4, $E0, $4D, $B9, $C4, $E0, $31, $BA, $C4, $E0, $4D, $B9, $C4, $E0,
    $10, $73, $56, $C2, $51, $52, $E0, $81, $50, $51, $EC, $83, $74, $E0, $0B, $C5,
    $67, $BC, $BC, $65, $EF, $8B, $E0, $0C, $E0, $81, $E0, $7F, $C1
  ]
}

dataStruct RoomMapPiece024: RoomMapPieceStorage, {
  width_and_flags = $36,
  height_and_flags = $3E,
  tile_commands = [
    $00, $E8, $73, $89, $EB, $0C, $E0, $08, $10, $C2, $00, $A9, $C9, $17, $17, $D1,
    $A9, $00, $EE, $83, $E8, $0D, $00, $B9, $E2, $27, $D1, $B9, $00, $E0, $12, $A9,
    $50, $00, $27, $37, $00, $52, $E0, $93, $A0, $B0, $60, $53, $C2, $62, $B0, $A0,
    $E0, $0D, $00, $C2, $B0, $E7, $B0, $EE, $83, $E8, $0D, $E0, $19, $A0, $A0, $E0,
    $09, $A0, $A0, $E0, $0D, $B0, $85, $A6, $B0, $63, $C1, $E1, $53, $B0, $A6, $B0,
    $B0, $E0, $0F, $85, $E0, $87, $85, $A6, $E0, $11, $A6, $E7, $85, $A6, $E0, $10,
    $85, $E0, $08, $85, $E0, $1A, $B6, $E0, $1A, $B0, $E0, $11, $63, $C1, $E1, $53,
    $EC, $83, $E0, $10, $B6, $E0, $88, $B6, $E0, $10, $B0, $E0, $08, $B0, $E0, $35,
    $B6, $E0, $10, $B6, $B0, $63, $C1, $E1, $53, $E1, $C9, $E0, $0E, $C2, $E0, $86,
    $C2, $E0, $0B, $53, $E8, $7F, $E0, $42
  ]
}

; 40 columns by 72 rows. Deferred motifs can copy existing WRAM tiles outside the parent rectangle.
dataStruct RoomMapPiece025WaterPalace: RoomMapPieceStorage, {
  width_and_flags = $4F,
  height_and_flags = $8E,
  motif_dictionary = [
    $41, $36, $C2, $76, $76, $09, $0A, $19, $1A, $FE, $22, $09, $F1, $19, $F1, $29,
    $F1, $FE, $21, $BA, $C4, $FE, $71, $36, $C4, $06, $06, $00, $C2, $EC, $83, $FE,
    $21, $BA, $BA, $36, $C2, $FF
  ],
  tile_commands = [
    $36, $E8, $5E, $F8, $E0, $1B, $F8, $CA, $F8, $36, $63, $CA, $DA, $DC, $F8, $E0,
    $9C, $63, $E3, $76, $64, $E0, $97, $63, $C1, $76, $C3, $64, $63, $76, $77, $C1,
    $0B, $75, $EC, $02, $C1, $EF, $82, $76, $64, $E0, $09, $EF, $03, $77, $C1, $0B,
    $15, $C1, $0B, $75, $EC, $02, $C1, $1B, $75, $C1, $EB, $02, $0B, $15, $C1, $75,
    $76, $C2, $E5, $15, $10, $C1, $DA, $1B, $24, $C1, $DC, $29, $F1, $C5, $1B, $24,
    $C1, $15, $10, $C1, $15, $E5, $24, $10, $39, $10, $24, $29, $F1, $E9, $83, $C3,
    $10, $C5, $EE, $82, $E2, $24, $10, $39, $10, $24, $E7, $49, $E1, $CA, $E9, $83,
    $E8, $0D, $E4, $49, $E0, $09, $C1, $E0, $0B, $BA, $C2, $FA, $C9, $E7, $EB, $02,
    $E0, $0A, $FA, $24, $BA, $34, $B9, $FA, $B9, $FA, $B9, $BA, $BA, $8C, $00, $8D,
    $DA, $FA, $CA, $34, $C9, $E0, $0A, $34, $00, $06, $B9, $DA, $BA, $C6, $8C, $00,
    $C1, $8D, $C3, $EE, $84, $34, $B9, $06, $00, $34, $E5, $00, $E2, $C2, $E7, $00,
    $00, $E9, $03, $C3, $83, $C9, $85, $B9, $E2, $00, $E7, $AF, $E3, $C7, $E1, $AA,
    $C9, $EC, $84, $93, $BC, $BC, $95, $E1, $AF, $E0, $10, $E0, $87, $E3, $E0, $83,
    $93, $C9, $E0, $0F, $BA, $E8, $09, $E0, $09, $A3, $A4, $A4, $A5, $E0, $12, $B9,
    $E8, $15, $E0, $0C, $E8, $1A, $E0, $5B, $06, $C7, $E2, $EB, $0A, $C4, $E0, $33,
    $E8, $08, $E2, $EB, $0A, $C5, $E0, $09, $00, $ED, $82, $C4, $E4, $EB, $08, $C4,
    $EB, $83, $E0, $2D, $06, $C1, $9F, $CE, $3F, $86, $C1, $3F, $EB, $08, $C4, $9F,
    $CA, $E5, $16, $E8, $0A, $E2, $EB, $0A, $C7, $E5, $26, $E8, $0A, $E2, $EB, $0A,
    $C7, $E5, $65, $36, $BB, $E8, $08, $E2, $EB, $0A, $C7, $E0, $2F, $36, $BB, $36,
    $00, $00, $D2, $BA, $43, $BA, $80, $E9, $82, $EB, $06, $36, $36, $36, $00, $00,
    $36, $BB, $CF, $E0, $0B, $54, $CA, $E9, $82, $EB, $05, $E0, $14, $C2, $BA, $BA,
    $16, $06, $C3, $86, $86, $D5, $BA, $BA, $36, $C2, $E0, $11, $FC, $36, $E7, $EB,
    $85, $FC, $06, $E0, $12, $FB, $CB, $9F, $AF, $C3, $E1, $EB, $85, $C1, $36, $FB,
    $E0, $93, $E7, $E8, $09, $E0, $90, $00, $E0, $13, $36, $36, $C3, $00, $E0, $10,
    $BA, $BA, $E0, $0D, $BA, $BA, $E0, $15, $FC, $E0, $8E, $FC, $AF, $E0, $15, $C1,
    $E0, $0D, $C1, $E0, $4D, $36, $36, $E0, $15, $BA, $BA, $E0, $0D, $BA, $BA, $E0,
    $15, $FC, $E0, $86, $96, $96, $EB, $85, $FC, $AF, $E0, $0D, $74, $EE, $08, $E0,
    $0D, $C1, $E0, $0D, $EE, $04, $06, $06, $EB, $03, $AF, $C9, $AF, $B9, $C2, $EB,
    $83, $CA, $36, $06, $06, $E0, $0F, $16, $16, $E3, $3F, $C9, $3F, $E3, $EB, $83,
    $00, $36, $36, $36, $16, $16, $E0, $0D, $C1, $26, $26, $36, $06, $C6, $86, $86,
    $D7, $36, $26, $26, $D7, $E8, $0A, $16, $C6, $E1, $D7, $36, $E8, $14, $26, $C6,
    $E1, $D7, $E0, $15, $C2, $BB, $C3, $E1, $D4, $EF, $83, $E0, $14, $00, $00, $E0,
    $0D, $EF, $82, $E0, $1A, $B9, $80, $CB, $E0, $1B, $C2, $BB, $B9, $E8, $08, $E1,
    $E8, $1A, $E0, $28, $C9, $BA, $C4, $ED, $04, $E0, $1C, $E0, $85, $E0, $43, $06,
    $06, $E1, $D3, $AA, $AA, $D3, $E1, $EF, $82, $E0, $14, $16, $16, $E1, $D3, $E1,
    $D3, $E1, $EF, $82, $E0, $14, $26, $26, $E1, $D3, $E1, $D3, $E1, $EF, $82, $E8,
    $17, $BB, $CB, $E1, $ED, $08, $E0, $1C, $BC, $BC, $E0, $25, $E0, $A7, $E0, $17,
    $51, $E8, $26, $E0, $8A, $E8, $7F, $E0, $3C
  ]
}

dataStruct RoomMapPiece026: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $8E,
  tile_commands = [
    $00, $E8, $7F, $E0, $56, $22, $C1, $E0, $19, $22, $C5, $E3, $32, $C1, $DB, $EF,
    $84, $22, $E0, $0F, $32, $C5, $E1, $F1, $21, $C1, $01, $02, $E1, $EF, $84, $32,
    $E0, $0F, $21, $C5, $01, $02, $11, $12, $EE, $82, $11, $12, $01, $02, $EF, $84,
    $21, $E0, $0C, $89, $EC, $88, $11, $12, $22, $22, $E2, $D9, $11, $12, $EF, $03,
    $EE, $03, $89, $E0, $09, $A9, $E0, $08, $22, $22, $32, $32, $56, $F1, $D9, $22,
    $22, $E3, $32, $32, $D1, $A9, $E0, $09, $B9, $C9, $56, $57, $C3, $58, $32, $32,
    $56, $57, $7B, $7C, $7A, $EC, $05, $C2, $58, $E1, $B9, $CF, $56, $58, $A9, $56,
    $57, $7B, $55, $C3, $7A, $57, $EC, $02, $9A, $7D, $9B, $EC, $05, $C2, $7A, $57,
    $58, $A9, $56, $58, $E5, $66, $68, $B0, $66, $55, $6A, $C9, $6B, $CD, $8C, $8D,
    $8A, $8E, $8F, $65, $ED, $85, $C2, $68, $B0, $66, $68, $E0, $0A, $DA, $66, $55,
    $C4, $9C, $9D, $8B, $9E, $9F, $E5, $39, $37, $65, $55, $E0, $0E, $7A, $57, $57,
    $7B, $E5, $AC, $AD, $8B, $AE, $AF, $75, $E4, $17, $39, $E0, $10, $C4, $6A, $C9,
    $6B, $55, $BC, $BD, $8B, $BE, $BF, $ED, $05, $C1, $75, $E0, $0F, $6A, $C9, $6B,
    $55, $68, $C1, $66, $55, $C5, $ED, $08, $E0, $0E, $DA, $66, $55, $7A, $57, $57,
    $7B, $E6, $ED, $08, $E0, $0E, $7A, $57, $57, $7B, $55, $E8, $13, $E0, $0C, $76,
    $77, $C6, $6B, $55, $6A, $EB, $0A, $C3, $78, $E0, $0B, $DF, $00, $66, $55, $68,
    $EB, $0A, $C4, $E0, $0B, $A0, $C7, $E2, $EB, $0A, $C4, $E0, $0B, $E8, $08, $E2,
    $EB, $0A, $C5, $E0, $08, $7A, $58, $B0, $56, $57, $C3, $58, $B0, $E3, $56, $EB,
    $06, $57, $57, $C2, $58, $B0, $56, $7B, $E6, $76, $F1, $97, $76, $77, $C3, $EB,
    $83, $E9, $82, $EB, $06, $DC, $ED, $84, $E5, $C2, $A7, $EB, $8A, $E9, $82, $EB,
    $06, $C4, $EB, $87, $C4, $B9, $EB, $8A, $E9, $82, $EB, $06, $C4, $EB, $87, $C4,
    $A9, $EB, $8A, $E9, $82, $EB, $06, $C4, $EB, $87, $E0, $8C, $E0, $12, $E0, $8D,
    $44, $C5, $B9, $E2, $E9, $82, $EB, $04, $EF, $83, $C2, $E0, $8E, $56, $58, $00,
    $50, $51, $51, $A9, $51, $00, $E9, $82, $EB, $07, $52, $00, $56, $58, $E0, $8E,
    $00, $76, $78, $D2, $71, $B9, $CA, $E9, $82, $EB, $05, $00, $00, $00, $76, $78,
    $00, $E0, $8D, $44, $C2, $60, $62, $00, $A9, $CA, $E9, $82, $EB, $05, $60, $62,
    $44, $C2, $E0, $8D, $E5, $A0, $B0, $CA, $B0, $E1, $EB, $04, $A0, $E5, $E0, $8C,
    $E6, $B0, $C4, $A0, $A0, $D5, $E0, $1A, $96, $A6, $D5, $96, $85, $85, $B6, $E0,
    $13, $B9, $E6, $85, $85, $D4, $96, $85, $85, $B6, $E0, $87, $B9, $E0, $93, $E1,
    $A6, $E6, $E0, $96, $00, $56, $58, $00, $E4, $B6, $DA, $96, $85, $85, $E0, $85,
    $00, $56, $58, $00, $E0, $8D, $00, $76, $78, $E5, $D3, $B8, $E2, $85, $A6, $E3,
    $76, $78, $00, $E0, $8D, $44, $C2, $E4, $A6, $DB, $B8, $E2, $85, $E2, $44, $C2,
    $E0, $8D, $E0, $08, $85, $A6, $E2, $EB, $83, $E7, $E0, $96, $C1, $A6, $E2, $B8,
    $E0, $9E, $B8, $E1, $B6, $B0, $94, $94, $D1, $B8, $85, $B6, $B0, $E0, $9A, $C4,
    $00, $00, $D5, $E0, $97, $50, $7E, $52, $B0, $50, $E9, $02, $51, $51, $EB, $85,
    $7F, $52, $E0, $90, $EE, $06, $72, $97, $70, $E9, $02, $71, $71, $EB, $86, $72,
    $00, $C2, $E0, $0C, $C7, $A7, $E9, $04, $EB, $89, $E8, $17, $A9, $E9, $04, $EB,
    $89, $E0, $17, $B9, $E9, $04, $EB, $89, $E0, $98, $44, $44, $E0, $85, $EB, $86,
    $E0, $14, $56, $58, $E0, $81, $E1, $E0, $85, $EB, $83, $EF, $82, $E0, $14, $76,
    $78, $E0, $81, $00, $51, $C6, $ED, $02, $EF, $82, $E0, $14, $44, $44, $E0, $81,
    $60, $53, $C6, $62, $E0, $81, $EF, $82, $E0, $17, $A9, $E0, $09, $E0, $81, $E0,
    $1A, $E0, $CC, $C2, $B9, $70, $71, $C6, $72, $E0, $81, $E8, $1A, $A9, $CB, $39,
    $37, $ED, $08, $E0, $1C, $17, $39, $E0, $20, $B9, $E4, $17, $ED, $08, $E0, $9D,
    $E4, $E0, $9C, $E0, $27, $B9, $E0, $09, $ED, $04, $E0, $17, $A7, $E0, $09, $ED,
    $04, $E8, $7F, $E0, $7C
  ]
}

dataStruct RoomMapPiece027: RoomMapPieceStorage, {
  width_and_flags = $36,
  height_and_flags = $4E,
  tile_commands = [
    $36, $E8, $60, $63, $76, $C2, $64, $E0, $13, $63, $76, $77, $15, $10, $10, $15,
    $75, $76, $64, $E0, $0F, $63, $76, $77, $06, $10, $24, $C9, $E9, $02, $75, $76,
    $64, $E0, $0D, $67, $0E, $0F, $E7, $0E, $0F, $65, $E0, $0E, $1E, $1F, $E1, $25,
    $C9, $E9, $02, $1E, $1F, $E0, $0F, $4E, $4F, $E0, $87, $4E, $4F, $E0, $0F, $5E,
    $5F, $E1, $33, $BA, $BA, $40, $E1, $5E, $5F, $E0, $0F, $6E, $6F, $BA, $C6, $6E,
    $6F, $E0, $0F, $B9, $B9, $E7, $B9, $B9, $E0, $0F, $BA, $E8, $0A, $E0, $2A, $73,
    $56, $57, $E7, $55, $56, $74, $E0, $0D, $C1, $73, $56, $56, $57, $E1, $55, $56,
    $56, $74, $EF, $85, $63, $76, $76, $71, $71, $D1, $64, $EE, $85, $36, $73, $51,
    $51, $74, $ED, $06, $C1, $67, $20, $15, $6A, $6A, $15, $13, $65, $EF, $87, $61,
    $61, $D7, $E2, $30, $24, $6B, $6B, $24, $23, $E0, $17, $AA, $AA, $E0, $09, $63,
    $71, $71, $64, $E0, $0A, $25, $E1, $25, $E6, $63, $76, $77, $6A, $6A, $75, $76,
    $64, $E0, $89, $BC, $BC, $E0, $87, $67, $20, $15, $E1, $15, $13, $EE, $05, $E2,
    $40, $34, $BA, $BA, $34, $33, $E6, $30, $24, $6B, $6B, $24, $23, $E0, $08, $BA,
    $C4, $E0, $08, $3B, $3B, $E0, $10, $75, $76, $C3, $77, $30, $25, $E1, $25, $E0,
    $0F, $15, $10, $E8, $84, $E0, $81, $4B, $4B, $E0, $90, $24, $10, $E8, $84, $BA,
    $34, $C9, $34, $BA, $E0, $16, $81, $C9, $81, $BA, $E0, $0E, $25, $10, $E8, $84,
    $EE, $05, $E0, $96, $E0, $0D, $B9, $C4, $16, $06, $C4, $EE, $05, $E0, $0E, $9F,
    $AF, $C4, $E0, $14, $E8, $0C, $E0, $2A, $BA, $C5, $E0, $14, $06, $C5, $E0, $14,
    $9F, $AF, $C4, $E0, $0D, $73, $51, $C4, $56, $C5, $EE, $05, $74, $E6, $E8, $37
  ]
}

dataStruct RoomMapPiece028: RoomMapPieceStorage, {
  width_and_flags = $36,
  height_and_flags = $4E,
  tile_commands = [
    $00, $E8, $7F, $E0, $31, $10, $10, $EC, $91, $E0, $43, $50, $51, $51, $52, $E0,
    $13, $C1, $50, $51, $7F, $53, $53, $7E, $51, $52, $EF, $87, $E0, $09, $50, $51,
    $7F, $53, $C4, $7E, $51, $52, $E0, $0F, $60, $53, $E8, $08, $62, $E0, $2B, $C1,
    $E7, $EF, $87, $E8, $0E, $E1, $EF, $8D, $E8, $52, $17, $17, $E0, $1A, $27, $E0,
    $19, $27, $37, $E0, $17, $50, $51, $C2, $52, $E0, $15, $60, $53, $C2, $62, $E0,
    $08, $63, $63, $E0, $2C, $10, $C5, $E2, $53, $E0, $17, $50, $51, $C2, $52, $E0,
    $15, $EE, $05, $E0, $46, $A1, $C5, $E0, $14, $B0, $C5, $E0, $13, $7E, $51, $C5,
    $7F, $E0, $12, $E8, $0C, $E0, $0E, $6E, $71, $C5, $6F, $E0, $12, $62, $A1, $C5,
    $EE, $05, $E0, $0E, $B0, $C5, $E0, $0E, $E8, $52
  ]
}

dataStruct RoomMapPiece029: RoomMapPieceStorage, {
  width_and_flags = $76,
  height_and_flags = $7E,
  tile_commands = [
    $8B, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $51, $26, $00, $C6, $27, $E0, $30, $26, $00, $E8, $08, $27, $E0, $2E, $26, $00,
    $E8, $0A, $27, $E0, $2C, $26, $00, $C3, $80, $81, $81, $82, $EC, $04, $27, $E0,
    $2A, $26, $00, $C4, $20, $10, $10, $13, $EC, $85, $27, $E0, $29, $00, $C2, $20,
    $C2, $E2, $C2, $B9, $C2, $E0, $2D, $66, $C2, $55, $55, $68, $C2, $E3, $9B, $C2,
    $8A, $E0, $25, $76, $C5, $77, $77, $78, $C5, $B9, $7B, $C2, $9A, $8A, $E0, $24,
    $80, $C5, $81, $81, $82, $C5, $B9, $AA, $AA, $88, $AE, $7A, $9A, $9B, $E8, $13,
    $E0, $0F, $C6, $08, $09, $B9, $C6, $AA, $49, $49, $AE, $AA, $7A, $7B, $E8, $13,
    $E0, $16, $18, $19, $E0, $09, $C9, $AE, $CC, $AD, $EB, $82, $CB, $AD, $AD, $AA,
    $ED, $82, $C2, $E0, $15, $A4, $B0, $B4, $A7, $E7, $C1, $49, $E9, $02, $C6, $EE,
    $82, $AA, $BD, $CF, $E0, $09, $8C, $9B, $C2, $66, $C5, $25, $B1, $B5, $D6, $68,
    $E5, $AD, $EB, $05, $3A, $AA, $49, $49, $AA, $E2, $49, $49, $EB, $82, $E0, $0A,
    $8E, $7B, $C2, $E6, $34, $00, $00, $D6, $68, $AB, $E0, $08, $C6, $AD, $C1, $EA,
    $86, $E0, $09, $7D, $AA, $88, $C1, $E6, $75, $55, $C7, $E6, $C1, $AE, $AD, $AA,
    $5A, $5B, $E8, $0D, $E0, $0E, $76, $78, $A8, $E3, $55, $C5, $68, $A8, $76, $78,
    $AB, $AE, $E4, $AD, $AE, $AA, $69, $6A, $8B, $E8, $17, $7D, $88, $C2, $80, $81,
    $98, $66, $68, $A8, $6F, $77, $C2, $6F, $A8, $66, $68, $98, $81, $82, $E0, $82,
    $C3, $AD, $59, $69, $6A, $8B, $00, $C1, $DB, $EA, $02, $EB, $84, $E0, $0E, $C1,
    $AC, $76, $78, $A8, $7F, $93, $83, $C1, $7F, $A8, $76, $78, $AC, $C1, $E6, $59,
    $69, $6A, $8B, $00, $00, $D3, $EA, $04, $EB, $08, $E0, $0D, $80, $81, $98, $8F,
    $A2, $E2, $8F, $98, $81, $82, $E5, $49, $AA, $AD, $AA, $69, $6A, $8B, $00, $C9,
    $E0, $85, $E8, $11, $E7, $C2, $E5, $EC, $83, $E0, $87, $AD, $79, $8B, $E8, $1B,
    $7D, $AA, $E0, $17, $E0, $82, $E3, $00, $00, $E0, $1C, $D2, $E0, $11, $49, $CB,
    $E1, $00, $00, $E0, $9D, $D5, $AC, $9F, $E3, $9F, $E2, $AB, $AA, $C2, $49, $88,
    $E0, $81, $E2, $E0, $81, $E0, $19, $6C, $6D, $AA, $C2, $3A, $C2, $AC, $AF, $AB,
    $49, $49, $AA, $AF, $E3, $AD, $E1, $49, $AA, $E0, $85, $E8, $18, $00, $CA, $6C,
    $6D, $E3, $AD, $D1, $E9, $02, $AA, $E1, $C7, $E4, $88, $E1, $00, $E0, $17, $C1,
    $00, $C9, $6C, $6D, $AA, $AD, $AA, $AD, $C1, $EA, $82, $E7, $49, $C1, $DA, $EF,
    $82, $E0, $9A, $C2, $00, $C9, $6C, $5B, $C1, $F1, $AA, $AA, $88, $E3, $CB, $EB,
    $02, $C1, $AD, $AD, $AA, $59, $69, $6A, $E0, $81, $C1, $E0, $19, $C1, $DB, $6C,
    $6D, $E0, $81, $C1, $49, $E0, $83, $59, $F1, $5B, $F1, $E0, $82, $AA, $69, $6A,
    $8B, $E1, $E0, $9A, $C2, $00, $C1, $D9, $7D, $E0, $81, $E2, $CB, $69, $6A, $8B,
    $8B, $6C, $6D, $E1, $E0, $81, $79, $8B, $8B, $00, $CF, $E0, $15, $E0, $81, $00,
    $8B, $8B, $F1, $E3, $47, $47, $D2, $79, $EF, $83, $7D, $AE, $E0, $81, $59, $EC,
    $84, $E0, $9E, $C9, $8C, $9C, $9D, $E0, $08, $89, $F1, $00, $8C, $8D, $E0, $81,
    $59, $69, $6A, $E0, $23, $8C, $9C, $7C, $AA, $C2, $50, $51, $51, $52, $E1, $99,
    $F1, $9B, $F1, $88, $88, $69, $6A, $8B, $00, $CF, $E0, $17, $00, $E1, $8E, $7C,
    $AA, $AA, $AD, $C9, $60, $53, $53, $62, $E1, $AA, $7A, $7B, $7B, $7C, $AA, $88,
    $69, $6A, $8B, $E8, $24, $7D, $AA, $88, $C9, $AD, $AA, $70, $71, $71, $72, $E2,
    $ED, $02, $AD, $88, $69, $6A, $8B, $8B, $00, $C1, $E0, $1F, $E0, $81, $E4, $C1,
    $79, $8B, $8B, $7D, $AA, $C5, $88, $ED, $82, $E0, $A3, $E2, $AD, $AA, $C2, $AD,
    $E7, $AE, $E4, $00, $00, $E0, $25, $AA, $C4, $E0, $88, $3A, $E0, $A8, $C1, $E0,
    $81, $C1, $E0, $09, $ED, $02, $3A, $E0, $83, $E0, $22, $00, $E0, $82, $AD, $E0,
    $81, $E9, $02, $E4, $AD, $AE, $D3, $E0, $26, $8B, $E2, $AA, $AA, $AE, $AD, $AE,
    $E1, $BC, $BC, $7D, $AD, $AD, $AA, $AE, $AE, $AD, $AA, $AD, $E1, $E8, $26, $E2,
    $AD, $E0, $81, $AD, $E0, $84, $EC, $82, $ED, $02, $AA, $E2, $00, $E0, $25, $AD,
    $AD, $AE, $AA, $AD, $AE, $E3, $AE, $AA, $C1, $E1, $AA, $ED, $83, $E0, $A6, $E1,
    $C2, $E4, $AD, $AD, $AA, $AE, $AE, $ED, $85, $E0, $29, $AE, $AA, $AA, $E4, $AE,
    $AE, $AD, $AA, $C9, $ED, $83, $E0, $26, $AE, $AA, $AA, $D1, $E6, $AA, $AA, $AD,
    $AE, $ED, $84, $E0, $26, $AA, $C2, $AE, $AD, $E3, $AE, $AD, $ED, $03, $E0, $2F,
    $AA, $E4, $EC, $84, $C2, $E0, $2E, $AA, $E0, $25
  ]
}

dataStruct RoomMapPiece02A: RoomMapPieceStorage, {
  width_and_flags = $76,
  height_and_flags = $7E,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $3E, $3D, $E8, $12, $55, $C6, $EF, $87, $E8, $2A, $4C, $E7, $4D, $E0, $30, $4C,
    $4C, $77, $C6, $4D, $4D, $E0, $2E, $4C, $4C, $5C, $6C, $6B, $00, $C2, $6E, $6D,
    $6F, $4D, $4D, $E0, $2C, $4C, $4C, $5C, $7A, $7D, $7B, $E3, $7E, $7D, $7F, $6F,
    $4D, $4D, $E0, $1B, $00, $E8, $0D, $4A, $4C, $5C, $5B, $EE, $89, $6D, $6F, $4D,
    $4F, $3C, $E8, $19, $E0, $0F, $5A, $7A, $7B, $E0, $09, $7D, $7F, $5F, $E0, $2B,
    $EF, $8E, $00, $4F, $A0, $C2, $AF, $E0, $36, $B0, $C1, $85, $AE, $AF, $E0, $2A,
    $08, $C9, $0B, $E0, $0A, $B0, $AE, $A0, $E8, $13, $E0, $15, $18, $C9, $1B, $E0,
    $09, $B0, $85, $CC, $84, $E8, $82, $85, $C2, $84, $84, $B0, $EC, $82, $C2, $E0,
    $0E, $5A, $00, $89, $EF, $0B, $89, $00, $5F, $E3, $E8, $16, $E0, $0E, $C1, $B9,
    $C9, $89, $CD, $EB, $02, $EE, $02, $E3, $8A, $9B, $84, $88, $8B, $E0, $1B, $96,
    $A0, $C2, $E1, $A9, $C9, $B9, $65, $C4, $B9, $EE, $04, $E1, $8A, $88, $9B, $B0,
    $84, $9B, $B0, $C7, $84, $C1, $EA, $86, $E0, $09, $BA, $B0, $C2, $68, $68, $97,
    $66, $66, $A9, $E0, $85, $A9, $EE, $04, $E1, $88, $88, $D3, $85, $84, $B0, $9E,
    $BD, $E8, $0D, $E0, $0E, $E0, $81, $97, $68, $68, $97, $66, $C3, $EB, $03, $97,
    $E0, $82, $85, $E1, $8B, $E1, $84, $85, $B0, $9E, $9F, $3C, $E8, $0D, $E0, $11,
    $E9, $02, $E6, $EE, $04, $E0, $83, $88, $E2, $B0, $9E, $9F, $3C, $E0, $1D, $92,
    $93, $B9, $E2, $CD, $E2, $B9, $92, $93, $B0, $8A, $E4, $B0, $9E, $9F, $3C, $E0,
    $1E, $B7, $B8, $A9, $E1, $E9, $02, $C3, $EC, $83, $B7, $B8, $B0, $88, $88, $9B,
    $B0, $84, $B0, $9E, $9F, $3C, $E0, $1F, $A2, $A3, $B9, $92, $93, $B9, $E5, $EC,
    $83, $A2, $A3, $E2, $D2, $84, $BB, $3C, $E0, $20, $B2, $B3, $A9, $B7, $B8, $E0,
    $87, $EC, $82, $B2, $B3, $B0, $9A, $88, $8B, $E0, $81, $E0, $23, $A0, $A0, $B0,
    $A2, $A3, $E0, $87, $A2, $A3, $EF, $83, $B0, $9A, $88, $8B, $D9, $E0, $22, $C2,
    $B2, $B3, $E0, $81, $A0, $C2, $E0, $81, $B2, $B3, $EF, $83, $C1, $8A, $88, $84,
    $E0, $1E, $9C, $9D, $E5, $A0, $A0, $B0, $A0, $EB, $84, $EC, $83, $84, $CA, $8A,
    $88, $9B, $E0, $95, $E8, $0A, $9C, $9D, $E3, $84, $9A, $88, $84, $88, $8B, $EC,
    $83, $C4, $8A, $88, $88, $9B, $EB, $83, $E0, $1E, $3C, $9C, $9D, $B0, $84, $E1,
    $C1, $88, $84, $88, $88, $8B, $E1, $8A, $88, $88, $C3, $9B, $B0, $B0, $84, $E0,
    $21, $3C, $9C, $BD, $C1, $9D, $8E, $B0, $B0, $9A, $88, $9B, $D9, $8A, $88, $C1,
    $EB, $02, $C1, $84, $84, $D1, $9E, $9F, $E0, $1F, $C3, $9C, $9D, $84, $B0, $B0,
    $9A, $88, $88, $8B, $B0, $B0, $B0, $9E, $BD, $BD, $9D, $8E, $EB, $82, $B0, $9E,
    $9F, $3C, $E8, $24, $BA, $E0, $81, $C6, $9E, $9F, $00, $00, $9C, $9D, $E1, $E0,
    $81, $BB, $3C, $E0, $25, $B6, $E3, $BC, $BC, $D2, $BB, $EF, $03, $BA, $85, $EC,
    $87, $E0, $21, $AC, $AD, $E3, $00, $00, $D2, $A6, $E3, $B6, $EC, $02, $9E, $9F,
    $E0, $24, $AC, $AD, $B0, $C2, $00, $C2, $E1, $AE, $AF, $00, $00, $EF, $83, $9E,
    $9F, $3C, $E0, $23, $96, $B0, $C1, $84, $E7, $C1, $A0, $A0, $D2, $9E, $9F, $3C,
    $E0, $24, $BA, $88, $E1, $B0, $84, $E5, $88, $88, $8B, $B0, $84, $84, $B0, $9E,
    $9F, $3C, $E0, $27, $88, $E1, $C1, $BB, $E1, $BA, $B0, $9A, $88, $88, $8B, $ED,
    $83, $3C, $E0, $27, $84, $88, $8B, $E1, $84, $E4, $B0, $9A, $88, $85, $EE, $02,
    $E0, $29, $9A, $88, $9B, $E0, $87, $C6, $E0, $AA, $C1, $E0, $09, $ED, $03, $E0,
    $2B, $B0, $B0, $E9, $02, $E4, $84, $85, $E0, $AE, $B0, $B0, $85, $84, $85, $E1,
    $3D, $3D, $BA, $84, $84, $B0, $85, $85, $84, $B0, $84, $E0, $2B, $84, $E0, $81,
    $84, $E0, $84, $EC, $82, $ED, $02, $E0, $AA, $84, $84, $85, $B0, $84, $85, $E3,
    $85, $B0, $C1, $E1, $B0, $85, $BB, $E0, $2A, $C2, $E4, $84, $84, $B0, $85, $85,
    $ED, $83, $E0, $2B, $85, $B0, $B0, $E4, $85, $85, $84, $B0, $C9, $B0, $BB, $E0,
    $28, $85, $B0, $B0, $D1, $E6, $B0, $B0, $84, $85, $ED, $82, $E0, $28, $B0, $C2,
    $85, $84, $E3, $85, $84, $ED, $03, $E0, $2F, $B0, $E4, $EC, $84, $C2, $E0, $2E,
    $B0, $E0, $25
  ]
}

dataStruct RoomMapPiece02B: RoomMapPieceStorage, {
  width_and_flags = $02,
  height_and_flags = $02,
  tile_commands = [$82, $23, $10, $23]
}

  ; Undine cave - Iffish room room $113, map piece $02C on layer 1. 2x3 metatiles.

dataStruct MapPiece44, {
  width_and_flag = $02,
  height_and_flag = $04,
  compressed_tokens = [$6B, $6C, $63, $63, $74, $64]
}

  ; Undine cave - Iffish room room $113, map piece $02D on layer 2. 2x3 metatiles.

dataStruct MapPiece45, {
  width_and_flag = $02,
  height_and_flag = $04,
  compressed_tokens = [$00, $00, $3D, $3D, $14, $16]
}

  ; Undine cave - Iffish room, Magic Rope cave map piece $02E, layer 1. 30x30 metatiles.

dataStruct MapPiece002ERopeLayer1, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed = [$05, $E8, $7F, $E0, $1D, $4E, $08, $08, $4F, $E0, $19, $06, $0B, $0B, $07, $08, $4F,
    $E1, $4E, $08, $C1, $EB, $02, $E0, $0F, $0E, $0E, $0A, $0B, $07, $08, $08, $09, $0B, $C1, $07,
    $4F, $E0, $10, $11, $11, $0D, $0E, $0A, $0B, $0B, $0C, $0E, $C1, $01, $5F, $E0, $0E, $4E, $09,
    $14, $14, $10, $11, $0D, $0E, $0E, $0F, $11, $C1, $04, $05, $05, $E0, $0D, $06, $0C, $46, $46,
    $13, $14, $10, $11, $11, $12, $14, $C1, $E0, $11, $0F, $E1, $C1, $13, $14, $14, $15, $EB, $02,
    $07, $08, $4F, $E0, $0E, $12, $E3, $C6, $0A, $0B, $07, $4F, $E0, $0D, $15, $65, $E0, $08, $47,
    $02, $03, $0A, $04, $E0, $0C, $5E, $49, $46, $40, $CE, $40, $04, $05, $5E, $03, $E0, $0C, $4E,
    $4F, $06, $46, $E0, $88, $07, $05, $05, $5E, $5F, $E0, $0A, $4E, $09, $07, $09, $E0, $09, $0A,
    $07, $4F, $05, $E8, $0B, $5E, $02, $03, $0C, $E0, $09, $0D, $0A, $07, $4F, $E0, $0B, $C1, $5E,
    $02, $C1, $49, $E6, $10, $01, $02, $5F, $E0, $0D, $C3, $06, $E3, $40, $C9, $13, $04, $EF, $85,
    $E0, $0D, $5E, $49, $E0, $85, $46, $E0, $14, $05, $5E, $02, $C1, $76, $AD, $AE, $78, $5F, $E0,
    $14, $C3, $5E, $77, $77, $5F, $EF, $8B, $E8, $7F, $E0, $4E]
}

  ; Undine cave - Iffish room, Magic Rope cave map piece $02F, layer 2. 30x30 metatiles.

dataStruct MapPiece002FRopeLayer2, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed = [$00, $E8, $7F, $E0, $78, $3D, $3D, $E0, $1B, $14, $16, $21, $E0, $1C, $16, $32, $21,
    $E1, $23, $32, $32, $4E, $E0, $15, $C1, $32, $32, $D2, $10, $E0, $11, $23, $16, $E8, $08, $E0,
    $12, $14, $E0, $09, $01, $E0, $11, $03, $E0, $09, $EF, $84, $E8, $0E, $E0, $08, $10, $E0, $13,
    $14, $E0, $3A, $C1, $03, $E5, $16, $21, $E0, $14, $00, $E6, $10, $E0, $15, $03, $E0, $1C, $C3,
    $24, $E1, $04, $E0, $19, $E8, $7F, $E0, $5E]
}

dataStruct RoomMapPiece030: RoomMapPieceStorage, {
  width_and_flags = $02,
  height_and_flags = $04,
  tile_commands = [$6B, $6C, $63, $63, $74, $64]
}

dataStruct RoomMapPiece031: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $04,
  tile_commands = [$13, $00, $00, $23, $3D, $3D, $16, $C1]
}

dataStruct RoomMapPiece032: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  tile_commands = [
    $05, $E8, $5D, $08, $C3, $4F, $E0, $12, $08, $E8, $0C, $09, $0B, $C3, $07, $EC,
    $82, $4F, $E3, $4E, $EC, $02, $C6, $0B, $E8, $0C, $0C, $0E, $C3, $0A, $EC, $82,
    $07, $E3, $06, $EC, $02, $C6, $0E, $E8, $0C, $0F, $11, $C3, $0D, $EC, $82, $0A,
    $04, $E3, $EC, $02, $C6, $E0, $8D, $12, $14, $C3, $10, $11, $11, $62, $0D, $E4,
    $E0, $94, $6B, $C9, $15, $46, $C3, $13, $14, $71, $72, $10, $07, $08, $C1, $09,
    $E0, $89, $11, $E8, $09, $63, $C9, $33, $E4, $C1, $65, $46, $13, $0A, $0B, $C1,
    $0C, $11, $E8, $08, $14, $E8, $08, $73, $19, $75, $14, $E1, $40, $CD, $65, $35,
    $0D, $0E, $C1, $0F, $14, $E8, $08, $2B, $E8, $0B, $60, $7F, $E0, $86, $C1, $35,
    $E0, $84, $2B, $E8, $14, $60, $7F, $46, $E0, $09, $E0, $81, $6B, $E0, $81, $E0,
    $15, $33, $46, $46, $65, $CB, $40, $46, $6E, $44, $45, $10, $11, $63, $11, $12,
    $E0, $18, $C6, $35, $11, $12, $7B, $73, $19, $75, $7C, $E0, $1A, $65, $CA, $6E,
    $45, $14, $7C, $EF, $82, $E8, $17, $43, $6F, $46, $65, $40, $D3, $35, $12, $EF,
    $84, $E0, $17, $10, $33, $E0, $82, $46, $47, $02, $C2, $49, $E0, $0F, $02, $E8,
    $0B, $49, $E3, $04, $05, $C2, $5E, $EF, $84, $E8, $0A, $05, $E8, $0B, $5E, $76,
    $AD, $AE, $78, $5F, $EF, $89, $E8, $18, $5E, $02, $02, $5F, $EF, $8B, $E8, $7F,
    $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $29
  ]
}

dataStruct RoomMapPiece033: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $49, $3D, $E0, $1B, $32, $E8, $09, $16, $32, $21,
    $E0, $0F, $4D, $32, $C7, $16, $E8, $0B, $01, $E0, $0F, $14, $16, $E8, $13, $01,
    $00, $E0, $24, $10, $00, $E0, $0B, $21, $00, $3D, $00, $23, $16, $E0, $20, $23,
    $16, $32, $E8, $82, $E0, $20, $4D, $EF, $82, $E8, $17, $E0, $0A, $23, $EF, $83,
    $E8, $18, $21, $E0, $89, $03, $E0, $0F, $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $16
  ]
}

; Room 0116 native layout 34; compressed ROM ownership remains separate from 128-byte-stride WRAM
; geometry.
dataStruct UndineMapPiece34, {
  width_and_flag = $4E,
  height_and_flag = $62,
  compressed_tokens = [$00, $E8, $7F, $E0, $46, $0B, $E8, $0C, $0C, $0C, $0A, $D9, $0D, $0E, $C2,
    $0F, $EB, $86, $0B, $0B, $C5, $ED, $83, $E8, $09, $0F, $0F, $0D, $D9, $0A, $0B, $C2, $0C, $EB,
    $82, $C3, $0E, $0E, $C5, $E0, $C3, $EB, $83, $E0, $96, $12, $12, $11, $11, $E0, $85, $EB, $86,
    $11, $11, $C5, $E0, $8E, $15, $13, $14, $14, $12, $11, $C2, $12, $EB, $86, $14, $14, $C5, $ED,
    $83, $E8, $09, $12, $2B, $C2, $13, $14, $C2, $15, $EB, $86, $EF, $82, $C4, $ED, $83, $E8, $09,
    $15, $60, $24, $24, $70, $41, $24, $42, $2B, $2B, $2D, $CF, $E8, $13, $60, $24, $7F, $46, $46,
    $7E, $7F, $46, $7E, $24, $C1, $70, $E0, $1A, $33, $46, $E8, $09, $35, $E0, $1A, $43, $6F, $E0,
    $09, $7E, $70, $E0, $19, $10, $33, $E0, $09, $46, $35, $E0, $19, $7B, $43, $44, $6F, $E0, $23,
    $2B, $10, $11, $43, $44, $C1, $6F, $E3, $6E, $45, $E0, $1A, $7B, $14, $10, $11, $C1, $33, $E3,
    $35, $12, $E0, $1A, $C1, $7B, $14, $C1, $E5, $7C, $E0, $1C, $C2, $60, $7F, $46, $6E, $44, $44,
    $45, $EF, $88, $E0, $16, $60, $7F, $46, $46, $45, $11, $11, $12, $E0, $1F, $33, $46, $6E, $45,
    $12, $14, $14, $7C, $E0, $0D, $02, $E8, $0D, $49, $2B, $60, $7F, $46, $35, $12, $7C, $2B, $47,
    $EF, $85, $E8, $08, $05, $E8, $0B, $4E, $08, $09, $60, $7F, $65, $E1, $7C, $2B, $2B, $04, $EF,
    $83, $E8, $17, $5E, $03, $0C, $7F, $46, $46, $6E, $45, $2D, $1D, $E0, $1D, $4E, $09, $0F, $65,
    $E1, $35, $12, $2B, $E0, $9C, $4E, $08, $09, $0C, $12, $46, $40, $6E, $45, $7C, $1D, $2B, $47,
    $5F, $E0, $19, $06, $0B, $0C, $0F, $15, $46, $46, $35, $12, $47, $02, $02, $5F, $EF, $82, $E0,
    $17, $5E, $03, $0F, $12, $46, $46, $47, $02, $02, $5F, $EF, $85, $E8, $18, $06, $12, $15, $E1,
    $04, $EF, $89, $E0, $18, $15, $46, $40, $47, $5F, $E0, $21, $5E, $49, $46, $46, $04, $EF, $8A,
    $E8, $18, $5E, $B4, $B4, $5F, $E0, $23, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $4A]
}

; Room 0116 native layout 35; compressed ROM ownership remains separate from 128-byte-stride WRAM
; geometry.
dataStruct UndineMapPiece35, {
  width_and_flag = $4E,
  height_and_flag = $62,
  compressed_tokens = [$00, $E8, $7F, $E0, $46, $0B, $E8, $0A, $0F, $0F, $31, $0B, $31, $0B, $0F,
    $0B, $00, $EA, $03, $0B, $00, $CF, $E8, $10, $E0, $35, $31, $0B, $E0, $C2, $0D, $21, $1B, $1F,
    $E5, $1B, $E0, $85, $1B, $C6, $E0, $0E, $14, $16, $2B, $2F, $0C, $E1, $1B, $1F, $0D, $2B, $32,
    $0C, $1B, $C2, $2B, $C6, $ED, $83, $C7, $1F, $1F, $23, $16, $C3, $32, $32, $2B, $2F, $EB, $83,
    $2B, $C2, $EB, $83, $ED, $87, $C7, $2F, $16, $16, $01, $00, $00, $03, $01, $00, $03, $16, $16,
    $E8, $1C, $01, $00, $E8, $09, $03, $E0, $1A, $00, $E8, $0B, $14, $E0, $26, $03, $E0, $19, $21,
    $E0, $0B, $00, $14, $E0, $18, $10, $E0, $26, $16, $21, $02, $E0, $25, $16, $32, $21, $E0, $08,
    $23, $EF, $83, $E8, $19, $32, $32, $4E, $E5, $14, $E0, $1D, $C1, $01, $E0, $25, $01, $00, $C2,
    $02, $02, $23, $EF, $87, $E0, $16, $10, $00, $C2, $23, $32, $32, $EF, $87, $C6, $00, $E8, $0D,
    $03, $16, $01, $DA, $23, $16, $EB, $04, $E8, $1B, $01, $CB, $14, $E1, $DF, $E8, $1C, $E1, $10,
    $E0, $23, $23, $16, $E0, $25, $14, $E1, $01, $E0, $22, $23, $01, $EF, $8D, $E8, $7F, $E0, $7F,
    $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $24]
}

dataStruct RoomMapPiece036: RoomMapPieceStorage, {
  width_and_flags = $7E,
  height_and_flags = $8E,
  tile_commands = [
    $94, $E8, $0C, $4B, $EF, $0D, $E8, $2C, $4C, $EF, $8E, $E0, $0F, $4C, $E0, $1E,
    $E8, $43, $4B, $E0, $1E, $4B, $E0, $DA, $4C, $E0, $1E, $4C, $CB, $4B, $E0, $D9,
    $C3, $4B, $E0, $3E, $E0, $BB, $4C, $E0, $1E, $4C, $94, $91, $92, $E0, $BD, $A1,
    $A2, $E0, $1F, $4B, $E0, $1C, $E0, $81, $4B, $E0, $DA, $4C, $E0, $1E, $4C, $CB,
    $4B, $E0, $0F, $BC, $E8, $09, $EE, $8D, $E8, $10, $A4, $BC, $A4, $94, $EA, $02,
    $E8, $17, $90, $BC, $A4, $E2, $90, $BC, $E0, $16, $90, $E7, $90, $BC, $E0, $11,
    $90, $C3, $E5, $E8, $18, $E2, $AB, $B4, $E0, $17, $CC, $AB, $B4, $B4, $DF, $E0,
    $8E, $E4, $35, $35, $E0, $81, $D1, $ED, $84, $E8, $0A, $E0, $0A, $E0, $83, $E8,
    $1A, $3F, $3F, $95, $94, $D1, $EF, $89, $C7, $90, $C2, $E4, $35, $A4, $35, $EB,
    $85, $E0, $11, $35, $CA, $A4, $94, $91, $92, $D1, $EE, $06, $E8, $0F, $35, $C3,
    $E1, $C5, $94, $C1, $5D, $62, $E8, $09, $5C, $E5, $95, $94, $A1, $A2, $E0, $18,
    $3F, $C3, $95, $CE, $62, $C1, $63, $66, $E8, $09, $61, $62, $62, $3F, $CC, $00,
    $00, $D1, $78, $78, $EE, $06, $C6, $E6, $A4, $90, $90, $8D, $62, $00, $00, $D4,
    $63, $66, $C1, $64, $AD, $E8, $09, $60, $EF, $82, $C4, $E1, $D7, $E8, $09, $E3,
    $35, $C9, $95, $90, $5D, $63, $66, $E1, $D4, $64, $AD, $C2, $55, $52, $C7, $53,
    $EF, $03, $C4, $E1, $ED, $08, $E8, $08, $94, $C2, $35, $C9, $00, $5D, $63, $64,
    $AD, $E1, $D5, $55, $52, $C1, $56, $BC, $C7, $57, $58, $E2, $51, $52, $C2, $E1,
    $D3, $53, $E0, $11, $E0, $81, $94, $6C, $69, $AD, $55, $E1, $52, $C4, $56, $94,
    $C1, $98, $99, $C7, $9A, $57, $58, $AD, $55, $56, $94, $C2, $91, $92, $D3, $EF,
    $02, $E0, $0E, $C1, $E1, $5A, $AD, $55, $56, $A0, $94, $94, $01, $F2, $02, $03,
    $02, $00, $04, $A8, $EC, $82, $01, $02, $02, $00, $C9, $04, $94, $5A, $AD, $59,
    $90, $6C, $6D, $6C, $6D, $A1, $A2, $EA, $83, $90, $5A, $AD, $E0, $11, $5D, $5E,
    $AD, $59, $94, $E2, $21, $12, $10, $14, $D1, $10, $12, $14, $9B, $EC, $82, $F3,
    $ED, $02, $E4, $BB, $C2, $94, $94, $D3, $E0, $13, $94, $6C, $64, $E2, $C1, $BC,
    $21, $22, $20, $24, $D1, $20, $22, $24, $A4, $E1, $20, $E3, $20, $E1, $A4, $E3,
    $4B, $4C, $4B, $4C, $91, $92, $EA, $83, $E0, $14, $5A, $AD, $55, $56, $E0, $81,
    $A0, $BC, $09, $00, $00, $0F, $00, $0F, $0C, $0D, $30, $E1, $22, $22, $21, $E2,
    $22, $22, $24, $E2, $5B, $7C, $BA, $C2, $A1, $A2, $D3, $5D, $5E, $E0, $14, $59,
    $DA, $E1, $19, $E1, $1B, $00, $1F, $41, $B0, $37, $A4, $09, $00, $00, $21, $F2,
    $00, $00, $30, $E2, $60, $F1, $C2, $00, $00, $D3, $F1, $E0, $11, $4C, $E2, $90,
    $98, $F1, $94, $29, $2B, $C1, $2F, $2F, $2C, $B1, $47, $95, $19, $E1, $09, $0C,
    $0D, $30, $E1, $40, $E2, $AD, $65, $66, $C2, $E1, $D3, $67, $AD, $AD, $E0, $10,
    $BC, $E3, $A8, $93, $AA, $94, $BB, $C2, $90, $90, $BB, $A0, $94, $94, $29, $2B,
    $2B, $19, $41, $B0, $37, $2F, $2F, $2D, $95, $E2, $C4, $E1, $D7, $E0, $09, $4B,
    $4C, $E8, $83, $E7, $BA, $C7, $91, $92, $94, $BB, $BB, $29, $2C, $B1, $47, $95,
    $BB, $BB, $90, $E2, $55, $52, $C2, $E1, $D7, $52, $53, $E7, $78, $C4, $62, $5E,
    $E5, $B7, $C7, $A1, $A2, $BA, $C2, $9B, $F1, $DA, $E2, $55, $56, $90, $C1, $98,
    $99, $99, $9A, $EB, $02, $94, $C3, $5A, $E7, $66, $C5, $67, $E5, $94, $E8, $09,
    $E1, $B7, $C6, $E2, $59, $94, $E1, $94, $A8, $93, $93, $AA, $94, $C4, $BB, $BB,
    $E0, $08, $E8, $08, $E1, $9B, $00, $02, $C4, $03, $02, $00, $E1, $01, $02, $04,
    $03, $C9, $02, $00, $00, $02, $A0, $94, $DA, $BA, $A0, $94, $BA, $E1, $96, $9D,
    $E4, $BA, $C1, $E0, $08, $52, $C4, $58, $AD, $55, $56, $94, $94, $11, $F2, $C9,
    $12, $13, $C9, $ED, $82, $10, $12, $13, $10, $12, $BC, $C2, $94, $A0, $E2, $A0,
    $B9, $C9, $9B, $F1, $BB, $05, $F2, $BB, $E0, $0B, $94, $C4, $5A, $AD, $59, $94,
    $A0, $E4, $22, $C4, $A4, $BC, $11, $20, $14, $12, $20, $E4, $A4, $94, $7D, $7E,
    $8E, $94, $6C, $6D, $6C, $6D, $A0, $94, $05, $31, $26, $27, $32, $08, $BC, $E0,
    $16, $21, $E2, $0F, $00, $0F, $0C, $0D, $30, $E2, $22, $C3, $05, $F2, $E1, $5A,
    $AD, $59, $94, $BB, $C2, $94, $94, $25, $00, $1B, $1D, $BC, $28, $A4, $B9, $B9,
    $E0, $12, $C1, $21, $F2, $1F, $00, $1F, $41, $B0, $37, $A4, $94, $09, $00, $0C,
    $0F, $00, $0B, $25, $F2, $E4, $6C, $E2, $4C, $E0, $81, $19, $00, $1C, $B0, $1E,
    $40, $A4, $6C, $6D, $E0, $0D, $4C, $E2, $90, $E0, $81, $09, $00, $00, $30, $2F,
    $C1, $2C, $B1, $47, $95, $94, $19, $00, $1B, $1F, $00, $1B, $19, $1B, $1D, $40,
    $A4, $90, $E2, $BB, $C2, $BA, $E1, $29, $2F, $2C, $B1, $2E, $2D, $95, $BB, $BB,
    $E0, $91, $E2, $19, $E1, $40, $BC, $90, $BB, $90, $A0, $90, $94, $94, $29, $2F,
    $C3, $19, $41, $B0, $37, $E4, $4B, $4C, $4B, $4C, $94, $E1, $90, $90, $9B, $F1,
    $D9, $4B, $4C, $E0, $0C, $4C, $00, $E3, $F1, $29, $2B, $2B, $2D, $95, $BA, $C1,
    $A0, $BA, $E1, $BC, $BC, $E9, $83, $29, $2C, $B1, $47, $95, $E2, $5B, $5C, $BC,
    $BC, $C1, $94, $A0, $CC, $ED, $03, $E0, $0B, $35, $C1, $E3, $A1, $A2, $BC, $C1,
    $A0, $BA, $C2, $98, $9A, $94, $A0, $C6, $9B, $F1, $94, $E2, $68, $61, $62, $C3,
    $00, $00, $D6, $78, $5E, $E7, $4B, $4C, $4B, $3F, $C1, $E2, $94, $E0, $81, $E8,
    $85, $98, $99, $A7, $AA, $A0, $5D, $78, $6A, $C9, $00, $00, $D1, $6A, $78, $6A,
    $78, $5E, $AD, $AD, $65, $66, $C3, $E1, $D7, $67, $E7, $B9, $C4, $00, $6F, $00,
    $94, $E0, $81, $E8, $85, $A8, $93, $96, $9D, $5D, $63, $66, $C2, $E1, $D5, $67,
    $E1, $C5, $E1, $D7, $E8, $08, $E0, $09, $6C, $6D, $E8, $85, $9B, $F1, $5D, $63,
    $69, $AD, $C2, $E1, $D6, $51, $52, $C5, $E1, $D7, $E8, $08, $94, $C1, $35, $C1,
    $7D, $7E, $8E, $94, $BC, $C5, $BB, $94, $A0, $94, $6C, $69, $AD, $55, $52, $C1,
    $E1, $D3, $53, $E1, $59, $90, $C3, $94, $94, $A0, $C9, $EC, $84, $35, $9E, $E8,
    $08, $E2, $3F, $C1, $5A, $AD, $59, $23, $12, $F1, $12, $11, $12, $14, $4C, $E1,
    $BC, $5A, $AD, $55, $56, $94, $94, $98, $F1, $94, $A0, $C9, $00, $C2, $ED, $03,
    $94, $6C, $6D, $6C, $6D, $EE, $03, $C1, $E0, $0D, $C1, $AF, $E6, $22, $22, $F1,
    $BC, $94, $94, $E2, $59, $94, $6C, $6D, $A8, $93, $AA, $6C, $6D, $6C, $6D, $E3,
    $A8, $93, $9D, $E1, $BC, $C2, $02, $C1, $04, $04, $9E, $3F, $E0, $0E, $4C, $5A,
    $39, $59, $21, $E2, $0F, $0C, $0D, $30, $E1, $E0, $83, $E1, $BB, $BB, $9B, $F1,
    $DB, $7D, $7E, $7E, $8E, $A8, $AA, $70, $71, $23, $12, $F1, $D2, $11, $12, $14,
    $72, $72, $BB, $E8, $08, $E4, $94, $5A, $49, $E1, $F2, $1F, $41, $B0, $37, $E6,
    $6C, $BB, $8B, $94, $A0, $6C, $BB, $C1, $8B, $5A, $AD, $AD, $59, $9B, $9D, $80,
    $81, $E3, $22, $C2, $F1, $9E, $BB, $E0, $10, $3A, $38, $09, $00, $00, $30, $2F,
    $2C, $B1, $47, $95, $94, $94, $E3, $BB, $BB, $8F, $94, $94, $DB, $8F, $E3, $94,
    $A0, $75, $BC, $21, $E2, $0F, $00, $00, $0C, $0D, $30, $BD, $E0, $11, $4A, $59,
    $19, $E1, $40, $BC, $9B, $F1, $94, $94, $E0, $84, $7B, $8B, $E1, $A0, $7B, $8B,
    $7B, $8B, $5D, $5E, $E7, $F2, $1F, $E1, $41, $B0, $37, $E0, $0B, $4B, $4C, $E8,
    $83, $5A, $AD, $59, $29, $2B, $2B, $2D, $95, $94, $A0, $94, $A0, $C1, $E3, $8F,
    $C1, $E1, $D2, $BA, $63, $67, $AD, $55, $56, $E3, $09, $00, $00, $30, $2F, $C1,
    $2C, $B1, $47, $7B, $E0, $0A, $62, $C4, $5E, $AD, $5B, $DF, $EF, $09, $00, $00,
    $D2, $63, $67, $AD, $55, $56, $BC, $A0, $94, $75, $94, $19, $E1, $40, $BC, $90,
    $C1, $A0, $BC, $AE, $E0, $0A, $66, $C4, $67, $AD, $60, $DF, $EF, $09, $E1, $ED,
    $04, $55, $56, $BC, $BC, $94, $E2, $29, $2B, $2B, $2D, $95, $E3, $94, $00, $7B,
    $E0, $09, $AD, $E8, $19, $E1, $D3, $55, $56, $BC, $C1, $E0, $81, $76, $F1, $C4,
    $79, $5F, $5F, $77, $78, $8D, $78, $E0, $08, $52, $E8, $19, $E1, $D3, $56, $94,
    $A0, $C2, $94, $86, $F1, $C4, $89, $E1, $EC, $83, $E0, $08, $9E, $E8, $16, $35,
    $94, $94, $A0, $CF, $94, $EF, $82, $C1, $00, $C4, $EF, $04, $BB, $E8, $09, $E0,
    $18, $00, $94, $94, $A0, $94, $00, $9E, $6C, $6D, $E8, $87, $E5, $C1, $94, $9E,
    $6C, $E0, $0A, $E8, $17, $35, $C1, $E1, $D2, $EF, $87, $C1, $9E, $E8, $08, $BD,
    $E0, $22, $3F, $C1, $94, $94, $D2, $E0, $09, $6D, $6C, $E8, $87, $E0, $23, $C1,
    $3F, $B4, $B4, $3F, $EF, $8B, $E8, $2F, $E0, $83, $E0, $3D, $A0, $E0, $3B, $4C,
    $E3, $4B, $E0, $BC, $94, $E0, $BB, $E0, $7F, $4C, $E3, $4B, $E0, $20
  ]
}

dataStruct RoomMapPiece037: RoomMapPieceStorage, {
  width_and_flags = $7E,
  height_and_flags = $8E,
  tile_commands = [
    $5B, $5C, $E8, $87, $68, $00, $C1, $59, $EE, $88, $E8, $91, $68, $00, $C1, $59,
    $EF, $8A, $E8, $85, $6B, $6C, $E8, $87, $00, $C2, $69, $EE, $88, $E8, $91, $00,
    $C2, $69, $EF, $8A, $E8, $85, $5C, $5B, $E8, $87, $5A, $E2, $67, $EE, $88, $E8,
    $91, $5A, $E2, $67, $EF, $8A, $E8, $85, $6C, $6B, $E8, $87, $6A, $E2, $00, $EE,
    $88, $E8, $91, $6A, $E2, $00, $EF, $8A, $E8, $85, $5B, $5C, $E8, $87, $68, $E2,
    $59, $EE, $88, $E8, $91, $68, $E3, $67, $EF, $89, $E8, $85, $6B, $6C, $E8, $87,
    $00, $C2, $69, $EE, $88, $E8, $91, $00, $C4, $EF, $89, $E8, $85, $5C, $5B, $E8,
    $87, $5A, $E2, $67, $EE, $88, $E8, $91, $5A, $E3, $59, $EF, $89, $E8, $85, $6C,
    $6B, $E8, $87, $6A, $E2, $00, $EE, $88, $E8, $91, $6A, $E3, $69, $EF, $89, $E8,
    $85, $5B, $5C, $E8, $87, $68, $E2, $59, $EE, $88, $E8, $91, $68, $E2, $59, $EF,
    $8A, $E8, $85, $6B, $6C, $E8, $87, $00, $C2, $69, $EE, $88, $E8, $91, $00, $C2,
    $69, $EF, $8A, $E8, $85, $5C, $5B, $E8, $87, $5A, $E2, $67, $EE, $88, $E8, $91,
    $5A, $E2, $67, $EF, $8A, $E8, $85, $6C, $6B, $E8, $87, $6A, $E2, $00, $EE, $88,
    $E8, $91, $6A, $E2, $00, $EF, $8A, $E8, $85, $5B, $5C, $E8, $87, $68, $E2, $59,
    $EE, $88, $E8, $91, $68, $E3, $67, $EF, $89, $E8, $85, $6B, $6C, $E8, $87, $00,
    $C2, $69, $EE, $88, $E8, $91, $00, $A7, $C9, $A7, $00, $EF, $89, $E8, $85, $8C,
    $E8, $08, $8D, $E2, $8B, $EF, $09, $E8, $0F, $8D, $00, $A6, $C9, $A6, $00, $8B,
    $EF, $87, $C6, $7F, $C7, $00, $8F, $CA, $8E, $00, $EF, $88, $E8, $0E, $00, $8F,
    $E5, $8E, $00, $EF, $85, $E8, $0C, $00, $C3, $E5, $E8, $18, $E0, $1C, $8F, $79,
    $78, $F1, $E2, $77, $F1, $E8, $92, $8E, $E5, $C4, $ED, $84, $E8, $0A, $E6, $89,
    $88, $F1, $A7, $00, $A7, $87, $F1, $E8, $92, $77, $F1, $78, $79, $7A, $E5, $ED,
    $84, $E8, $8A, $E1, $00, $C2, $8F, $7D, $7C, $F1, $E0, $82, $7B, $F1, $7C, $7D,
    $00, $E9, $82, $E8, $88, $7B, $F2, $87, $88, $00, $88, $F1, $DD, $87, $88, $89,
    $00, $89, $88, $89, $E8, $88, $E0, $84, $7F, $8F, $00, $E8, $1A, $56, $7B, $7C,
    $00, $7C, $F1, $DD, $7B, $7C, $7D, $00, $7D, $7C, $7D, $E8, $88, $77, $78, $E8,
    $82, $77, $78, $E0, $0F, $92, $A2, $E8, $09, $95, $EF, $82, $C4, $70, $71, $D7,
    $E8, $09, $87, $88, $E8, $82, $87, $88, $E4, $70, $71, $D4, $92, $A2, $C1, $9F,
    $E8, $0A, $94, $EF, $82, $C4, $80, $81, $D7, $E8, $09, $7B, $7C, $7C, $7B, $7C,
    $7B, $7C, $E2, $92, $A2, $80, $81, $D4, $9F, $C3, $9A, $A3, $C7, $99, $9F, $BE,
    $BB, $BB, $BF, $9F, $C2, $E1, $D4, $EF, $02, $E8, $09, $5A, $59, $E8, $82, $00,
    $00, $BA, $00, $92, $93, $9F, $E1, $D5, $9A, $A3, $C1, $9B, $66, $56, $E8, $86,
    $98, $99, $9F, $BB, $BF, $9A, $A3, $C2, $82, $83, $D3, $99, $9F, $BE, $E0, $0A,
    $6A, $69, $E8, $82, $66, $56, $00, $AE, $93, $9F, $9A, $82, $83, $A3, $C4, $9B,
    $00, $08, $CF, $EC, $03, $98, $99, $BB, $9A, $9B, $59, $5A, $59, $5A, $00, $00,
    $EA, $83, $98, $99, $9F, $E0, $0A, $5B, $5C, $E8, $82, $5A, $66, $00, $A0, $9F,
    $9A, $9B, $00, $E8, $08, $18, $EC, $0C, $A0, $9F, $A1, $00, $69, $6A, $69, $6A,
    $E1, $EA, $84, $A0, $9F, $BE, $E0, $09, $6B, $6C, $E8, $82, $6A, $E1, $AD, $9F,
    $A1, $DF, $E8, $10, $E3, $67, $68, $67, $68, $E1, $EA, $84, $E1, $9F, $E0, $09,
    $5C, $5B, $E8, $83, $5A, $AE, $9F, $E4, $64, $E0, $18, $EF, $0C, $9F, $BE, $E0,
    $08, $6C, $6B, $E8, $83, $6A, $A0, $9F, $9A, $9B, $E4, $5E, $5F, $00, $5D, $E0,
    $11, $AC, $E0, $0B, $AD, $E2, $BE, $E7, $5B, $5C, $E8, $83, $68, $E1, $A1, $00,
    $E4, $6E, $6F, $00, $6D, $CD, $5E, $5F, $EA, $87, $A0, $BD, $94, $95, $E3, $70,
    $71, $D3, $92, $93, $9F, $BC, $BB, $C1, $BD, $9F, $C4, $6B, $6C, $E8, $83, $00,
    $E6, $00, $50, $51, $50, $51, $00, $00, $58, $CB, $6E, $6F, $EA, $87, $A0, $BB,
    $BD, $94, $A2, $C2, $80, $81, $D3, $93, $BC, $BB, $C4, $BD, $E4, $67, $68, $E8,
    $83, $56, $E7, $60, $61, $60, $61, $E1, $03, $CB, $50, $51, $D4, $EB, $02, $E1,
    $BB, $9F, $C3, $E1, $D3, $BC, $BB, $BB, $C5, $BD, $E3, $00, $C4, $66, $E7, $E8,
    $0A, $60, $61, $EB, $07, $E1, $BF, $9A, $A3, $C2, $82, $83, $D7, $A3, $99, $9F,
    $C6, $E5, $00, $AD, $E0, $11, $E8, $09, $A0, $BF, $9A, $9B, $ED, $87, $F1, $D2,
    $50, $51, $A0, $E7, $A2, $C5, $9F, $9F, $E2, $08, $CF, $EC, $08, $E6, $9F, $A1,
    $DF, $10, $F2, $E1, $60, $61, $E0, $08, $E8, $08, $E2, $18, $CF, $EC, $08, $00,
    $0B, $0C, $D2, $74, $F1, $DE, $10, $20, $F2, $13, $EC, $02, $E0, $08, $A3, $C4,
    $99, $9F, $9A, $9B, $E1, $E8, $11, $2B, $0D, $0E, $2C, $E1, $84, $F1, $00, $59,
    $5A, $59, $5A, $E1, $20, $21, $D1, $22, $23, $E0, $0B, $59, $5A, $E8, $83, $A0,
    $9F, $A1, $00, $E0, $0C, $64, $CD, $0D, $0D, $1B, $1B, $E1, $AB, $9C, $AA, $00,
    $69, $6A, $69, $6A, $E1, $1C, $CB, $1B, $55, $E0, $0A, $69, $6A, $E8, $83, $E0,
    $09, $73, $5D, $E0, $0B, $C5, $A0, $9F, $A1, $59, $5C, $5B, $5C, $68, $ED, $02,
    $3E, $A8, $00, $57, $C9, $59, $5A, $E0, $08, $5C, $5B, $E8, $82, $68, $E0, $0A,
    $6D, $D6, $5D, $E9, $04, $E7, $69, $6C, $6B, $6C, $ED, $03, $6D, $CC, $69, $6A,
    $E0, $08, $6C, $6B, $E8, $82, $00, $E6, $5E, $5F, $E1, $00, $0F, $CD, $6D, $E9,
    $04, $A8, $2E, $E5, $67, $68, $67, $68, $E3, $C5, $67, $68, $E2, $BB, $C4, $5B,
    $5C, $5B, $5C, $68, $A7, $E6, $6E, $6F, $00, $55, $00, $03, $CF, $C4, $2F, $E5,
    $EF, $88, $C6, $E0, $08, $6B, $6C, $6B, $6C, $00, $A6, $E6, $E8, $0A, $54, $54,
    $E9, $85, $C3, $E1, $AC, $00, $56, $66, $56, $66, $E6, $ED, $03, $E0, $08, $67,
    $68, $67, $00, $C1, $E5, $66, $C1, $E0, $08, $E8, $0B, $E1, $94, $95, $E0, $84,
    $70, $71, $D7, $AD, $9F, $BC, $E5, $EF, $05, $E0, $91, $C3, $70, $70, $D5, $AD,
    $9F, $BD, $94, $A2, $C3, $80, $81, $D7, $93, $BC, $BB, $E0, $0B, $74, $F1, $00,
    $59, $5A, $E8, $85, $E4, $92, $A2, $C2, $80, $81, $D5, $93, $BC, $BB, $BD, $9F,
    $C3, $E1, $D7, $BC, $BB, $E0, $0C, $84, $F1, $08, $69, $6A, $E8, $85, $E3, $92,
    $93, $9F, $C2, $E1, $D2, $BE, $BB, $BB, $BD, $9A, $A3, $C5, $82, $83, $D7, $E8,
    $08, $59, $5A, $E8, $83, $AB, $9C, $AA, $18, $A9, $C5, $68, $E2, $AE, $93, $9F,
    $9A, $A3, $C1, $82, $83, $D3, $99, $9F, $9F, $A1, $00, $C3, $59, $5A, $59, $5A,
    $EC, $04, $ED, $05, $E8, $85, $69, $6A, $E8, $83, $A0, $9F, $A1, $00, $E8, $09,
    $56, $A0, $9F, $9A, $9B, $59, $5A, $EC, $82, $59, $5A, $59, $5A, $74, $75, $75,
    $76, $E3, $08, $69, $6A, $69, $6A, $16, $72, $65, $C9, $65, $00, $ED, $03, $E8,
    $85, $5C, $5B, $E8, $82, $68, $E0, $0A, $55, $C9, $66, $EF, $03, $69, $6A, $D2,
    $69, $6A, $69, $6A, $84, $85, $85, $86, $E3, $18, $A9, $C2, $E0, $85, $59, $5C,
    $5B, $E8, $87, $6C, $6B, $E8, $82, $00, $A0, $9D, $E0, $0B, $E0, $82, $A1, $59,
    $5C, $68, $E1, $59, $5C, $5B, $5C, $68, $AB, $9C, $9C, $AA, $E3, $E8, $0A, $69,
    $6C, $6B, $E8, $87, $5B, $5C, $E8, $82, $5A, $A0, $00, $E0, $8F, $69, $6C, $ED,
    $82, $69, $6C, $6B, $6C, $00, $A0, $9F, $9F, $A1, $E0, $0D, $59, $5C, $5B, $E8,
    $88, $6B, $6C, $E8, $82, $6A, $E1, $AA, $00, $5E, $5F, $D7, $E0, $83, $67, $68,
    $72, $E1, $67, $68, $67, $68, $27, $E6, $64, $CC, $5E, $5F, $D2, $69, $6C, $6B,
    $E8, $88, $67, $68, $E8, $83, $A0, $A2, $E0, $81, $6E, $6F, $00, $55, $CD, $E0,
    $83, $00, $00, $E2, $C4, $AD, $E0, $0B, $6E, $6F, $D2, $67, $5B, $5C, $E8, $88,
    $EF, $02, $C2, $A0, $9F, $E1, $E8, $09, $E0, $83, $26, $72, $27, $E1, $EA, $03,
    $92, $93, $9F, $9A, $9B, $E4, $5E, $5F, $D7, $6B, $6C, $E8, $88, $E5, $AD, $9F,
    $AC, $E0, $0A, $EF, $06, $70, $71, $D2, $92, $93, $9F, $9A, $9B, $56, $E2, $C1,
    $6E, $6F, $00, $55, $CB, $64, $65, $67, $5B, $5C, $E8, $87, $A2, $C4, $9F, $C1,
    $DF, $EF, $09, $80, $81, $D2, $93, $9F, $9A, $9B, $56, $66, $E4, $E8, $08, $26,
    $00, $6B, $6C, $E8, $87, $9F, $E8, $19, $E1, $D3, $9A, $9B, $56, $66, $E0, $85,
    $C5, $3F, $3F, $D1, $59, $5C, $5B, $E8, $87, $A3, $E8, $19, $82, $83, $D3, $9B,
    $00, $E8, $0D, $4F, $4F, $D1, $69, $6C, $6B, $E8, $87, $59, $5A, $E8, $95, $A7,
    $00, $C5, $EF, $87, $59, $5A, $65, $72, $C2, $17, $00, $C2, $59, $5C, $5B, $E8,
    $88, $69, $6A, $E8, $95, $A7, $17, $E3, $16, $00, $EF, $87, $69, $6A, $72, $C1,
    $65, $E9, $02, $17, $E1, $69, $6C, $6B, $E8, $88, $5C, $5B, $E8, $95, $5A, $00,
    $A7, $C9, $A7, $00, $59, $EF, $87, $5C, $5B, $5A, $59, $E8, $87, $EF, $85, $E8,
    $85, $6C, $6B, $E8, $95, $6A, $E5, $69, $EF, $87, $6C, $6B, $6A, $69, $E8, $87,
    $EF, $85, $E8, $85, $5B, $5C, $E8, $96, $5A, $E3, $59, $EF, $89, $E8, $96, $6B,
    $6C, $E8, $96, $6A, $E3, $69, $EF, $89, $E8, $96, $5C, $5B, $E8, $96, $68, $E3,
    $67, $EF, $89, $E8, $96, $6C, $6B, $E8, $96, $00, $E3, $00, $EF, $89, $E8, $96,
    $5B, $5C, $E8, $96, $5A, $E3, $59, $EF, $89, $E8, $96, $6B, $6C, $E8, $96, $6A,
    $E3, $69, $EF, $89, $E8, $96, $5C, $5B, $E8, $96, $68, $E3, $67, $EF, $89, $E8,
    $96, $6C, $6B, $E8, $96, $00, $E3, $00, $EF, $89, $E8, $96
  ]
}

dataStruct RoomMapPiece038: RoomMapPieceStorage, {
  width_and_flags = $6E,
  height_and_flags = $2E,
  tile_commands = [
    $00, $E8, $7F, $E0, $32, $06, $38, $39, $06, $E3, $32, $33, $00, $38, $39, $E0,
    $0A, $06, $C9, $EF, $87, $ED, $02, $E0, $10, $05, $16, $48, $49, $16, $E3, $42,
    $32, $33, $48, $49, $0C, $05, $E0, $08, $16, $1C, $05, $48, $49, $ED, $06, $0C,
    $E0, $10, $19, $15, $D7, $52, $42, $43, $DA, $EF, $08, $00, $26, $27, $15, $26,
    $27, $E5, $20, $33, $E0, $10, $04, $CA, $3A, $2A, $D3, $62, $52, $53, $DB, $3A,
    $CF, $36, $37, $E9, $03, $06, $CB, $30, $32, $22, $E0, $0F, $E8, $0A, $62, $63,
    $EF, $0C, $46, $47, $E9, $03, $16, $CB, $40, $42, $32, $E0, $0D, $02, $CA, $03,
    $EF, $8A, $E0, $0B, $56, $57, $E9, $03, $C4, $50, $51, $51, $E0, $8F, $19, $0B,
    $EF, $8D, $E8, $26, $08, $09, $D5, $1C, $07, $E0, $2D, $E8, $21, $02, $08, $09,
    $19, $03, $E0, $32, $00, $0B, $25, $E0, $B4, $C1, $35, $0B, $E0, $35, $E8, $1A,
    $70, $72, $72, $71, $E0, $33, $00, $75, $75, $E0, $B4, $E0, $38, $E8, $7F, $E0,
    $7F, $E0, $3E
  ]
}

dataStruct RoomMapPiece039: RoomMapPieceStorage, {
  width_and_flags = $6E,
  height_and_flags = $2E,
  tile_commands = [
    $01, $E8, $73, $57, $58, $E8, $08, $59, $EE, $8A, $ED, $82, $C3, $EF, $86, $EE,
    $82, $EC, $84, $EB, $82, $C7, $67, $56, $50, $C4, $54, $55, $50, $69, $EE, $85,
    $EC, $82, $50, $33, $ED, $82, $C3, $EF, $85, $EE, $83, $EC, $83, $EB, $83, $E0,
    $08, $05, $F2, $60, $C1, $64, $65, $60, $E3, $4F, $5E, $EC, $83, $60, $41, $E7,
    $66, $60, $60, $64, $65, $EE, $83, $EC, $83, $EB, $83, $E0, $08, $15, $F2, $12,
    $12, $70, $C2, $E3, $5F, $4F, $5E, $EC, $82, $12, $43, $E7, $76, $70, $12, $C9,
    $43, $6A, $58, $58, $6B, $76, $70, $70, $43, $E0, $0B, $23, $24, $23, $24, $22,
    $22, $BA, $BA, $B9, $B8, $E3, $83, $5F, $4E, $BA, $BA, $BA, $22, $ED, $83, $E4,
    $AF, $AF, $22, $C9, $A4, $32, $54, $55, $33, $AA, $3B, $3C, $50, $E0, $0B, $AA,
    $B7, $C1, $2B, $BA, $C2, $BC, $E4, $B9, $21, $ED, $87, $E6, $A4, $E2, $40, $64,
    $65, $41, $A3, $B9, $4F, $5E, $E0, $0C, $B5, $B5, $0D, $F1, $B5, $E2, $6A, $58,
    $58, $6B, $86, $BA, $BA, $E0, $12, $42, $70, $70, $43, $E1, $B9, $B8, $E0, $0C,
    $BA, $29, $1D, $F1, $2A, $E1, $99, $32, $50, $50, $33, $E0, $0F, $AA, $EF, $85,
    $C5, $BC, $E0, $0D, $BA, $2D, $F1, $DA, $99, $40, $60, $60, $41, $AA, $B7, $C4,
    $99, $E0, $08, $B5, $E8, $08, $BA, $B5, $E0, $0F, $3D, $F1, $E3, $42, $70, $70,
    $43, $A9, $E0, $0F, $E0, $85, $B5, $0D, $F1, $B5, $BA, $99, $E0, $0E, $C5, $99,
    $A1, $C2, $99, $E0, $95, $29, $1D, $F1, $2A, $B5, $E0, $16, $B6, $C2, $E0, $10,
    $E0, $85, $BA, $2D, $F1, $D9, $E0, $0D, $B7, $C6, $E0, $1C, $3D, $F1, $E0, $0D,
    $77, $78, $E8, $08, $5B, $99, $99, $5A, $ED, $87, $79, $E5, $77, $EF, $87, $C5,
    $79, $E0, $09, $E8, $0B, $E1, $EF, $8D, $E8, $27, $BF, $BF, $E0, $35, $E8, $7F,
    $E0, $7F, $E0, $3E
  ]
}

dataStruct RoomMapPiece03A: RoomMapPieceStorage, {
  width_and_flags = $9E,
  height_and_flags = $B6,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $0C, $06, $C2, $E0, $4A, $05,
    $16, $C2, $E0, $4A, $15, $CF, $06, $38, $39, $06, $E0, $3B, $0A, $CE, $1B, $CA,
    $3A, $CA, $16, $48, $49, $16, $E0, $3A, $18, $1A, $19, $DD, $04, $CF, $E8, $3F,
    $18, $EF, $0D, $2A, $E0, $3F, $C4, $02, $24, $00, $19, $03, $D2, $07, $E0, $46,
    $00, $34, $00, $0B, $CB, $0C, $CF, $E8, $40, $08, $09, $EF, $8D, $E0, $35, $2A,
    $C1, $DE, $01, $CF, $E8, $4D, $70, $72, $72, $71, $E0, $4B, $00, $75, $75, $E0,
    $CC, $E0, $50, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $59, $05,
    $CC, $06, $E0, $48, $15, $CC, $16, $E0, $48, $E8, $4F, $25, $CC, $24, $2A, $E0,
    $47, $35, $CC, $34, $E0, $C8, $E8, $7F, $E0, $7F, $E0, $43, $70, $72, $72, $71,
    $E0, $CC, $75, $75, $E0, $CC, $E0, $50, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F,
    $E0, $4C, $38, $39, $E0, $4B, $05, $00, $48, $49, $E0, $0F, $38, $39, $00, $06,
    $E8, $82, $C6, $81, $82, $E0, $22, $06, $E8, $82, $C4, $15, $CE, $EF, $06, $C4,
    $48, $49, $00, $16, $05, $16, $DE, $90, $A1, $A1, $93, $E0, $21, $16, $05, $16,
    $EF, $8C, $00, $EF, $02, $05, $CE, $26, $27, $19, $26, $27, $15, $EE, $06, $00,
    $A0, $B6, $B7, $A3, $E0, $20, $26, $27, $15, $26, $27, $E0, $0C, $C2, $15, $CE,
    $36, $37, $E9, $03, $C7, $B0, $B4, $B5, $B3, $E0, $20, $36, $37, $E9, $03, $E8,
    $16, $46, $47, $E9, $03, $E8, $2C, $46, $47, $E9, $03, $1C, $C9, $02, $08, $09,
    $03, $E2, $07, $CB, $58, $CE, $56, $57, $E9, $03, $E0, $2C, $56, $57, $E9, $03,
    $C3, $19, $0B, $E0, $90, $E8, $3C, $58, $59, $E0, $1C, $0C, $E0, $2F, $E8, $14,
    $02, $00, $0B, $03, $E0, $B6, $C6, $70, $72, $72, $71, $E0, $8A, $19, $ED, $8A,
    $E0, $B5, $75, $75, $EE, $8B, $58, $59, $E0, $4D, $E8, $56, $70, $72, $72, $71,
    $E0, $4B, $00, $75, $75, $E0, $CC, $E0, $50, $E8, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $12, $06, $E0, $10, $06, $C9, $38, $39, $EA, $02, $C1, $17, $E8, $82,
    $E0, $28, $28, $29, $D4, $16, $05, $E0, $0F, $16, $C9, $48, $49, $EA, $02, $C2,
    $07, $E0, $AB, $0D, $0E, $EA, $04, $15, $E0, $0F, $E8, $09, $26, $27, $E0, $2A,
    $2A, $1D, $1E, $00, $07, $00, $EA, $02, $E0, $13, $3A, $2A, $06, $D9, $06, $36,
    $37, $E0, $AB, $C2, $0C, $EF, $8E, $E0, $8A, $16, $E9, $02, $46, $47, $E0, $2E,
    $E8, $1E, $56, $57, $E0, $2A, $05, $24, $D4, $25, $05, $E0, $19, $E8, $2C, $15,
    $34, $D4, $35, $15, $E0, $46, $E8, $18, $80, $C9, $83, $E0, $4B, $90, $F2, $E2,
    $02, $08, $09, $00, $03, $E0, $2A, $0D, $0E, $E0, $16, $A0, $F2, $E0, $83, $05,
    $19, $0B, $E0, $AB, $1D, $1E, $D3, $2A, $C1, $E0, $0F, $B0, $F2, $E3, $15, $CF,
    $E8, $27, $70, $72, $72, $71, $E0, $92, $73, $C2, $EB, $86, $E0, $2D, $00, $75,
    $75, $EF, $8D, $E8, $3F, $E0, $4F, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $52
  ]
}

dataStruct RoomMapPiece03B: RoomMapPieceStorage, {
  width_and_flags = $9E,
  height_and_flags = $B6,
  tile_commands = [
    $01, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $38, $57, $58, $C6, $59, $E0, $45, $67,
    $56, $50, $33, $74, $75, $54, $55, $33, $69, $E0, $3E, $57, $58, $C2, $59, $E1,
    $03, $04, $41, $84, $85, $64, $65, $41, $E1, $57, $58, $58, $C1, $59, $E0, $37,
    $67, $AD, $AE, $50, $33, $69, $E1, $13, $14, $43, $70, $C2, $43, $ED, $02, $56,
    $54, $55, $33, $69, $01, $E0, $37, $7C, $7D, $60, $41, $E2, $23, $24, $22, $B9,
    $BC, $C1, $B9, $E2, $66, $64, $65, $41, $E0, $39, $09, $0A, $12, $0D, $6A, $58,
    $6B, $AA, $B5, $C4, $BC, $ED, $02, $76, $70, $70, $43, $E0, $39, $19, $1A, $22,
    $1D, $32, $35, $33, $E2, $2B, $E3, $32, $50, $33, $83, $BC, $C1, $E0, $39, $B6,
    $A1, $A1, $2D, $40, $45, $41, $AA, $B7, $0D, $F1, $E2, $40, $60, $41, $E2, $99,
    $E0, $3C, $3D, $42, $70, $43, $A9, $29, $1D, $F1, $2A, $BA, $BC, $ED, $03, $E0,
    $3F, $99, $C2, $BC, $BA, $2D, $F1, $D9, $BC, $C5, $E0, $3A, $83, $B8, $B8, $E3,
    $99, $B5, $3D, $F1, $D9, $99, $E2, $DB, $E0, $38, $77, $78, $C4, $5B, $99, $BA,
    $BA, $28, $CA, $99, $5A, $ED, $02, $EA, $02, $79, $E0, $37, $4A, $68, $C4, $8B,
    $AA, $E1, $C3, $99, $8A, $68, $68, $D9, $D1, $4B, $E0, $40, $B5, $C4, $E3, $7F,
    $7F, $E0, $3A, $C6, $77, $78, $C6, $79, $EF, $85, $E8, $3F, $4A, $68, $C6, $4B,
    $E0, $7F, $E8, $7F, $E0, $7F, $E0, $69, $57, $58, $C4, $59, $E0, $47, $67, $56,
    $50, $50, $32, $50, $33, $6A, $58, $58, $59, $E0, $45, $66, $60, $05, $F2, $32,
    $50, $33, $69, $E0, $45, $76, $12, $15, $F2, $40, $60, $41, $E0, $46, $90, $22,
    $F1, $23, $24, $42, $70, $43, $E0, $47, $91, $C5, $92, $E0, $46, $0B, $C7, $E0,
    $46, $3D, $3E, $C5, $3F, $E0, $46, $BC, $BA, $C5, $BC, $E0, $47, $B5, $C5, $E0,
    $47, $99, $B7, $C5, $99, $E0, $45, $77, $78, $C4, $99, $99, $78, $79, $E0, $44,
    $C6, $E1, $EF, $8D, $E0, $3F, $7F, $7F, $E0, $4D, $E8, $7F, $E0, $7F, $E0, $7F,
    $E0, $77, $57, $58, $C5, $59, $E0, $46, $67, $56, $50, $C1, $54, $55, $33, $69,
    $E0, $0B, $57, $58, $E8, $08, $59, $E0, $26, $57, $58, $C3, $59, $E1, $03, $04,
    $60, $60, $64, $65, $41, $E1, $57, $EF, $82, $58, $59, $E4, $67, $32, $54, $55,
    $50, $C4, $33, $69, $E1, $57, $58, $C2, $59, $E0, $1E, $67, $32, $50, $C1, $33,
    $69, $E1, $13, $14, $12, $70, $C1, $43, $EC, $82, $32, $54, $55, $33, $69, $01,
    $E4, $40, $64, $65, $60, $C1, $05, $F2, $E2, $67, $66, $4C, $4C, $66, $EB, $82,
    $E0, $1D, $40, $60, $C1, $41, $E2, $23, $24, $22, $BA, $C1, $BC, $E2, $40, $64,
    $65, $41, $E6, $42, $70, $12, $C9, $12, $15, $F2, $E3, $76, $E1, $76, $E0, $20,
    $42, $70, $12, $70, $43, $6A, $58, $6B, $AA, $BA, $C3, $BC, $EC, $82, $42, $70,
    $70, $0D, $E6, $AF, $AF, $22, $E9, $02, $25, $27, $23, $24, $E3, $83, $5C, $5C,
    $B8, $E0, $20, $AF, $AF, $22, $C9, $32, $50, $33, $E6, $EC, $82, $86, $BC, $BC,
    $1D, $E0, $08, $A4, $E9, $02, $BA, $C1, $99, $E3, $86, $BC, $C1, $E0, $22, $86,
    $C9, $40, $60, $41, $AA, $B7, $0D, $0F, $D1, $99, $EC, $82, $E2, $3D, $E0, $0F,
    $9B, $6A, $58, $58, $6B, $E0, $29, $42, $70, $43, $A9, $29, $1D, $1F, $2A, $BA,
    $99, $EC, $83, $E1, $BC, $E6, $AA, $BA, $C6, $99, $32, $35, $50, $33, $AA, $99,
    $C1, $E0, $20, $AA, $99, $C2, $A1, $C1, $BC, $BA, $3D, $3E, $D1, $EC, $84, $E0,
    $0A, $B7, $C6, $9B, $40, $45, $60, $41, $E0, $29, $B6, $C1, $E1, $C3, $EC, $83,
    $DB, $E0, $09, $0D, $0F, $D3, $99, $42, $70, $70, $43, $A9, $E0, $22, $77, $78,
    $C5, $5B, $AA, $E5, $5A, $78, $78, $D9, $D1, $79, $E6, $BA, $29, $1D, $1F, $2A,
    $BA, $C1, $BC, $C6, $9B, $E0, $1F, $C7, $8B, $AA, $B7, $C3, $99, $8A, $01, $01,
    $D9, $D7, $E2, $BA, $3D, $3F, $D3, $E7, $E0, $A0, $E0, $12, $7F, $7F, $E0, $0B,
    $C5, $99, $C6, $E0, $A8, $77, $78, $C5, $79, $EF, $86, $C4, $77, $78, $78, $E8,
    $08, $E1, $D4, $79, $E0, $26, $E8, $20, $E1, $EF, $8D, $E0, $3F, $BF, $BF, $E0,
    $4D, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $3A, $57, $58, $C1, $59, $EA, $86, $E0,
    $0C, $57, $58, $C4, $59, $EC, $86, $EB, $82, $E0, $24, $67, $38, $39, $33, $69,
    $01, $67, $32, $38, $39, $69, $01, $E0, $0C, $67, $56, $50, $50, $54, $55, $33,
    $69, $EC, $85, $EB, $83, $E0, $25, $48, $49, $41, $6A, $58, $6B, $40, $48, $49,
    $E0, $0F, $03, $04, $60, $64, $65, $41, $E3, $66, $60, $60, $EB, $83, $E0, $25,
    $70, $70, $43, $32, $50, $33, $42, $70, $70, $E0, $0F, $13, $14, $70, $C1, $43,
    $6A, $58, $58, $6B, $76, $EB, $82, $E0, $28, $83, $B8, $B8, $40, $60, $41, $86,
    $BC, $BC, $E0, $0F, $23, $24, $99, $99, $AF, $B8, $32, $54, $55, $33, $AF, $AF,
    $AA, $99, $E0, $2B, $42, $70, $43, $E0, $12, $AA, $99, $C2, $BC, $40, $64, $65,
    $41, $E0, $2C, $95, $94, $C5, $96, $E0, $15, $42, $70, $70, $43, $E1, $A9, $E0,
    $29, $90, $91, $C5, $92, $E0, $13, $BA, $C7, $E0, $29, $0B, $C7, $E0, $13, $B5,
    $C7, $E0, $29, $3D, $3E, $C5, $3F, $E0, $46, $BA, $C7, $E0, $0F, $83, $5C, $5C,
    $B8, $B7, $C2, $0D, $F1, $D9, $E0, $29, $B5, $C7, $E0, $10, $4C, $4C, $B8, $BA,
    $C1, $29, $1D, $F1, $2A, $BA, $E0, $29, $B9, $B9, $B7, $C2, $B9, $B9, $B9, $E0,
    $16, $BA, $E2, $D9, $E0, $28, $77, $78, $C1, $99, $99, $D3, $79, $E0, $0D, $77,
    $83, $B8, $C1, $78, $C2, $B9, $C1, $DA, $79, $E0, $26, $C3, $E1, $EF, $8D, $E8,
    $3F, $7F, $7F, $E0, $4D, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $52
  ]
}

dataStruct RoomMapPiece03C: RoomMapPieceStorage, {
  width_and_flags = $5E,
  height_and_flags = $6E,
  tile_commands = [
    $52, $51, $E8, $84, $4C, $AE, $4D, $0D, $E8, $1A, $4F, $AF, $99, $C6, $43, $44,
    $E8, $84, $99, $99, $E0, $1D, $99, $C7, $51, $52, $E8, $84, $E0, $28, $44, $43,
    $E8, $85, $E0, $27, $52, $51, $E8, $85, $E0, $27, $43, $44, $E8, $85, $E0, $27,
    $51, $52, $E8, $85, $4C, $E0, $26, $44, $43, $E8, $85, $99, $7A, $E1, $3D, $3E,
    $E8, $0C, $3F, $E3, $3D, $EC, $83, $87, $6A, $E0, $08, $52, $51, $E8, $85, $99,
    $9B, $5E, $5E, $4D, $E0, $8D, $4F, $CB, $5D, $6F, $6D, $5E, $5E, $9C, $9C, $E0,
    $08, $43, $44, $E8, $85, $99, $33, $09, $0C, $E0, $13, $0A, $4D, $4F, $0B, $0B,
    $34, $34, $E0, $08, $51, $52, $E8, $85, $4C, $E0, $12, $5E, $C2, $E0, $0F, $44,
    $43, $E8, $84, $99, $99, $E0, $12, $09, $0B, $C1, $E0, $0F, $52, $51, $E8, $84,
    $4C, $99, $AE, $19, $E0, $14, $3D, $7B, $7C, $3E, $3E, $34, $AF, $E0, $08, $43,
    $44, $E8, $84, $ED, $84, $5D, $5E, $C5, $6F, $E0, $0A, $5D, $EF, $82, $5E, $9C,
    $99, $E0, $08, $51, $52, $E8, $84, $E4, $5A, $C6, $4D, $E6, $93, $48, $99, $00,
    $0A, $B8, $0B, $B8, $0B, $34, $E0, $09, $44, $43, $E8, $85, $E1, $00, $99, $0A,
    $0B, $C4, $0C, $E0, $08, $A1, $99, $99, $0A, $B9, $0B, $B9, $0B, $E2, $9F, $CE,
    $52, $51, $E8, $85, $99, $9F, $C9, $3B, $1B, $C4, $1C, $E7, $A1, $E2, $1A, $1B,
    $1B, $3C, $E0, $8B, $43, $44, $E8, $85, $ED, $02, $00, $4D, $80, $C5, $E7, $EF,
    $06, $4F, $E2, $00, $CF, $51, $52, $E8, $85, $4C, $99, $3E, $3E, $8F, $E7, $6D,
    $5E, $C2, $6F, $E7, $8D, $3E, $68, $93, $E0, $88, $44, $43, $E8, $84, $99, $99,
    $4D, $80, $C3, $87, $C3, $7A, $6A, $09, $0B, $0B, $00, $7A, $6A, $EE, $04, $E1,
    $C2, $4F, $E0, $08, $52, $51, $E8, $84, $4C, $E0, $0B, $9B, $9C, $09, $00, $C1,
    $9B, $9C, $E0, $13, $43, $44, $E8, $84, $E0, $84, $6D, $2D, $2D, $63, $5C, $C2,
    $33, $34, $09, $B0, $B4, $09, $33, $34, $ED, $83, $63, $2D, $2D, $6F, $E0, $0B,
    $51, $52, $E8, $84, $E4, $4F, $E1, $76, $0B, $09, $B0, $09, $E2, $B1, $B5, $EA,
    $83, $0B, $0B, $09, $76, $E1, $4D, $E0, $0B, $44, $43, $E8, $82, $99, $99, $43,
    $E0, $09, $B1, $E3, $95, $95, $E0, $16, $52, $51, $52, $51, $4B, $4C, $4B, $4C,
    $E7, $1B, $19, $95, $19, $E1, $19, $95, $EA, $84, $1B, $1B, $19, $E0, $0F, $C1,
    $43, $44, $D4, $E6, $9F, $00, $C1, $E1, $95, $C1, $EA, $82, $99, $DA, $E7, $00,
    $CE, $4C, $4B, $51, $52, $4C, $E1, $4B, $F1, $E2, $A1, $A0, $76, $A0, $D9, $99,
    $AE, $AF, $E3, $AE, $AF, $A1, $D9, $61, $76, $A0, $00, $E0, $8C, $48, $CF, $E3,
    $1F, $A0, $A0, $61, $00, $E1, $99, $00, $E3, $A1, $A1, $D2, $61, $C1, $E5, $9F,
    $CF, $99, $4B, $4C, $E0, $08, $99, $61, $61, $00, $E1, $48, $99, $99, $00, $E0,
    $10, $E8, $10, $E4, $99, $00, $E2, $C1, $3D, $3F, $00, $95, $3D, $3F, $A1, $A1,
    $EE, $82, $C2, $E0, $15, $8F, $E1, $8D, $3E, $C6, $8F, $8D, $7D, $7D, $8F, $8D,
    $EE, $88, $E1, $8D, $93, $99, $00, $E0, $0D, $4D, $80, $E8, $0B, $F1, $82, $81,
    $80, $E8, $0B, $4F, $E0, $8F, $E0, $63, $6D, $5E, $C6, $6F, $6D, $7F, $7F, $6F,
    $6D, $EE, $88, $E0, $17, $4F, $09, $F1, $C2, $0C, $09, $7A, $6A, $00, $00, $7A,
    $6A, $EE, $87, $4D, $E0, $13, $7A, $E2, $6A, $E7, $9B, $9C, $94, $94, $9B, $9C,
    $E7, $7A, $E2, $6A, $E0, $0F, $9B, $5E, $C1, $9C, $E7, $33, $34, $E1, $33, $34,
    $E7, $9B, $5E, $C1, $9C, $E1, $9F, $E0, $0C, $33, $0B, $37, $0B, $34, $19, $F1,
    $C2, $1C, $19, $E5, $EE, $88, $0B, $37, $0B, $34, $E0, $8F, $E1, $47, $E1, $99,
    $A3, $00, $E8, $82, $A3, $9F, $E2, $95, $E1, $99, $99, $A3, $C1, $00, $C1, $E1,
    $47, $E0, $13, $C1, $E1, $99, $9F, $00, $00, $99, $A3, $99, $AE, $AF, $95, $00,
    $AE, $AF, $99, $D9, $A3, $00, $99, $E3, $C1, $E0, $08, $A1, $C6, $AE, $1B, $C1,
    $AF, $48, $99, $99, $2F, $A1, $EA, $03, $00, $95, $95, $00, $A1, $CA, $48, $99,
    $2F, $00, $00, $AE, $1B, $C1, $AF, $99, $2F, $A9, $AA, $A6, $C2, $E7, $A1, $00,
    $A1, $9F, $A9, $C5, $EE, $03, $00, $E5, $DB, $EB, $02, $00, $A3, $A9, $A9, $AA,
    $02, $04, $9E, $C2, $A9, $A9, $E8, $08, $AA, $02, $C5, $A8, $A9, $A9, $60, $00,
    $00, $60, $A1, $C1, $A9, $A9, $C5, $AA, $02, $C1, $04, $2A, $2C, $A7, $C2, $EC,
    $82, $C7, $04, $2A, $C5, $01, $02, $02, $60, $0D, $0D, $60, $A9, $A9, $AA, $02,
    $02, $C5, $04, $2A, $2B, $2A, $2C, $A7, $C4, $2A, $E8, $09, $2C, $EF, $83, $C2,
    $29, $2B, $2A, $E3, $02, $02, $04, $2A, $C6, $2C, $A7, $E8, $1E, $E3, $2A, $2A,
    $2C, $EF, $88, $E0, $23, $EF, $8B, $E0, $39, $89, $E8, $14, $60, $71, $71, $60,
    $EF, $8B, $E8, $09, $A1, $E8, $0D, $38, $99, $C3, $A1, $00, $95, $95, $00, $ED,
    $86, $E8, $0E, $44, $43, $E8, $8D, $E0, $0A, $ED, $04, $E0, $0F, $52, $51, $E8,
    $8D, $99, $4B, $4C, $E9, $02, $E1, $00, $A1, $E2, $43, $44, $E8, $90, $EF, $0E,
    $44, $E0, $83, $A1, $E0, $82, $D1, $38, $99, $4B, $51, $52, $E8, $90, $EF, $0E,
    $52, $4C, $E2, $1F, $E2, $E0, $81, $EC, $02, $C2, $43, $44, $E8, $8D, $EF, $0E,
    $43, $99, $1F, $4B, $4C, $99, $A1, $A1, $00, $95, $E3, $4B, $4C, $4B, $51, $52,
    $E8, $8D
  ]
}

dataStruct RoomMapPiece03D: RoomMapPieceStorage, {
  width_and_flags = $5E,
  height_and_flags = $6E,
  tile_commands = [
    $00, $E8, $25, $04, $EF, $8E, $B7, $E0, $2E, $B9, $E0, $2E, $00, $B7, $E0, $2E,
    $B9, $E0, $2E, $BB, $E0, $2E, $E8, $1E, $E0, $10, $B7, $E0, $1B, $6A, $E0, $11,
    $B9, $E0, $19, $AF, $C9, $15, $E0, $10, $BB, $E0, $19, $04, $E9, $02, $E0, $10,
    $E8, $13, $AF, $E0, $19, $BB, $E0, $13, $04, $E0, $AE, $E6, $C1, $6A, $04, $05,
    $E0, $0E, $B7, $E0, $1C, $EC, $8A, $C6, $B9, $E0, $13, $C2, $2A, $E0, $16, $00,
    $B7, $00, $29, $E0, $10, $8C, $A5, $A5, $8B, $E0, $17, $B9, $E0, $92, $37, $3B,
    $3B, $38, $E0, $17, $BB, $C9, $2A, $E0, $0F, $C7, $15, $E1, $29, $E0, $0F, $00,
    $67, $E0, $8B, $AF, $E0, $0C, $C1, $6A, $E0, $8F, $BB, $CE, $99, $8C, $A5, $A5,
    $8B, $E1, $04, $4B, $4B, $09, $E1, $ED, $83, $9A, $E4, $E8, $18, $99, $37, $3B,
    $3B, $38, $E2, $0B, $0B, $E2, $ED, $83, $E0, $16, $B7, $CC, $04, $00, $A9, $CD,
    $04, $5F, $5F, $E2, $C3, $AA, $04, $E0, $14, $B9, $E7, $04, $09, $4F, $09, $EC,
    $03, $EF, $04, $4B, $4B, $E7, $EA, $85, $C7, $BB, $BA, $00, $B7, $E7, $E0, $85,
    $C1, $EF, $04, $E0, $88, $E0, $0C, $B9, $C9, $B8, $E9, $82, $E6, $05, $E3, $EA,
    $03, $E0, $14, $BB, $BA, $E9, $82, $C9, $BA, $E9, $82, $E3, $9D, $04, $44, $16,
    $45, $EC, $03, $00, $25, $E2, $44, $3E, $3E, $9E, $E6, $29, $E0, $8A, $E8, $08,
    $E1, $AB, $05, $D4, $EA, $82, $35, $EA, $82, $24, $E1, $AC, $05, $24, $E0, $8C,
    $C1, $BA, $BB, $E0, $0A, $00, $24, $25, $D2, $2A, $CA, $E2, $24, $3E, $3E, $35,
    $2F, $24, $3E, $E0, $0E, $E0, $8B, $29, $24, $3E, $45, $E0, $83, $44, $E4, $44,
    $E1, $3E, $06, $C9, $E0, $1A, $00, $44, $45, $2A, $DC, $34, $CC, $44, $E1, $C2,
    $E0, $14, $67, $EF, $8E, $E8, $0E, $6A, $00, $2A, $E0, $92, $E8, $7A, $04, $E0,
    $13, $AF, $EE, $99, $E0, $14, $04, $4B, $C4, $E2, $0B, $0B, $EE, $8B, $E0, $18,
    $E0, $88, $B3, $B5, $EE, $8B, $E0, $21, $EE, $90, $E0, $46, $29, $00, $2A, $CD,
    $05, $E6, $44, $3E, $3E, $E0, $9C, $2A, $29, $D4, $05, $35, $E9, $82, $24, $25,
    $00, $29, $00, $34, $E0, $1A, $05, $CF, $44, $C9, $25, $00, $24, $3E, $45, $ED,
    $03, $E5, $05, $E0, $0F, $29, $EE, $0B, $2A, $34, $00, $45, $00, $44, $45, $2A,
    $DB, $44, $16, $16, $45, $00, $C2, $B0, $C4, $E0, $8B, $EF, $83, $C2, $E2, $6F,
    $44, $45, $6F, $EB, $02, $E8, $08, $B0, $C1, $B2, $A0, $C4, $EC, $82, $C7, $B2,
    $EF, $83, $C2, $B1, $B0, $B0, $7F, $00, $00, $E9, $02, $00, $B0, $B0, $C5, $B2,
    $A0, $E8, $1E, $E3, $B0, $B0, $B2, $EF, $88, $E0, $23, $EF, $8B, $E0, $4F, $8F,
    $E1, $8F, $E0, $15, $B6, $B7, $E8, $8D, $00, $E9, $04, $9F, $24, $25, $9F, $00,
    $E8, $14, $B8, $B9, $E8, $8D, $00, $E9, $04, $24, $D9, $25, $C9, $B6, $B7, $E8,
    $91, $00, $E8, $0E, $B7, $BA, $BB, $00, $BA, $BB, $34, $D9, $45, $C9, $B8, $B9,
    $E8, $91, $E0, $0F, $B9, $00, $B6, $B7, $D1, $E1, $45, $CA, $BA, $CF, $E8, $1A,
    $BB, $00, $B8, $B9, $E3, $E8, $29, $BA, $BB, $D1, $44, $00, $25, $ED, $05, $BA,
    $E0, $1F, $B7, $CD, $34, $E0, $97
  ]
}

dataStruct RoomMapPiece03E: RoomMapPieceStorage, {
  width_and_flags = $AC,
  height_and_flags = $5E,
  tile_commands = [
    $12, $E8, $7F, $E0, $34, $01, $02, $C1, $03, $E0, $11, $01, $02, $C1, $03, $EE,
    $0A, $ED, $88, $C6, $01, $02, $02, $03, $E0, $1B, $11, $65, $00, $00, $14, $02,
    $E8, $10, $15, $65, $00, $00, $13, $E7, $11, $8A, $8B, $14, $02, $54, $CF, $C2,
    $54, $02, $15, $8B, $0F, $13, $E0, $1F, $8A, $8B, $0F, $8B, $8A, $8B, $C1, $5A,
    $00, $00, $5A, $EB, $02, $EE, $03, $0F, $E0, $0C, $48, $38, $8A, $8B, $00, $CB,
    $00, $C1, $EB, $04, $8B, $0F, $38, $84, $E0, $1D, $69, $B0, $98, $48, $38, $84,
    $38, $48, $38, $C1, $85, $B0, $B4, $86, $EB, $02, $EE, $03, $84, $69, $B0, $98,
    $E0, $09, $98, $59, $48, $38, $93, $CB, $E2, $DB, $93, $38, $84, $59, $69, $E0,
    $1D, $89, $B1, $87, $98, $59, $69, $59, $98, $59, $C1, $69, $B1, $B5, $EB, $04,
    $EE, $02, $69, $89, $B1, $87, $E0, $09, $87, $88, $98, $59, $93, $CF, $C2, $93,
    $59, $69, $88, $89, $E0, $1D, $63, $C1, $87, $F1, $88, $87, $CA, $89, $ED, $03,
    $EB, $02, $EE, $02, $ED, $02, $63, $E0, $09, $63, $63, $87, $88, $5B, $CF, $C2,
    $5B, $88, $89, $63, $63, $E0, $1E, $A0, $E8, $16, $E0, $0C, $C1, $2D, $A0, $A0,
    $56, $C1, $DA, $E9, $82, $2D, $EF, $82, $E0, $43, $EF, $83, $E8, $0E, $E0, $1F,
    $E8, $18, $E0, $3F, $04, $22, $E8, $10, $05, $E0, $0D, $63, $04, $22, $E8, $0D,
    $05, $63, $E0, $1D, $21, $22, $C1, $23, $EF, $8A, $C6, $11, $BF, $C1, $E0, $0A,
    $04, $23, $ED, $87, $C6, $21, $05, $E0, $1D, $E8, $16, $11, $E0, $8C, $6B, $ED,
    $08, $E8, $08, $11, $6B, $E0, $41, $6C, $E0, $12, $6C, $E0, $40, $21, $F1, $E0,
    $10, $21, $F1, $E0, $32, $21, $05, $63, $04, $23, $EF, $8A, $E8, $47, $11, $6B,
    $13, $EF, $8C, $E0, $47, $6C, $E0, $54, $21, $F1, $E0, $53, $E8, $3E, $01, $02,
    $C6, $03, $E0, $4C, $11, $8A, $8B, $C4, $0F, $13, $E0, $4D, $48, $38, $C4, $84,
    $E0, $4E, $BB, $59, $C3, $10, $69, $E0, $2E, $01, $02, $C6, $03, $E0, $15, $8E,
    $88, $88, $5D, $5F, $E9, $02, $E0, $2E, $11, $8A, $0F, $8B, $C2, $8A, $0F, $13,
    $E0, $15, $9E, $63, $63, $7D, $7F, $E9, $02, $E0, $1D, $01, $02, $C1, $54, $E9,
    $83, $03, $E7, $48, $84, $38, $C2, $48, $84, $E2, $01, $02, $C1, $03, $E0, $0E,
    $63, $A0, $56, $0D, $0E, $63, $0D, $0E, $E0, $1D, $11, $8B, $C1, $00, $E9, $83,
    $13, $E0, $11, $01, $15, $8B, $C1, $14, $03, $E0, $0F, $A0, $1D, $1E, $63, $1D,
    $1E, $E0, $1E, $85, $99, $86, $93, $2E, $5C, $2F, $93, $E0, $08, $5E, $C6, $14,
    $54, $15, $0F, $38, $10, $38, $8A, $13, $E0, $10, $4A, $4B, $63, $4A, $4B, $E0,
    $1E, $84, $A9, $48, $93, $9A, $F1, $E0, $09, $6E, $7E, $C4, $6E, $8A, $00, $0F,
    $84, $38, $C1, $48, $E0, $11, $56, $56, $E9, $02, $E0, $1E, $8C, $C1, $5B, $AA,
    $F1, $5B, $E0, $08, $7E, $43, $0D, $0E, $0D, $0E, $A2, $7E, $48, $93, $84, $84,
    $5D, $F1, $BB, $E0, $11, $C4, $E0, $1E, $9F, $AA, $AC, $2D, $63, $C1, $2D, $E0,
    $08, $40, $A2, $1D, $1E, $1D, $1E, $A0, $42, $E2, $A5, $7D, $F1, $5A, $E0, $35,
    $56, $56, $A0, $C4, $E0, $09, $A0, $4A, $4B, $4A, $4B, $E1, $95, $5B, $A5, $67,
    $A0, $68, $A0, $E0, $10, $C6, $E0, $1E, $A0, $C4, $5D, $5E, $E0, $0A, $34, $33,
    $E8, $82, $42, $67, $3D, $C9, $A0, $C1, $67, $E0, $11, $0D, $0E, $E9, $02, $E0,
    $23, $56, $6D, $6E, $E0, $09, $43, $44, $E8, $83, $E1, $C2, $E0, $15, $1D, $1E,
    $56, $1D, $1E, $E0, $A4, $E0, $0A, $50, $51, $C4, $52, $E3, $C3, $E0, $0D, $21,
    $05, $63, $04, $3F, $C3, $23, $E0, $20, $5D, $5E, $5E, $6E, $E0, $09, $67, $E8,
    $0E, $E0, $0D, $12, $21, $F1, $EF, $8C, $E0, $19, $6D, $6E, $C2, $E0, $10, $04,
    $22, $05, $E0, $13, $12, $BE, $EF, $8E, $E0, $14, $21, $05, $63, $04, $3F, $C3,
    $23, $E0, $0F, $13, $12, $11, $68, $30, $F1, $68, $E0, $0F, $E8, $25, $21, $F1,
    $EF, $8E, $C3, $05, $67, $04, $23, $12, $21, $4F, $40, $63, $42, $4E, $23, $12,
    $E8, $34, $BE, $EF, $8E, $C4, $11, $6B, $13, $DA, $21, $05, $63, $04, $23, $EF,
    $84, $E8, $46, $11, $6C, $E3, $12, $21, $F1, $DF, $E0, $44, $21, $F1, $DC, $41,
    $CF, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $32
  ]
}

dataStruct RoomMapPiece03F: RoomMapPieceStorage, {
  width_and_flags = $AC,
  height_and_flags = $5E,
  tile_commands = [
    $00, $E8, $7F, $E0, $59, $2F, $E0, $11, $2F, $E0, $1E, $A1, $C1, $E0, $13, $A1,
    $C1, $E0, $09, $2B, $E0, $11, $2B, $E0, $1E, $10, $C1, $DD, $3E, $3F, $A1, $C2,
    $3E, $3F, $E5, $10, $C1, $E0, $0D, $72, $CB, $A1, $C1, $DB, $ED, $82, $E0, $1F,
    $2B, $CA, $A6, $CB, $83, $84, $00, $62, $64, $EA, $83, $C2, $A6, $00, $2B, $CF,
    $E0, $8C, $10, $C1, $E0, $A6, $E3, $C4, $4E, $4F, $EA, $89, $C1, $E0, $15, $E8,
    $09, $E0, $28, $C2, $2C, $ED, $14, $E0, $14, $2C, $E0, $1F, $5C, $E8, $16, $E0,
    $0F, $5C, $5C, $6E, $C1, $DA, $E9, $82, $EF, $03, $E0, $43, $EF, $83, $E8, $0E,
    $E0, $1F, $EF, $8E, $E8, $13, $E0, $57, $EF, $8E, $E8, $39, $5C, $C1, $E0, $53,
    $E0, $A0, $2F, $E0, $34, $2B, $E0, $1F, $2B, $E0, $41, $E8, $7F, $E0, $21, $2F,
    $E0, $55, $2B, $E0, $55, $E8, $7F, $E0, $7F, $E0, $46, $48, $8D, $E0, $D7, $81,
    $80, $E0, $4E, $2B, $2F, $D1, $5A, $00, $91, $90, $E0, $2F, $2B, $C9, $3E, $3F,
    $E0, $1A, $2C, $6C, $8E, $8F, $00, $E9, $02, $E0, $31, $83, $84, $E0, $1A, $5C,
    $7C, $EF, $8C, $E0, $19, $72, $E9, $86, $E7, $80, $4E, $4F, $D9, $46, $ED, $85,
    $E0, $12, $5C, $E0, $24, $61, $E0, $8F, $49, $90, $D9, $98, $00, $56, $ED, $03,
    $E0, $15, $3A, $3B, $00, $E9, $02, $E8, $2E, $2C, $00, $8E, $8F, $8E, $8F, $6C,
    $00, $00, $72, $E3, $47, $E0, $12, $9E, $9F, $E9, $02, $E0, $1E, $4B, $59, $E0,
    $0E, $C5, $7C, $CB, $2B, $2C, $49, $57, $E0, $12, $C4, $E0, $1E, $A5, $4B, $E0,
    $0E, $2B, $6E, $D3, $27, $E4, $00, $6D, $00, $BE, $E0, $36, $A5, $5C, $C4, $E0,
    $09, $36, $D3, $37, $CB, $2C, $5E, $7E, $5E, $BF, $E0, $0F, $C9, $8E, $8F, $E9,
    $03, $E0, $1D, $5C, $C4, $00, $47, $E0, $09, $26, $ED, $08, $00, $5E, $C1, $EE,
    $09, $E0, $08, $E8, $23, $E4, $6E, $00, $57, $E0, $09, $EC, $88, $E0, $19, $6E,
    $E0, $25, $5C, $49, $EF, $88, $E0, $0C, $E8, $39, $E2, $00, $46, $C9, $58, $E0,
    $52, $56, $5A, $58, $E0, $14, $19, $E9, $86, $E0, $0C, $A4, $E0, $24, $E8, $10,
    $E0, $0A, $29, $E9, $86, $E8, $7F, $E0, $0A, $A4, $E0, $14, $2F, $E0, $3F, $E0,
    $95, $2B, $E0, $55, $C6, $A4, $E0, $55, $E8, $7F, $E0, $7F, $E0, $64
  ]
}

dataStruct RoomMapPiece040: RoomMapPieceStorage, {
  width_and_flags = $54,
  height_and_flags = $44,
  tile_commands = [
    $12, $E8, $32, $01, $02, $C2, $03, $EF, $99, $E0, $0A, $11, $8A, $8B, $C1, $14,
    $02, $E8, $08, $15, $EF, $02, $0F, $13, $E0, $15, $48, $38, $C1, $8A, $8B, $8B,
    $5A, $CB, $EA, $02, $0F, $EF, $02, $84, $E0, $16, $98, $59, $C1, $48, $38, $38,
    $5A, $CB, $EA, $02, $84, $EF, $02, $69, $E0, $16, $87, $88, $C1, $98, $59, $59,
    $5A, $CB, $EA, $02, $69, $EF, $02, $89, $E0, $16, $63, $63, $56, $63, $87, $88,
    $88, $5A, $CB, $EA, $02, $89, $EF, $02, $63, $E0, $17, $A0, $E8, $11, $E0, $42,
    $C2, $04, $22, $C1, $05, $EB, $08, $C1, $E0, $15, $21, $05, $E1, $04, $23, $EC,
    $03, $22, $22, $EB, $06, $EC, $05, $E8, $12, $11, $E1, $13, $EC, $04, $00, $00,
    $D7, $E8, $17, $E0, $30, $01, $A6, $A6, $02, $02, $D1, $03, $E0, $17, $01, $F1,
    $E7, $11, $8B, $5A, $E0, $81, $5A, $8B, $EC, $82, $12, $01, $F1, $E9, $02, $E0,
    $0E, $11, $65, $13, $E0, $08, $38, $85, $63, $63, $86, $38, $E3, $11, $65, $13,
    $E9, $02, $E0, $1A, $59, $69, $E1, $98, $59, $E4, $00, $E1, $00, $13, $E0, $0D,
    $01, $15, $00, $14, $02, $02, $15, $E1, $14, $03, $E1, $88, $89, $E1, $87, $88,
    $E2, $01, $15, $00, $14, $E9, $02, $03, $E0, $0C, $11, $0F, $6C, $8A, $8B, $8B,
    $0F, $E1, $8A, $13, $12, $11, $63, $63, $C3, $E2, $11, $0F, $6C, $8A, $E9, $02,
    $EC, $82, $E0, $0B, $84, $6C, $48, $38, $38, $84, $E1, $48, $E0, $0C, $84, $6C,
    $48, $E9, $02, $E0, $0E, $69, $6B, $98, $59, $59, $69, $E1, $98, $E1, $21, $05,
    $E3, $04, $23, $E2, $69, $6B, $98, $E9, $02, $E0, $0E, $89, $63, $87, $88, $88,
    $89, $63, $63, $87, $E1, $01, $15, $E3, $14, $03, $E2, $89, $63, $87, $E9, $02,
    $E0, $0E, $63, $A0, $A0, $56, $56, $D2, $63, $E1, $11, $0F, $E3, $8A, $13, $12,
    $E1, $EC, $03, $C1, $E0, $11, $C4, $E3, $84, $E3, $48, $E0, $08, $5D, $E0, $19,
    $21, $4F, $E3, $4E, $23, $E5, $A0, $56, $6D, $E0, $0F, $C7, $E1, $EE, $05, $EB,
    $82, $E0, $20, $01, $02, $15, $E3, $14, $02, $03, $E5, $A0, $E0, $12, $5D, $5E,
    $C2, $5F, $13, $11, $8B, $0F, $E3, $8A, $8B, $13, $E0, $19, $6D, $6E, $C2, $6F,
    $13, $21, $22, $4F, $E3, $4E, $22, $23, $E4, $5D, $5E, $6E, $E0, $0D, $21, $22,
    $C1, $3F, $C3, $22, $23, $EE, $02, $05, $E1, $04, $EB, $82, $12, $21, $22, $C1,
    $3F, $C1, $ED, $03, $E8, $17, $21, $22, $22, $23, $EF, $8B, $E8, $1B, $41, $41,
    $EF, $8D, $E8, $2D, $00, $C3, $E0, $55
  ]
}

dataStruct RoomMapPiece041: RoomMapPieceStorage, {
  width_and_flags = $54,
  height_and_flags = $44,
  tile_commands = [
    $00, $E8, $5E, $2B, $EF, $9E, $E0, $11, $20, $00, $3E, $3F, $EA, $02, $E0, $22,
    $A6, $3D, $00, $83, $84, $00, $3D, $A6, $E0, $1E, $19, $CB, $E1, $4E, $4F, $EA,
    $02, $E2, $EF, $04, $E0, $16, $29, $CB, $4D, $EA, $07, $2C, $EF, $04, $E0, $15,
    $5C, $E8, $11, $E0, $42, $CF, $E1, $D7, $E8, $4B, $A4, $A4, $E0, $4B, $2B, $EF,
    $8E, $E0, $15, $A1, $E0, $09, $2B, $A1, $C2, $E0, $1A, $61, $E0, $0A, $00, $62,
    $64, $D6, $61, $E9, $04, $E0, $0E, $2B, $E0, $0B, $E8, $08, $ED, $02, $EE, $8A,
    $E0, $30, $2B, $E0, $14, $2B, $E0, $17, $8D, $E0, $26, $2C, $E0, $89, $E8, $09,
    $E0, $15, $CC, $2C, $E0, $0F, $2C, $D1, $E9, $02, $E0, $0E, $5C, $5C, $6E, $6E,
    $D2, $ED, $84, $E0, $09, $EC, $88, $E0, $0D, $C4, $E4, $2B, $E0, $28, $00, $2B,
    $E0, $0A, $5C, $6E, $E0, $10, $EE, $0B, $2C, $E0, $21, $46, $EF, $89, $E0, $09,
    $5C, $E0, $14, $56, $ED, $05, $ED, $84, $E0, $1D, $5A, $EE, $0B, $EC, $0D, $E8,
    $6F, $A4, $A4, $E0, $D3, $E0, $42
  ]
}

dataStruct RoomMapPiece042: RoomMapPieceStorage, {
  width_and_flags = $24,
  height_and_flags = $30,
  tile_commands = [
    $12, $E8, $2C, $01, $F1, $EF, $0D, $C1, $15, $8B, $14, $DA, $03, $E7, $11, $8A,
    $C1, $0F, $00, $8A, $0F, $C1, $13, $E0, $08, $48, $C1, $84, $00, $48, $84, $C1,
    $E0, $1C, $95, $C1, $A5, $96, $95, $A5, $C1, $E0, $09, $67, $A0, $68, $C3, $A0,
    $68, $E0, $0B, $C6, $E0, $1D, $C1, $0A, $F1, $DA, $E0, $0C, $1A, $F1, $E0, $0F,
    $2A, $F1, $E0, $0F, $3A, $F1, $E0, $0F, $C5, $E0, $2E, $21, $22, $C1, $05, $67,
    $04, $DA, $23, $E7, $C3, $21, $EF, $0D, $C4, $41, $EF, $8E, $E8, $45
  ]
}

dataStruct RoomMapPiece043: RoomMapPieceStorage, {
  width_and_flags = $24,
  height_and_flags = $30,
  tile_commands = [
    $00, $E8, $40, $2B, $EF, $11, $03, $E0, $0F, $38, $39, $13, $3A, $3B, $E0, $8F,
    $23, $E0, $8F, $67, $F3, $00, $6C, $E0, $0A, $5E, $77, $F3, $5E, $7C, $E0, $0B,
    $C6, $E0, $1D, $ED, $09, $E0, $79, $E8, $29, $A4, $E0, $A4, $E0, $2F
  ]
}

dataStruct RoomMapPiece044: RoomMapPieceStorage, {
  width_and_flags = $2E,
  height_and_flags = $3C,
  tile_commands = [
    $12, $E8, $4D, $01, $02, $C6, $03, $E0, $0A, $01, $02, $02, $15, $8B, $8A, $8B,
    $8A, $0F, $8B, $0F, $8B, $14, $02, $02, $03, $E7, $11, $8A, $8B, $0F, $38, $48,
    $38, $48, $84, $38, $84, $38, $ED, $02, $13, $E0, $08, $48, $38, $84, $E7, $ED,
    $02, $E0, $0C, $96, $95, $96, $95, $A5, $96, $A5, $96, $E0, $0C, $95, $96, $A5,
    $35, $A0, $A4, $C2, $A0, $37, $ED, $02, $E0, $09, $63, $A0, $56, $CF, $EC, $02,
    $E0, $0B, $E8, $0B, $E0, $0A, $63, $E0, $09, $63, $63, $E0, $0B, $63, $35, $36,
    $C4, $37, $ED, $02, $E0, $09, $74, $C1, $45, $46, $C4, $47, $ED, $02, $E0, $A1,
    $E0, $7F, $E0, $3E, $21, $22, $C3, $05, $E1, $04, $EC, $04, $23, $E7, $C5, $21,
    $22, $22, $23, $EF, $8B, $E8, $08, $41, $41, $EF, $8D, $E8, $74
  ]
}

dataStruct RoomMapPiece045: RoomMapPieceStorage, {
  width_and_flags = $2E,
  height_and_flags = $3C,
  tile_commands = [
    $00, $E8, $66, $2B, $C9, $3E, $3F, $E0, $0F, $2B, $3E, $3F, $E2, $4E, $4F, $D2,
    $3E, $3F, $E0, $0B, $83, $84, $E1, $06, $07, $06, $07, $E1, $83, $84, $E0, $0B,
    $4E, $4F, $E1, $16, $17, $16, $17, $E1, $4E, $4F, $E0, $0B, $00, $6C, $2C, $87,
    $AE, $AF, $AE, $AF, $87, $00, $6C, $CF, $E4, $5C, $7C, $86, $87, $C4, $88, $7C,
    $5C, $5C, $E0, $0B, $5C, $E7, $5C, $5C, $E0, $0B, $00, $E0, $09, $EF, $83, $E0,
    $09, $E8, $15, $E0, $7F, $E0, $6F, $E8, $35, $A4, $A4, $E0, $AD, $E0, $54
  ]
}

dataStruct RoomMapPiece046: RoomMapPieceStorage, {
  width_and_flags = $06,
  height_and_flags = $16,
  tile_commands = [
    $12, $01, $F1, $01, $15, $65, $14, $11, $0F, $65, $8A, $11, $84, $00, $48, $E1,
    $41, $E1, $A5, $63, $95, $11, $D2, $E3, $21, $22, $05, $63, $12, $12, $11, $E3,
    $74, $E0, $83
  ]
}

dataStruct RoomMapPiece047: RoomMapPieceStorage, {
  width_and_flags = $06,
  height_and_flags = $16,
  tile_commands = [
    $00, $C4, $10, $C9, $2B, $61, $E2, $2B, $E6, $CA, $E7, $E8, $0E
  ]
}

dataStruct RoomMapPiece048: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $02,
  tile_commands = [$63, $C4]
}

dataStruct RoomMapPiece049: RoomMapPieceStorage, {
  width_and_flags = $BE,
  height_and_flags = $CE,
  tile_commands = [
    $94, $E8, $11, $08, $CB, $05, $EF, $89, $E8, $4F, $E0, $7F, $E0, $7F, $E0, $7F,
    $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F,
    $E0, $7F, $E0, $7F, $E0, $40, $01, $D1, $01, $E0, $1F, $16, $E8, $08, $18, $5A,
    $AD, $59, $15, $E0, $09, $16, $16, $E0, $43, $18, $12, $13, $E8, $87, $14, $E2,
    $11, $15, $16, $C6, $18, $12, $13, $15, $E0, $41, $18, $14, $22, $23, $E8, $87,
    $24, $E2, $21, $11, $F1, $E8, $85, $14, $22, $23, $11, $15, $16, $16, $E0, $35,
    $16, $C6, $18, $14, $24, $E0, $8E, $21, $F1, $E8, $85, $24, $E0, $81, $21, $11,
    $F1, $15, $E0, $1C, $B2, $B2, $E0, $14, $18, $12, $13, $E8, $85, $14, $24, $E0,
    $9C, $21, $E9, $82, $15, $16, $C5, $E0, $10, $4D, $4E, $E0, $84, $15, $4D, $4E,
    $E0, $0D, $16, $16, $18, $14, $22, $23, $E8, $85, $24, $E0, $A0, $E9, $83, $E8,
    $84, $E0, $0A, $4D, $4E, $E8, $83, $E0, $81, $18, $E3, $11, $15, $EF, $82, $E0,
    $0A, $18, $12, $F1, $24, $E0, $AA, $E9, $82, $E8, $84, $16, $E8, $10, $18, $14,
    $AB, $E1, $AB, $21, $11, $15, $EF, $86, $C4, $18, $14, $22, $F1, $E0, $8B, $32,
    $33, $E8, $87, $34, $E2, $31, $E0, $89, $32, $33, $E0, $8C, $EB, $06, $E8, $8A,
    $14, $24, $0F, $B9, $B9, $0F, $11, $21, $11, $EF, $05, $E8, $85, $14, $24, $E0,
    $8D, $34, $94, $BA, $C1, $0E, $0E, $3B, $C2, $0E, $E2, $94, $31, $F1, $E8, $85,
    $34, $94, $0E, $31, $E0, $8B, $EB, $06, $E8, $8A, $24, $14, $AE, $E1, $0D, $E0,
    $81, $21, $EF, $05, $E8, $85, $24, $E0, $8D, $34, $94, $C3, $3B, $3C, $0F, $0E,
    $C2, $E2, $BA, $70, $F1, $C1, $F1, $BA, $BA, $9E, $0D, $3B, $3C, $31, $F1, $E0,
    $9C, $0D, $1F, $1E, $0D, $E0, $94, $32, $33, $E8, $85, $34, $40, $42, $E1, $40,
    $42, $0F, $C1, $3B, $3C, $3B, $3C, $E3, $80, $81, $D2, $83, $84, $BA, $0D, $C1,
    $0F, $0F, $0E, $C1, $31, $E0, $9A, $34, $0D, $C1, $AE, $E0, $93, $34, $3C, $C3,
    $0D, $0D, $0F, $0F, $43, $45, $E1, $44, $C1, $42, $0F, $0F, $C2, $E3, $75, $A9,
    $C2, $BA, $85, $0D, $40, $42, $0F, $0F, $0F, $3B, $3C, $3B, $3C, $31, $F1, $E8,
    $84, $EB, $06, $E8, $8A, $34, $01, $E2, $0D, $01, $E0, $8F, $32, $F1, $0E, $C3,
    $0F, $E1, $0D, $E2, $BA, $BA, $43, $E1, $44, $42, $2F, $98, $F1, $E3, $76, $F1,
    $E1, $79, $7A, $40, $44, $44, $E2, $C3, $01, $0E, $E8, $19, $0F, $C2, $0E, $31,
    $E0, $8D, $34, $3C, $C4, $3B, $3C, $0D, $E5, $D1, $46, $47, $C1, $48, $B9, $A8,
    $93, $AA, $00, $C1, $94, $86, $F1, $BD, $BD, $89, $8A, $43, $E1, $0D, $0D, $40,
    $44, $42, $AE, $9E, $6C, $E6, $3C, $E8, $0E, $3B, $E8, $82, $40, $41, $41, $42,
    $3B, $3C, $31, $F1, $E8, $89, $34, $0E, $C4, $0F, $C1, $0D, $BA, $BA, $D1, $43,
    $44, $41, $42, $ED, $82, $C1, $E7, $C4, $40, $41, $44, $E3, $D1, $45, $0F, $AE,
    $0E, $E0, $97, $0F, $C1, $44, $C2, $0F, $0F, $3B, $3C, $3B, $3C, $0D, $00, $00,
    $E9, $02, $01, $0E, $3C, $C2, $EF, $83, $0F, $0D, $C1, $D9, $E3, $44, $48, $E3,
    $2F, $B9, $9B, $F1, $7D, $7E, $8E, $B9, $40, $41, $C2, $44, $C3, $BA, $BA, $E3,
    $9E, $3B, $C6, $E0, $8E, $3B, $3C, $2F, $40, $41, $E3, $42, $0F, $E8, $0A, $0E,
    $C2, $EF, $0A, $BA, $BA, $46, $F1, $0F, $0F, $2F, $94, $62, $C4, $5E, $AD, $59,
    $B9, $46, $47, $47, $44, $C5, $0F, $0F, $D1, $48, $0F, $0D, $1D, $E0, $94, $01,
    $B1, $01, $0F, $43, $44, $C4, $E2, $0D, $C6, $0F, $3B, $3C, $3B, $3C, $E2, $40,
    $44, $C3, $42, $EC, $82, $C3, $2F, $5D, $63, $66, $C4, $67, $55, $56, $1E, $0F,
    $1D, $1D, $43, $E5, $42, $40, $44, $48, $0F, $E1, $6C, $E6, $3B, $3C, $E8, $8B,
    $01, $B0, $E1, $46, $E4, $45, $0F, $94, $94, $2E, $E1, $6C, $6D, $E0, $83, $C4,
    $40, $44, $C6, $42, $E1, $2F, $B9, $C1, $5D, $63, $64, $AD, $C4, $55, $56, $1E,
    $1D, $1D, $0D, $0D, $E6, $C1, $48, $0F, $EF, $02, $0E, $C6, $99, $C5, $BC, $C3,
    $B2, $CB, $0F, $0F, $43, $E4, $1D, $E1, $94, $E1, $0E, $0E, $E0, $83, $40, $44,
    $44, $E8, $0A, $48, $0F, $94, $94, $62, $C1, $F1, $AD, $C4, $55, $56, $1E, $0D,
    $C1, $BA, $BA, $46, $47, $C2, $E3, $0F, $0F, $6C, $6D, $6C, $E7, $9C, $C5, $E0,
    $0B, $46, $E3, $48, $94, $E3, $6C, $E1, $6D, $E2, $46, $E0, $0B, $48, $0F, $94,
    $8C, $63, $66, $C1, $67, $AD, $AD, $55, $52, $C2, $56, $94, $0D, $BA, $BA, $0F,
    $C6, $46, $44, $47, $48, $0F, $1D, $0E, $E8, $09, $0D, $E8, $08, $01, $C3, $0F,
    $C3, $46, $47, $47, $48, $0F, $BA, $BA, $0D, $C1, $0E, $C2, $EB, $02, $0F, $E5,
    $48, $0F, $C5, $8C, $63, $64, $AD, $C3, $55, $56, $0E, $01, $C1, $94, $94, $2E,
    $1D, $1D, $E7, $C4, $6C, $E0, $0A, $3B, $3C, $E8, $89, $0F, $E8, $0F, $6C, $E3,
    $6D, $6C, $6D, $0F, $46, $E3, $48, $0F, $0F, $1D, $1D, $D2, $8C, $63, $64, $AD,
    $C3, $9F, $59, $0E, $C2, $01, $6C, $6D, $6C, $6D, $2E, $0D, $C2, $70, $F3, $E2,
    $0D, $0E, $E0, $0A, $62, $E8, $08, $04, $C1, $DD, $5C, $2E, $1D, $C2, $0D, $C2,
    $0E, $C6, $0D, $0F, $46, $E1, $48, $0F, $0F, $1D, $0D, $0D, $D1, $8C, $63, $64,
    $9F, $51, $52, $52, $53, $E0, $81, $E4, $C4, $0D, $C3, $80, $81, $30, $83, $84,
    $2E, $0D, $0D, $6C, $E0, $0B, $66, $E8, $11, $61, $5C, $0D, $C3, $6C, $6D, $6C,
    $E7, $6D, $0F, $C5, $0D, $BA, $BA, $D1, $6C, $64, $AD, $55, $56, $94, $00, $57,
    $58, $E0, $0A, $6D, $6C, $6D, $E1, $75, $A9, $A9, $30, $85, $94, $E1, $EF, $82,
    $E0, $09, $AD, $E8, $11, $60, $6D, $E4, $0E, $E8, $0A, $1D, $E8, $0A, $5A, $AD,
    $AD, $59, $00, $94, $C1, $5A, $AD, $E0, $09, $C2, $E1, $76, $F3, $E1, $6C, $E0,
    $1F, $AD, $59, $01, $6D, $6C, $6D, $6C, $E0, $0B, $EF, $83, $E8, $86, $0D, $E2,
    $5B, $94, $B9, $B9, $5D, $5E, $E5, $3B, $3C, $CA, $3C, $E1, $6D, $6C, $0E, $87,
    $F2, $E1, $0E, $0E, $E0, $20, $0E, $E8, $1A, $E3, $60, $F1, $62, $F1, $E0, $8D,
    $C4, $1F, $94, $1E, $6C, $E0, $22, $3B, $E8, $1A, $01, $5A, $9F, $AD, $AD, $65,
    $66, $66, $67, $AD, $55, $56, $E0, $0B, $3B, $C2, $3C, $0D, $94, $0D, $EF, $87,
    $E0, $B7, $0E, $E0, $82, $C4, $55, $56, $EF, $85, $E0, $8A, $1D, $0D, $1F, $6C,
    $E0, $1F, $9F, $E3, $3C, $E8, $0A, $3B, $E8, $8E, $57, $58, $E1, $51, $52, $C1,
    $56, $0E, $E0, $10, $6D, $0D, $0D, $EF, $8C, $E0, $11, $9F, $E0, $90, $0F, $E8,
    $0A, $2F, $B9, $B9, $2E, $0F, $1F, $5A, $AD, $55, $56, $0E, $E8, $15, $E1, $3B,
    $E8, $0E, $E0, $90, $C1, $9F, $59, $3B, $3C, $3B, $3C, $C7, $0D, $C4, $AE, $CA,
    $9E, $0D, $94, $C3, $2E, $E1, $59, $01, $E0, $11, $3C, $C3, $E1, $1D, $E0, $99,
    $9F, $CF, $59, $0F, $C1, $E0, $87, $2F, $94, $2E, $E3, $0D, $9E, $CB, $1F, $94,
    $98, $F1, $94, $E2, $0D, $E0, $95, $1D, $E1, $6C, $E0, $19, $E8, $08, $E3, $3B,
    $3C, $E8, $85, $1F, $94, $1E, $0F, $0F, $40, $F1, $D9, $E2, $0D, $94, $A8, $93,
    $AA, $E3, $0F, $3B, $3C, $3B, $3C, $C1, $EA, $83, $3B, $E3, $EC, $85, $3C, $0D,
    $C1, $EE, $83, $E0, $23, $C5, $1D, $C2, $0F, $40, $44, $C2, $42, $0F, $BA, $BA,
    $E1, $1F, $E3, $00, $C1, $2E, $0F, $C1, $E0, $81, $D5, $E3, $EC, $85, $C3, $3B,
    $E8, $0E, $E0, $10, $9F, $E0, $0C, $0D, $0D, $E1, $43, $E3, $48, $1D, $C4, $9B,
    $9C, $6C, $01, $E2, $94, $2E, $1D, $0D, $3B, $3C, $0F, $70, $F3, $4D, $4E, $4D,
    $4E, $2E, $E1, $40, $44, $C2, $42, $0F, $0F, $E0, $9E, $9F, $C9, $55, $56, $E2,
    $00, $00, $40, $41, $41, $42, $0F, $BA, $BA, $D1, $E3, $48, $0F, $6C, $6D, $E8,
    $85, $0E, $0E, $7D, $7E, $8E, $94, $94, $2E, $1D, $0F, $0F, $2F, $80, $81, $30,
    $83, $84, $B7, $B9, $C3, $0F, $43, $E3, $C1, $42, $E0, $9F, $AD, $55, $56, $1E,
    $E1, $00, $40, $41, $44, $C1, $45, $0F, $0F, $C1, $40, $EC, $02, $44, $0F, $1D,
    $0E, $C6, $3B, $3C, $5A, $AD, $59, $00, $94, $C1, $2E, $2F, $00, $75, $A9, $A9,
    $30, $85, $00, $70, $F3, $0F, $46, $E5, $44, $42, $E0, $1A, $9F, $CA, $55, $56,
    $1E, $40, $41, $41, $44, $C1, $47, $C1, $44, $41, $41, $ED, $04, $C1, $1D, $6C,
    $0E, $3C, $C5, $01, $8C, $5E, $E1, $70, $F3, $94, $94, $76, $F3, $94, $80, $81,
    $30, $83, $84, $0F, $0F, $43, $E5, $45, $3B, $0E, $E8, $0B, $E0, $8F, $55, $56,
    $94, $40, $44, $C3, $48, $0F, $0F, $0D, $EC, $04, $EE, $04, $1D, $0E, $C6, $01,
    $8C, $63, $64, $E1, $80, $81, $A9, $83, $84, $E1, $86, $F3, $94, $75, $30, $A9,
    $A9, $85, $E0, $08, $48, $0F, $E0, $0C, $52, $E8, $0E, $56, $94, $40, $44, $C1,
    $47, $47, $48, $0F, $1D, $1D, $0F, $46, $47, $E5, $48, $0F, $6C, $E4, $E0, $82,
    $8C, $63, $64, $AD, $E1, $75, $A9, $C1, $85, $40, $41, $C3, $42, $94, $76, $F3,
    $0F, $40, $44, $C2, $0F, $0F, $B7, $C9, $3B, $E8, $0B, $01, $E8, $0D, $0D, $0D,
    $0F, $46, $E2, $0F, $C1, $1D, $0D, $0D, $1D, $0F, $0F, $E4, $48, $0F, $0F, $0E,
    $C6, $8C, $63, $64, $AD, $E7, $46, $47, $47, $44, $C2, $42, $86, $F3, $40, $ED,
    $03, $44, $B7, $0F, $C2, $1D, $E0, $8B, $E0, $0E, $6D, $E1, $0F, $46, $E1, $1D,
    $C2, $BA, $BA, $E7, $0F, $0F, $0F, $3B, $E0, $86, $6C, $64, $AD, $E3, $76, $F3,
    $0F, $C1, $46, $47, $E1, $E8, $0A, $45, $70, $F3, $6C, $E0, $0B, $E8, $0F, $E2,
    $0F, $46, $48, $1D, $0D, $EB, $83, $C1, $40, $E7, $0F, $E0, $86, $5A, $AD, $E4,
    $86, $F3, $1D, $C1, $0F, $46, $47, $C5, $E6, $80, $81, $30, $83, $84, $0E, $E0,
    $1B, $6D, $0D, $E1, $C2, $BA, $BA, $0F, $40, $41, $C1, $44, $C4, $42, $AE, $E1,
    $3B, $E3, $3B, $0E, $E6, $ED, $82, $01, $01, $6D, $6C, $6D, $0F, $C7, $46, $E5,
    $75, $30, $A9, $A9, $85, $3B, $E8, $0B, $E0, $0F, $0E, $E5, $C2, $43, $44, $E8,
    $08, $42, $1D, $C1, $E0, $8C, $EE, $05, $C1, $1D, $C7, $0F, $46, $E3, $48, $76,
    $F3, $E0, $9C, $0E, $6D, $E4, $40, $41, $41, $44, $C3, $47, $47, $D3, $45, $AE,
    $0D, $6C, $E3, $3C, $3C, $E6, $3B, $C5, $0E, $6D, $6C, $E8, $86, $0F, $C5, $86,
    $F2, $0E, $E8, $1E, $0D, $9E, $E2, $43, $44, $C4, $48, $0F, $0F, $46, $E3, $0D,
    $0D, $0E, $E0, $87, $9F, $E3, $2E, $E0, $86, $E8, $08, $1D, $C5, $0D, $C1, $EF,
    $85, $E0, $08, $3C, $E8, $10, $0D, $C1, $AE, $0F, $46, $E4, $48, $0F, $0D, $0D,
    $ED, $03, $E1, $6C, $E0, $08, $C3, $5B, $7C, $3B, $3C, $CF, $C4, $0E, $6D, $6C,
    $E8, $87, $E0, $0E, $E0, $90, $1D, $E1, $0F, $0D, $0F, $0F, $46, $47, $C1, $48,
    $0F, $9E, $E1, $AE, $0F, $46, $44, $44, $42, $0E, $E0, $8C, $60, $61, $7C, $2E,
    $E0, $8D, $E8, $29, $6D, $6C, $6D, $9E, $0F, $E8, $08, $BA, $BA, $D2, $E1, $44,
    $3B, $3C, $E8, $85, $E0, $85, $AD, $60, $61, $7C, $2E, $E0, $8B, $E8, $19, $E0,
    $10, $C2, $0D, $2F, $94, $94, $2E, $1D, $C3, $0F, $C4, $46, $44, $48, $DF, $E2,
    $9F, $CB, $60, $61, $7C, $2E, $E0, $A4, $3C, $E8, $0E, $E2, $3C, $0D, $1F, $94,
    $1E, $0D, $6C, $6D, $6C, $6D, $B9, $C1, $2E, $E2, $E8, $0A, $57, $58, $E0, $84,
    $C1, $60, $61, $7C, $3B, $3C, $E8, $82, $E0, $B2, $1D, $0D, $C3, $EC, $83, $94,
    $C2, $2E, $1D, $C6, $40, $41, $C2, $42, $57, $58, $E5, $AD, $60, $61, $94, $2E,
    $E0, $A2, $E0, $12, $6D, $6C, $E8, $83, $EC, $89, $E8, $84, $2E, $0F, $43, $44,
    $44, $47, $47, $44, $42, $57, $52, $C2, $58, $E1, $AD, $60, $F1, $C1, $7C, $3B,
    $3C, $E8, $9D, $E0, $12, $E8, $14, $94, $0F, $46, $F1, $D9, $43, $44, $41, $C1,
    $42, $94, $57, $58, $E1, $AD, $65, $66, $C1, $61, $62, $E8, $1E, $E0, $27, $6D,
    $2E, $0F, $C1, $1D, $1D, $46, $44, $47, $47, $D2, $42, $57, $58, $E1, $C3, $65,
    $66, $E8, $1E, $E0, $27, $0E, $94, $2E, $E1, $0D, $0D, $D3, $46, $E1, $44, $42,
    $57, $52, $C2, $53, $AD, $E8, $20, $E0, $28, $6D, $B9, $2E, $0F, $BA, $BA, $D1,
    $1D, $1D, $0F, $43, $E1, $48, $0F, $1F, $00, $C1, $57, $58, $E0, $49, $0E, $94,
    $94, $2E, $0F, $0F, $AE, $0F, $0D, $0D, $0F, $46, $F1, $D9, $2F, $B9, $94, $94,
    $00, $57, $52, $C5, $53, $E3, $55, $EE, $06, $E8, $0C, $E0, $29, $6D, $1F, $94,
    $2E, $0F, $C1, $BA, $BA, $D2, $9E, $2F, $B9, $C1, $94, $98, $F1, $01, $0E, $C4,
    $57, $58, $E2, $59, $ED, $85, $E8, $38, $0D, $1F, $94, $2E, $E1, $C3, $2F, $94,
    $94, $1E, $EE, $82, $A8, $93, $AA, $E6, $0E, $57, $58, $E1, $5B, $E0, $3E, $6D,
    $0D, $1F, $94, $2E, $DD, $6C, $6D, $6C, $6D, $0D, $1F, $9B, $F1, $0E, $C7, $57,
    $58, $AD, $60, $61, $E0, $3D, $0E, $0D, $E8, $08, $EE, $85, $1F, $94, $94, $3B,
    $E7, $0E, $57, $58, $AD, $60, $61, $3B, $E8, $10, $E0, $2B, $6D, $6C, $E8, $87,
    $EE, $86, $1F, $94, $1D, $E0, $08, $0E, $57, $58, $AD, $60, $6D, $E0, $BC, $E8,
    $10, $0D, $9E, $1D, $3B, $3C, $E8, $82, $C2, $EE, $82, $57, $58, $AD, $59, $E0,
    $90, $3C, $E8, $3B, $AE, $0D, $0F, $C4, $E0, $84, $C1, $5A, $E1, $E0, $CC, $1D,
    $0D, $40, $41, $C2, $42, $0D, $E0, $82, $3B, $E3, $9F, $E0, $4D, $6D, $40, $44,
    $C4, $42, $0F, $E0, $86, $E0, $4E, $0E, $44, $44, $0F, $C1, $46, $44, $44, $42,
    $3B, $3C, $E8, $83, $5A, $AD, $59, $EC, $05, $E8, $8B, $E8, $3B, $44, $45, $1D,
    $C1, $B9, $46, $44, $44, $0F, $0F, $2F, $B9, $C1, $E2, $B9, $2E, $0F, $0F, $EE,
    $02, $BC, $01, $C7, $E0, $BB, $1D, $46, $48, $BA, $BA, $0D, $1F, $B9, $C2, $98,
    $99, $C1, $9A, $00, $C1, $94, $EC, $02, $9A, $94, $C1, $B3, $A0, $A0, $DD, $E0,
    $3B, $6D, $0F, $C2, $AE, $9E, $0F, $1F, $BC, $BC, $9B, $9C, $C1, $9D, $E3, $A8,
    $93, $93, $AA, $94, $A0, $A0, $E2, $C1, $94, $A0, $E0, $3D, $0E, $1D, $E8, $0D,
    $7D, $7E, $8E, $94, $9B, $9C, $9C, $F1, $0D, $9E, $01, $C7, $E0, $3C, $6D, $6C,
    $E8, $8C, $5A, $AD, $59, $01, $E8, $0F, $E0, $3C, $E8, $0E, $E2, $EF, $8C, $C3,
    $3C, $E8, $4A, $5A, $9F, $59, $3B, $E8, $0F, $E0, $DF, $E0, $7F, $E0, $3F, $3C,
    $E8, $4A, $E2, $3B, $E8, $0F, $E0, $DF, $E0, $7F, $E0, $3F
  ]
}

dataStruct RoomMapPiece04A: RoomMapPieceStorage, {
  width_and_flags = $BE,
  height_and_flags = $CE,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $61, $A0,
    $9F, $A1, $E0, $7F, $E0, $0A, $59, $5A, $EB, $8D, $E0, $49, $59, $5A, $E8, $83,
    $69, $6A, $E5, $69, $6A, $59, $5A, $E0, $4D, $69, $6A, $E8, $83, $67, $68, $E5,
    $67, $68, $F1, $E0, $4D, $67, $68, $E8, $83, $EF, $8B, $E0, $20, $59, $5A, $59,
    $5A, $E0, $28, $E8, $08, $20, $E9, $04, $E8, $21, $59, $5A, $69, $6A, $69, $6A,
    $E0, $0F, $59, $5A, $E0, $1F, $E8, $27, $69, $6A, $67, $5B, $5C, $5B, $5A, $E0,
    $0E, $69, $6A, $E0, $35, $59, $5A, $E8, $85, $E6, $08, $07, $08, $67, $68, $00,
    $6B, $6C, $6B, $6A, $E0, $0E, $67, $68, $59, $5A, $59, $5A, $E0, $31, $69, $6A,
    $E8, $85, $E0, $89, $C2, $67, $68, $67, $68, $E2, $07, $E6, $07, $08, $D3, $69,
    $6A, $69, $6A, $E0, $30, $59, $5C, $5B, $E8, $84, $68, $E3, $B0, $B2, $0E, $0F,
    $B0, $B2, $EC, $83, $C2, $E2, $08, $E1, $08, $07, $EA, $03, $CC, $67, $68, $67,
    $68, $00, $59, $5A, $E8, $84, $EB, $06, $E8, $8C, $E3, $EA, $85, $E0, $0A, $69,
    $6C, $6B, $E8, $84, $EE, $04, $B3, $B5, $1E, $1F, $B3, $B4, $B1, $55, $E7, $E0,
    $85, $08, $C9, $54, $55, $D7, $69, $6A, $E8, $84, $EB, $06, $E8, $8C, $E3, $69,
    $6A, $59, $5A, $59, $5A, $E7, $ED, $82, $5C, $5B, $E8, $82, $68, $67, $68, $00,
    $0E, $0F, $E3, $2E, $2F, $E1, $C1, $55, $E0, $89, $C4, $54, $B4, $B5, $DE, $59,
    $5C, $5B, $E8, $84, $EB, $06, $E8, $89, $68, $67, $68, $E3, $67, $68, $F1, $69,
    $6A, $E7, $ED, $82, $6C, $6B, $E8, $82, $ED, $83, $1E, $1F, $E3, $D1, $57, $B7,
    $C1, $58, $E3, $74, $F1, $DB, $77, $78, $D1, $B3, $B9, $B5, $0E, $0F, $54, $B1,
    $55, $E1, $69, $6C, $6B, $E8, $84, $EB, $06, $E8, $89, $00, $C1, $54, $B1, $B1,
    $55, $00, $00, $67, $68, $67, $68, $E6, $59, $5C, $5B, $5C, $EE, $82, $EF, $85,
    $2E, $2F, $0E, $0F, $B3, $B4, $B1, $55, $ED, $83, $C4, $84, $F1, $DD, $54, $B1,
    $B4, $E0, $81, $1E, $1F, $B3, $F1, $E1, $67, $5B, $5C, $E8, $84, $EB, $06, $E8,
    $86, $68, $67, $68, $E2, $B3, $B4, $B4, $B5, $EB, $02, $C3, $64, $64, $00, $65,
    $65, $00, $69, $6C, $6B, $6C, $EF, $85, $C4, $1E, $1F, $E1, $B4, $58, $E0, $08,
    $AB, $A5, $AA, $00, $54, $B1, $C2, $B4, $C2, $B5, $2E, $2F, $E4, $00, $6B, $6C,
    $E8, $84, $EB, $06, $E8, $86, $00, $5D, $5E, $00, $54, $B1, $B4, $B4, $B9, $B4,
    $55, $E5, $C5, $67, $68, $67, $68, $E0, $0A, $2E, $2F, $57, $B7, $58, $EF, $09,
    $AD, $9F, $A1, $00, $57, $B7, $B7, $B4, $C2, $B9, $B9, $B5, $00, $00, $E1, $58,
    $D9, $59, $5C, $5B, $E8, $84, $67, $68, $E8, $8B, $00, $6D, $6E, $00, $B3, $B4,
    $C3, $B5, $E5, $59, $5A, $D7, $C2, $54, $B1, $C3, $B2, $EF, $88, $92, $A2, $C4,
    $93, $9A, $9B, $00, $00, $0E, $0F, $B3, $E2, $C2, $55, $54, $B4, $58, $00, $00,
    $00, $69, $6C, $6B, $E8, $84, $ED, $02, $E8, $0E, $57, $E2, $E0, $81, $E6, $69,
    $6A, $E0, $08, $54, $B1, $B4, $B4, $B9, $CB, $B2, $E6, $92, $93, $9F, $9F, $BA,
    $BE, $BE, $BD, $9A, $9B, $0E, $0F, $00, $1E, $1F, $B3, $B9, $E4, $C1, $58, $00,
    $59, $5A, $59, $5C, $5B, $E8, $85, $ED, $02, $E8, $88, $E5, $00, $B3, $B4, $B9,
    $E0, $82, $0E, $0F, $E2, $59, $5C, $5B, $5A, $E2, $54, $B1, $C2, $B4, $C3, $B9,
    $CA, $58, $E5, $92, $93, $9F, $9F, $BA, $BE, $BD, $9F, $9A, $9B, $00, $1E, $1F,
    $00, $2E, $2F, $57, $B7, $C2, $E1, $B9, $B5, $00, $00, $69, $6A, $69, $6C, $6B,
    $E8, $85, $ED, $02, $E8, $88, $E6, $57, $E0, $81, $C1, $58, $1E, $1F, $E2, $69,
    $6C, $6B, $6A, $E2, $57, $B4, $B9, $B9, $D3, $B7, $C3, $58, $00, $00, $00, $92,
    $A2, $C1, $93, $9F, $9F, $9A, $A3, $C2, $9B, $00, $00, $2E, $2F, $D7, $57, $B7,
    $B7, $58, $00, $59, $5C, $5B, $E8, $88, $67, $68, $E8, $89, $E6, $00, $57, $B7,
    $B7, $58, $00, $2E, $2F, $D1, $59, $5C, $5B, $5C, $5B, $5A, $59, $5A, $00, $B3,
    $B4, $B4, $B9, $C9, $58, $00, $C6, $92, $93, $BA, $BE, $C1, $BB, $9A, $9B, $59,
    $5A, $E8, $85, $00, $E8, $0C, $69, $6C, $6B, $E8, $88, $EF, $83, $E8, $18, $69,
    $6C, $6B, $6C, $6B, $6A, $69, $6A, $00, $57, $E1, $C1, $58, $00, $00, $0E, $0F,
    $D3, $92, $93, $BA, $BE, $C2, $AF, $A1, $00, $69, $6A, $E8, $85, $E0, $0C, $59,
    $5C, $5B, $E8, $89, $E0, $19, $59, $5A, $59, $5C, $5B, $E8, $85, $5A, $00, $57,
    $B7, $B7, $58, $00, $C1, $1E, $1F, $D2, $92, $93, $AF, $9A, $A3, $A3, $99, $9F,
    $9F, $A1, $59, $5C, $5B, $E8, $85, $5A, $59, $5A, $E3, $64, $CC, $69, $6C, $6B,
    $E8, $89, $A2, $E8, $11, $95, $E5, $69, $6A, $69, $6C, $6B, $E8, $85, $6A, $EF,
    $83, $C3, $2E, $2F, $D1, $AE, $93, $9F, $9A, $9B, $00, $64, $98, $99, $E1, $69,
    $6C, $6B, $E8, $85, $6A, $69, $6A, $E0, $84, $65, $CA, $59, $5C, $5B, $E8, $8A,
    $9F, $E8, $11, $94, $9E, $59, $5A, $E8, $82, $5C, $5B, $E8, $89, $EF, $83, $E8,
    $86, $00, $A0, $9F, $9F, $A1, $64, $00, $C1, $A0, $9F, $A1, $67, $5B, $5C, $68,
    $67, $68, $67, $5B, $5C, $E8, $82, $5A, $59, $E8, $82, $E0, $83, $69, $6C, $6B,
    $E8, $8A, $E0, $0A, $BA, $BE, $BE, $BB, $EC, $04, $A1, $69, $6A, $E8, $82, $6C,
    $6B, $E8, $89, $EF, $83, $E8, $86, $E2, $BB, $AC, $00, $C2, $AD, $E1, $00, $6B,
    $6C, $E8, $88, $6A, $69, $E8, $82, $E2, $59, $5C, $5B, $E8, $8B, $E0, $0A, $BE,
    $C2, $E5, $67, $5B, $5C, $E8, $98, $5A, $A0, $BA, $BE, $94, $95, $E1, $92, $93,
    $E1, $59, $5C, $5B, $E8, $8C, $68, $E2, $69, $6C, $6B, $E8, $88, $C2, $E0, $0E,
    $BB, $E4, $00, $6B, $6C, $E8, $98, $6A, $A0, $AF, $BE, $BB, $94, $A2, $A2, $93,
    $9F, $9A, $9B, $69, $6C, $6B, $E8, $8C, $00, $C1, $59, $5C, $5B, $E8, $89, $C2,
    $E0, $0E, $BE, $BB, $E3, $59, $5C, $5B, $E8, $88, $68, $67, $E8, $8E, $A0, $BC,
    $BE, $C3, $BB, $9A, $9B, $59, $5C, $5B, $E8, $8D, $5A, $E1, $69, $6C, $6B, $E8,
    $89, $C2, $E0, $09, $BA, $E4, $BD, $AF, $E2, $69, $6C, $6B, $E8, $88, $00, $E8,
    $0F, $98, $99, $9F, $9F, $9A, $A3, $C1, $9B, $00, $69, $6C, $6B, $E8, $8D, $6A,
    $E1, $67, $5B, $5C, $E8, $87, $C4, $E0, $09, $BE, $C3, $AF, $EC, $83, $A1, $67,
    $68, $67, $5B, $5C, $E8, $85, $68, $E0, $10, $00, $A0, $9F, $9A, $9B, $59, $5A,
    $E8, $82, $5C, $5B, $E8, $8E, $68, $E1, $00, $6B, $6C, $E8, $87, $C4, $E0, $09,
    $BC, $BC, $E2, $BB, $E2, $AF, $A1, $00, $C1, $6B, $6C, $E8, $85, $ED, $02, $E0,
    $11, $A1, $00, $69, $6A, $E8, $82, $6C, $6B, $E8, $8E, $00, $C1, $59, $5C, $5B,
    $E8, $87, $C4, $E0, $09, $9F, $AF, $E2, $BE, $BB, $E0, $83, $E2, $67, $68, $E8,
    $85, $E0, $09, $0E, $0F, $E0, $0A, $67, $68, $67, $5B, $5C, $68, $67, $E8, $83,
    $5B, $5C, $EC, $87, $68, $E2, $69, $6C, $6B, $E8, $87, $C4, $E0, $0A, $9F, $E3,
    $BE, $BB, $E5, $E8, $0C, $54, $B1, $55, $D9, $1E, $1F, $E0, $0A, $C2, $6B, $6C,
    $D5, $6B, $6C, $EC, $87, $C3, $67, $5B, $5C, $E8, $87, $C4, $E0, $10, $BD, $E0,
    $0C, $0E, $0F, $D1, $54, $B4, $C2, $55, $00, $2E, $2F, $D4, $59, $5A, $74, $F1,
    $E3, $67, $68, $D5, $67, $68, $EC, $87, $C4, $6B, $6C, $E8, $87, $C4, $E0, $0F,
    $9F, $AF, $E0, $0C, $1E, $1F, $D1, $B3, $E3, $58, $F1, $E8, $85, $69, $6A, $84,
    $F1, $E3, $E8, $0E, $B0, $B1, $C1, $B4, $55, $E1, $67, $5B, $5C, $E8, $86, $C4,
    $E0, $0A, $BA, $E2, $BD, $AF, $9F, $9F, $9A, $9B, $E2, $65, $65, $54, $B1, $B1,
    $55, $00, $2E, $2F, $E5, $58, $00, $69, $6A, $E8, $85, $67, $68, $AB, $A5, $AA,
    $E0, $08, $64, $C9, $65, $CD, $B3, $B4, $B9, $CA, $B1, $55, $00, $6B, $6C, $E8,
    $86, $C4, $E0, $09, $BA, $BE, $BE, $BD, $EB, $83, $9A, $9B, $00, $C1, $65, $54,
    $B1, $B4, $C1, $B5, $EC, $82, $00, $54, $EC, $02, $B4, $00, $59, $5C, $5B, $E8,
    $84, $68, $00, $00, $A0, $9F, $A1, $65, $E4, $EA, $83, $64, $E7, $57, $B4, $C1,
    $B9, $CA, $55, $67, $5B, $5C, $E8, $85, $C4, $E0, $09, $BC, $BE, $BD, $AF, $E2,
    $9A, $9B, $00, $54, $B1, $B1, $B4, $C1, $B7, $C1, $B4, $B1, $B1, $ED, $04, $E2,
    $69, $6C, $6B, $E8, $84, $00, $C1, $AD, $E1, $E0, $88, $C5, $64, $CB, $B3, $E1,
    $C3, $B5, $00, $6B, $6C, $E8, $85, $C4, $E0, $09, $C5, $9A, $9B, $00, $54, $B4,
    $C1, $B9, $B4, $58, $00, $C1, $B3, $EC, $82, $ED, $83, $B4, $58, $59, $5C, $5B,
    $E8, $84, $68, $E1, $92, $93, $BA, $E0, $0E, $65, $CC, $B3, $B9, $B9, $B4, $B7,
    $C1, $58, $00, $67, $5B, $5C, $E8, $84, $C4, $A3, $E8, $0E, $9B, $00, $54, $B4,
    $C1, $B7, $B7, $58, $00, $0E, $0F, $00, $57, $B7, $E1, $B9, $CA, $58, $00, $69,
    $6C, $6B, $E8, $84, $00, $00, $92, $93, $9F, $BE, $E5, $54, $B1, $B9, $CA, $B2,
    $ED, $84, $EE, $82, $B4, $C1, $B5, $00, $00, $64, $CA, $6B, $6C, $E8, $84, $C4,
    $59, $C5, $5A, $E8, $87, $00, $00, $57, $E1, $B5, $00, $00, $C1, $1E, $1F, $D2,
    $B3, $B9, $E0, $81, $B4, $58, $00, $00, $67, $5B, $5C, $E8, $83, $68, $00, $92,
    $93, $9F, $BA, $E6, $57, $B7, $B7, $B4, $B4, $B9, $B9, $B2, $E4, $54, $B4, $B4,
    $E2, $64, $ED, $03, $59, $5C, $5B, $E8, $84, $C4, $69, $C5, $6A, $E8, $87, $E1,
    $00, $57, $E2, $0E, $0F, $00, $2E, $2F, $E3, $B4, $C1, $B5, $00, $C2, $6B, $6C,
    $E8, $83, $00, $AE, $93, $9F, $9F, $BE, $E6, $C2, $57, $B4, $C2, $B1, $C3, $B4,
    $B9, $E0, $85, $C2, $69, $6C, $6B, $E8, $84, $C4, $5C, $C5, $5B, $E8, $87, $5A,
    $E1, $00, $57, $58, $00, $1E, $1F, $D4, $54, $B4, $E7, $67, $5B, $5C, $E8, $82,
    $5A, $A0, $9F, $9F, $BA, $E2, $59, $5A, $E8, $85, $00, $57, $B7, $C1, $B9, $CA,
    $B4, $C2, $B9, $B9, $E2, $65, $C9, $67, $5B, $5C, $E8, $84, $C4, $6C, $C5, $6B,
    $E8, $87, $6A, $E2, $C2, $2E, $2F, $00, $54, $B1, $C1, $B4, $C1, $B9, $C9, $55,
    $E2, $00, $6B, $6C, $E8, $82, $6A, $E2, $BE, $E2, $69, $6A, $E8, $85, $00, $C7,
    $57, $E2, $E0, $83, $64, $CB, $6B, $6C, $E8, $84, $C4, $5B, $C5, $5C, $E8, $88,
    $5A, $E4, $C2, $B3, $B4, $C5, $B9, $C9, $55, $E1, $59, $5C, $5B, $E8, $82, $68,
    $E2, $BC, $E2, $67, $EE, $03, $E8, $82, $5A, $59, $E8, $86, $00, $57, $B7, $B9,
    $C9, $58, $E0, $81, $00, $EE, $82, $5C, $5B, $E8, $84, $C4, $6B, $C5, $6C, $E8,
    $88, $6A, $E4, $54, $B1, $B1, $B4, $B4, $B9, $C9, $B7, $B7, $D3, $B5, $E1, $69,
    $6C, $6B, $E8, $82, $00, $E2, $9F, $BC, $E1, $00, $EE, $03, $E8, $82, $6A, $69,
    $E8, $86, $00, $E8, $08, $EE, $82, $6C, $6B, $E8, $84, $C4, $5C, $C5, $5B, $E8,
    $88, $68, $E4, $B3, $B4, $C4, $58, $00, $00, $57, $E4, $59, $5C, $5B, $E8, $83,
    $5A, $E1, $AF, $CA, $E1, $67, $68, $67, $EF, $02, $E8, $89, $5A, $59, $E8, $87,
    $EF, $85, $E8, $83, $C4, $6C, $C5, $6B, $E8, $88, $00, $C4, $57, $E4, $58, $00,
    $0E, $0F, $ED, $03, $E1, $69, $6C, $6B, $E8, $83, $6A, $E0, $83, $C1, $AC, $00,
    $C2, $EF, $02, $E8, $89, $6A, $69, $E8, $87, $EF, $85, $E8, $83, $C4, $5B, $C7,
    $5C, $E8, $86, $5A, $59, $5A, $E2, $00, $57, $B7, $C1, $58, $00, $00, $1E, $1F,
    $ED, $02, $B4, $B4, $55, $67, $68, $E8, $85, $A0, $BA, $AF, $BB, $E1, $94, $95,
    $E2, $67, $5B, $5C, $E8, $9D, $C4, $6B, $C7, $6C, $E8, $86, $6A, $69, $6A, $E3,
    $C6, $2E, $2F, $D2, $E1, $B5, $DF, $A0, $BE, $C1, $E1, $9F, $94, $95, $ED, $82,
    $6B, $6C, $E8, $9D, $C4, $E0, $88, $5B, $5C, $E8, $87, $68, $E4, $59, $5A, $59,
    $5A, $EC, $04, $C1, $57, $B7, $58, $E0, $08, $BC, $BE, $AF, $BB, $E1, $9F, $94,
    $95, $E1, $67, $68, $E8, $82, $5B, $5C, $E8, $98, $C4, $E0, $88, $6B, $6C, $E8,
    $87, $00, $C4, $69, $6A, $69, $6A, $E6, $E8, $0A, $98, $99, $BC, $BE, $BE, $BB,
    $E1, $9F, $94, $95, $EF, $84, $00, $6B, $6C, $E8, $98, $C4, $5C, $E8, $0A, $5B,
    $E8, $85, $5A, $59, $E8, $83, $EC, $89, $E8, $84, $E1, $54, $B1, $C2, $B2, $98,
    $99, $E1, $BE, $BB, $E1, $9F, $94, $95, $E4, $67, $68, $E8, $98, $C4, $6C, $E8,
    $0A, $6B, $E8, $85, $6A, $69, $E8, $83, $EC, $89, $E8, $84, $E1, $B3, $B4, $B4,
    $B7, $B7, $B4, $B2, $98, $A3, $C2, $99, $BC, $BE, $BB, $94, $95, $E3, $E8, $1F,
    $E0, $8B, $5C, $5B, $E8, $99, $5A, $00, $57, $B7, $58, $D9, $B3, $B4, $B1, $C1,
    $B2, $00, $98, $99, $BC, $BE, $BB, $94, $A2, $C1, $95, $E0, $1F, $E0, $8B, $6C,
    $6B, $E8, $99, $6A, $00, $C2, $0E, $0F, $B6, $B7, $C1, $B4, $B4, $B1, $B2, $98,
    $99, $9F, $BC, $BE, $BD, $D9, $94, $A2, $E8, $1E, $5B, $E8, $0F, $5C, $E8, $96,
    $5A, $E2, $1E, $1F, $D3, $57, $B4, $C1, $B2, $98, $A3, $C2, $99, $9F, $BC, $BE,
    $C1, $BB, $9F, $E8, $1A, $6B, $E8, $0F, $6C, $E8, $96, $6A, $E2, $2E, $2F, $D1,
    $0E, $0F, $00, $B3, $E1, $58, $00, $00, $64, $64, $65, $98, $99, $9F, $9F, $BC,
    $BE, $BE, $E0, $1B, $5C, $E8, $0F, $5B, $E8, $97, $5A, $E1, $C3, $1E, $1F, $00,
    $57, $B7, $58, $DD, $64, $98, $A3, $C5, $99, $E3, $9A, $EE, $06, $E8, $0C, $6C,
    $E8, $0F, $6B, $E8, $97, $6A, $E5, $2E, $2F, $D7, $C3, $59, $5A, $E8, $83, $55,
    $98, $99, $E2, $A1, $EF, $07, $E8, $8B, $5B, $E8, $11, $5C, $E8, $96, $5A, $E4,
    $C4, $59, $5A, $59, $5A, $E4, $69, $6A, $E8, $83, $55, $55, $98, $99, $E1, $AC,
    $EF, $07, $E8, $8B, $6B, $E8, $11, $6C, $E8, $96, $6A, $E0, $09, $69, $6A, $69,
    $6A, $E4, $67, $5B, $5C, $E8, $82, $5A, $59, $5A, $98, $99, $9F, $94, $95, $EF,
    $06, $E8, $8B, $E8, $1B, $5C, $E8, $8E, $5A, $59, $E8, $87, $EE, $86, $E1, $00,
    $6B, $6C, $E8, $82, $6A, $69, $6A, $00, $98, $99, $94, $94, $95, $EF, $05, $E8,
    $8B, $E8, $1B, $6C, $E8, $8E, $6A, $69, $E8, $87, $EE, $86, $E2, $67, $68, $E8,
    $82, $5B, $5C, $5B, $5A, $00, $98, $99, $9F, $94, $9E, $ED, $03, $E8, $8D, $E0,
    $99, $5C, $E8, $9F, $68, $E2, $C4, $6B, $6C, $6B, $6A, $00, $00, $98, $99, $9F,
    $A1, $ED, $03, $E8, $8D, $E0, $99, $6C, $E8, $9F, $00, $C7, $67, $5B, $5C, $F0,
    $82, $5A, $A0, $E1, $59, $5C, $5B, $E8, $8D, $E8, $1B, $5C, $E8, $9E, $5A, $00,
    $54, $B1, $C2, $55, $00, $00, $6B, $6C, $F0, $82, $6A, $A0, $AF, $A1, $69, $6C,
    $6B, $E8, $8D, $E8, $1B, $6C, $E8, $9E, $6A, $54, $B9, $B7, $C1, $B9, $B4, $55,
    $00, $67, $68, $E8, $83, $E2, $EC, $05, $E8, $8A, $E0, $9B, $E8, $0E, $5C, $E8,
    $8F, $68, $B3, $B5, $00, $C1, $B6, $B4, $B4, $55, $EB, $02, $C2, $A0, $9F, $A1,
    $DF, $E8, $08, $E0, $9B, $E8, $0E, $6C, $E8, $8F, $00, $E1, $03, $04, $00, $00,
    $B6, $B7, $B5, $E0, $19, $E0, $AA, $C6, $5C, $E8, $88, $5A, $57, $58, $05, $06,
    $E1, $E8, $08, $74, $F1, $E0, $BB, $C6, $6C, $E8, $88, $6A, $00, $E8, $0D, $84,
    $F1, $E0, $10, $5C, $E8, $30, $5B, $E8, $89, $5A, $59, $E8, $8C, $AB, $9C, $AA,
    $EF, $0B, $E8, $84, $6C, $E8, $30, $6B, $E8, $89, $6A, $69, $E8, $8C, $A0, $9F,
    $A1, $EF, $0B, $E8, $84, $E0, $B1, $5C, $5B, $E8, $96, $68, $E2, $67, $EF, $09,
    $E8, $85, $E0, $B1, $6C, $6B, $E8, $96, $00, $A0, $AF, $A1, $00, $EF, $09, $E8,
    $85, $5B, $E8, $33, $5C, $E8, $94, $5A, $E0, $82, $59, $EF, $09, $E8, $85, $6B,
    $E8, $33, $6C, $E8, $94, $6A, $E2, $69, $EF, $09, $E8, $85, $5C, $E8, $33, $5B,
    $E8, $94, $68, $E2, $67, $EF, $09, $E8, $85, $E0, $B4, $6B, $6C, $E8, $93, $00,
    $E2, $00, $EF, $09, $E8, $85, $E0, $B4, $5C, $5B, $E8, $93, $5A, $E2, $59, $EF,
    $09, $E8, $85, $6C, $E8, $48, $6B, $6A, $E2, $69, $6C, $6B, $E8, $0D, $5B, $E8,
    $48, $5C, $68, $E2, $67, $5B, $5C, $E8, $0D
  ]
}

; Map piece 004B: 96 by 96 tiles; selection status is recorded per room load
dataStruct MapPiece004B, {
  width_and_flags = $BE,
  height_and_flags = $BE,
  compressed_tiles = [$74, $E8, $0A, $75, $E8, $85, $73, $1D, $A4, $00, $1A, $70, $EE, $05, $71,
    $16, $AC, $E8, $3D, $84, $E8, $0A, $85, $E8, $85, $00, $E3, $80, $EE, $05, $81, $E0, $3F, $75,
    $E8, $0A, $74, $E8, $85, $71, $E3, $72, $EE, $05, $73, $E0, $3F, $85, $E8, $0A, $84, $E8, $85,
    $81, $E3, $00, $EE, $05, $00, $E0, $3F, $74, $E8, $0A, $75, $E8, $85, $73, $E3, $70, $EE, $05,
    $71, $E0, $3F, $84, $E8, $0A, $85, $E8, $85, $00, $E3, $80, $EE, $05, $81, $E0, $3F, $75, $E8,
    $0A, $74, $E8, $85, $71, $E3, $72, $EE, $05, $73, $E0, $3F, $85, $E8, $0A, $84, $E8, $85, $81,
    $E3, $00, $EE, $05, $00, $E0, $3F, $74, $E8, $0A, $75, $E8, $85, $73, $E3, $70, $EE, $05, $71,
    $E0, $3F, $84, $E8, $0A, $85, $E8, $85, $00, $E3, $80, $EE, $05, $81, $E0, $3F, $75, $E8, $0A,
    $74, $E8, $85, $71, $E3, $72, $EE, $05, $73, $E0, $3F, $85, $E8, $0A, $84, $E8, $85, $81, $E3,
    $00, $EE, $05, $00, $E0, $3F, $74, $E8, $0A, $75, $E8, $85, $73, $E3, $70, $EE, $05, $71, $E0,
    $3F, $84, $E8, $0A, $85, $E8, $85, $00, $E3, $80, $EE, $05, $81, $11, $56, $E0, $3D, $75, $E8,
    $0A, $74, $E8, $85, $71, $E3, $72, $EE, $05, $73, $41, $11, $56, $E0, $3C, $85, $E8, $0A, $84,
    $E8, $85, $81, $E3, $00, $EE, $05, $00, $00, $41, $11, $56, $E0, $3B, $74, $E8, $0A, $75, $E8,
    $85, $73, $E3, $70, $EE, $05, $71, $00, $00, $41, $11, $48, $49, $3A, $F2, $48, $49, $56, $E0,
    $32, $84, $E8, $0A, $85, $E8, $85, $00, $E3, $80, $EE, $05, $81, $E1, $00, $41, $22, $23, $E8,
    $85, $11, $56, $E0, $31, $75, $E8, $0A, $74, $E8, $85, $71, $E3, $72, $74, $75, $73, $72, $E8,
    $82, $E2, $2D, $32, $33, $E8, $85, $21, $11, $48, $49, $48, $49, $56, $E0, $2C, $85, $E8, $0A,
    $84, $E8, $85, $81, $E3, $00, $84, $85, $D6, $2D, $34, $E0, $87, $31, $21, $EA, $83, $11, $56,
    $E0, $2B, $74, $E8, $0A, $75, $E8, $85, $73, $1D, $B9, $B9, $E1, $72, $73, $D1, $2B, $C2, $2D,
    $34, $24, $E0, $88, $31, $EA, $84, $11, $56, $E0, $2A, $84, $E8, $0A, $85, $E8, $85, $00, $E0,
    $84, $C2, $2D, $32, $33, $32, $33, $34, $24, $34, $4B, $4C, $E8, $85, $E0, $85, $31, $21, $11,
    $56, $E0, $29, $75, $E8, $0A, $74, $E8, $85, $71, $E6, $2D, $34, $22, $23, $22, $23, $24, $34,
    $4D, $AC, $AC, $B1, $C2, $AC, $AC, $4A, $E0, $85, $31, $21, $11, $3A, $F2, $56, $E0, $24, $85,
    $E8, $0A, $84, $E8, $85, $81, $E2, $2A, $F2, $34, $24, $70, $71, $E0, $82, $4D, $AC, $AC, $90,
    $E5, $AC, $4A, $F1, $4B, $4C, $E0, $81, $31, $21, $F1, $22, $23, $11, $56, $E0, $0A, $57, $48,
    $E8, $16, $74, $C6, $75, $E8, $89, $73, $E2, $31, $F2, $24, $34, $80, $81, $53, $4C, $4D, $83,
    $E1, $AC, $B0, $C2, $E2, $C2, $83, $83, $4A, $E0, $81, $31, $F1, $32, $33, $21, $11, $48, $49,
    $E8, $82, $56, $E3, $57, $14, $70, $71, $E8, $85, $E8, $0F, $84, $C6, $85, $E8, $89, $00, $E2,
    $21, $F2, $34, $20, $75, $73, $16, $AC, $82, $AC, $90, $90, $E2, $17, $E4, $90, $AC, $C1, $83,
    $4A, $E0, $85, $EA, $85, $22, $11, $48, $49, $48, $49, $14, $44, $80, $81, $E8, $85, $E8, $0F,
    $75, $C4, $74, $E8, $86, $73, $72, $E8, $82, $E3, $E0, $83, $44, $30, $85, $00, $16, $83, $AC,
    $90, $CA, $17, $E0, $84, $17, $C9, $EE, $03, $AC, $4A, $E0, $85, $EA, $84, $32, $21, $F1, $22,
    $23, $44, $94, $72, $74, $75, $E8, $84, $E8, $0F, $85, $C4, $84, $E8, $86, $00, $C4, $2D, $E1,
    $41, $F2, $20, $75, $74, $25, $3F, $56, $AC, $C3, $E0, $81, $C3, $E0, $81, $17, $AC, $90, $90,
    $D2, $4A, $F1, $4B, $4C, $E0, $86, $31, $F1, $32, $33, $2A, $94, $00, $84, $85, $E8, $84, $E8,
    $0F, $74, $C4, $75, $E8, $85, $73, $E2, $2B, $2B, $2D, $24, $E1, $BA, $62, $63, $BA, $30, $85,
    $84, $35, $41, $11, $9E, $9F, $56, $83, $E0, $0A, $E9, $85, $EE, $83, $4A, $E0, $8A, $31, $1A,
    $70, $75, $74, $E8, $86, $E8, $0D, $84, $C4, $85, $E8, $85, $00, $C1, $2D, $22, $F1, $34, $E2,
    $64, $65, $BA, $72, $73, $72, $73, $BA, $41, $AE, $AF, $11, $48, $49, $3A, $F2, $3A, $3D, $56,
    $AC, $C7, $E3, $83, $4A, $F1, $E8, $82, $E0, $84, $E1, $80, $85, $84, $E8, $86, $E8, $0D, $75,
    $C4, $74, $E8, $85, $71, $00, $2D, $24, $32, $F1, $E0, $83, $45, $CD, $45, $C2, $41, $22, $23,
    $E8, $85, $11, $56, $AC, $83, $82, $D2, $90, $E4, $EC, $02, $EB, $83, $4A, $4B, $54, $42, $43,
    $21, $1A, $72, $73, $E8, $85, $75, $74, $E0, $8D, $85, $C4, $84, $E8, $85, $81, $1D, $24, $34,
    $E0, $83, $1C, $AB, $C7, $E3, $1D, $32, $33, $E8, $85, $21, $11, $56, $AC, $83, $83, $82, $E0,
    $86, $AC, $17, $E4, $D9, $19, $00, $00, $41, $1A, $D6, $84, $85, $84, $85, $E0, $8C, $74, $C4,
    $75, $E8, $85, $73, $1D, $34, $E0, $83, $44, $1B, $00, $E8, $0A, $15, $1D, $E0, $87, $31, $21,
    $11, $48, $49, $E8, $83, $56, $E0, $87, $57, $9E, $9F, $48, $49, $14, $BA, $70, $71, $1A, $40,
    $C5, $72, $74, $75, $74, $75, $E0, $8B, $84, $C4, $85, $E8, $85, $00, $E0, $82, $42, $F1, $00,
    $E8, $0B, $15, $45, $2D, $E0, $88, $31, $21, $F1, $E8, $83, $11, $3A, $F2, $48, $49, $48, $49,
    $14, $AE, $AF, $42, $F1, $BA, $30, $81, $2A, $2B, $C4, $40, $00, $84, $85, $84, $85, $E0, $8B,
    $75, $C4, $74, $E8, $82, $73, $72, $73, $40, $E0, $81, $44, $00, $E8, $09, $15, $45, $2B, $C2,
    $2D, $34, $53, $4C, $4B, $E8, $84, $E0, $81, $31, $F1, $E8, $83, $21, $F1, $E8, $85, $44, $45,
    $C2, $15, $70, $75, $73, $21, $EF, $04, $22, $2A, $40, $72, $74, $75, $E8, $85, $C6, $85, $C4,
    $84, $E8, $82, $00, $C2, $2D, $44, $D7, $C2, $15, $45, $2D, $32, $33, $32, $33, $34, $24, $16,
    $83, $B0, $C3, $AC, $4A, $E0, $87, $31, $F1, $E8, $85, $21, $2A, $E2, $00, $80, $85, $BA, $31,
    $EF, $04, $32, $21, $2A, $00, $84, $85, $E8, $85, $C6, $74, $C4, $75, $74, $75, $73, $E2, $2D,
    $24, $BA, $E0, $09, $15, $15, $2D, $34, $22, $23, $22, $23, $24, $34, $16, $AC, $E1, $18, $E2,
    $AC, $4A, $E0, $8F, $31, $21, $1A, $45, $00, $00, $72, $74, $71, $E0, $86, $EF, $82, $72, $74,
    $75, $E8, $85, $C5, $84, $C4, $85, $84, $85, $00, $C1, $2D, $24, $34, $BA, $70, $71, $00, $15,
    $15, $2C, $D9, $2B, $C1, $2D, $34, $24, $E0, $84, $44, $5E, $56, $18, $18, $E0, $83, $C1, $4A,
    $F1, $E8, $83, $E0, $89, $31, $E3, $BA, $84, $81, $E0, $82, $70, $71, $70, $71, $EF, $82, $00,
    $84, $85, $E8, $85, $C5, $75, $C4, $74, $75, $74, $71, $40, $2D, $24, $34, $E0, $81, $80, $81,
    $15, $15, $2D, $32, $67, $67, $33, $32, $F1, $24, $70, $71, $20, $25, $43, $44, $BA, $41, $11,
    $9E, $9F, $56, $83, $82, $AC, $17, $CE, $82, $4A, $4B, $4B, $4C, $4C, $4B, $54, $42, $70, $71,
    $E0, $82, $AB, $C1, $72, $73, $41, $43, $42, $80, $81, $80, $81, $E0, $82, $70, $75, $74, $E8,
    $85, $C5, $85, $C4, $84, $85, $84, $81, $1D, $24, $34, $E0, $81, $70, $75, $73, $15, $2D, $34,
    $22, $E1, $23, $22, $F1, $34, $80, $81, $30, $35, $BA, $C2, $41, $AE, $AF, $11, $56, $AC, $83,
    $B0, $C2, $18, $E1, $17, $0F, $D1, $B0, $B0, $D1, $19, $00, $80, $81, $31, $2A, $45, $15, $00,
    $00, $BA, $C3, $72, $74, $75, $74, $71, $E0, $81, $80, $85, $84, $E8, $85, $C5, $74, $C4, $75,
    $74, $75, $73, $1D, $34, $E0, $81, $44, $80, $85, $BA, $EB, $82, $E0, $82, $20, $25, $20, $25,
    $70, $75, $74, $75, $73, $45, $C5, $41, $11, $48, $49, $3A, $F2, $56, $AC, $B0, $C1, $17, $AC,
    $18, $C1, $E1, $20, $75, $74, $25, $21, $1A, $45, $E0, $81, $C3, $BA, $BA, $84, $85, $84, $35,
    $41, $2A, $72, $73, $72, $74, $75, $E8, $83, $C5, $84, $C4, $85, $84, $85, $00, $E0, $81, $70,
    $71, $70, $75, $74, $25, $1D, $24, $34, $42, $E1, $30, $35, $30, $35, $80, $85, $84, $35, $BA,
    $E6, $45, $41, $22, $23, $E8, $83, $11, $56, $E2, $B0, $AC, $AC, $57, $9E, $9F, $14, $30, $85,
    $84, $35, $31, $E1, $70, $71, $E3, $C1, $72, $74, $75, $73, $BA, $21, $00, $C1, $84, $85, $E8,
    $83, $C5, $75, $C4, $74, $75, $74, $25, $E0, $81, $80, $81, $80, $85, $84, $35, $E0, $81, $44,
    $00, $E1, $72, $74, $75, $E8, $83, $73, $BA, $2B, $C2, $15, $C2, $2D, $32, $33, $E8, $83, $21,
    $11, $3A, $F2, $48, $49, $14, $AE, $AF, $44, $72, $73, $72, $73, $21, $2A, $45, $80, $81, $70,
    $71, $00, $C2, $BA, $84, $85, $BA, $00, $31, $2A, $D1, $72, $74, $75, $E8, $84, $C3, $85, $C4,
    $84, $85, $84, $35, $1D, $70, $75, $73, $75, $74, $75, $73, $1D, $44, $00, $C2, $BA, $84, $85,
    $E8, $83, $BA, $2D, $32, $67, $67, $33, $2A, $F2, $34, $E0, $85, $31, $21, $EB, $85, $44, $45,
    $C1, $BA, $C2, $31, $21, $2A, $72, $73, $80, $81, $E0, $83, $AB, $72, $73, $D1, $21, $21, $1A,
    $00, $00, $84, $85, $E8, $84, $C3, $74, $C4, $75, $74, $75, $73, $1D, $80, $85, $84, $E8, $82,
    $BA, $1D, $00, $AB, $C3, $72, $74, $75, $74, $75, $73, $1D, $24, $22, $E1, $23, $21, $32, $32,
    $34, $24, $E0, $82, $91, $92, $E0, $81, $31, $EB, $82, $E8, $82, $1A, $E2, $C3, $41, $31, $21,
    $BA, $BA, $72, $73, $E0, $83, $00, $BA, $BA, $00, $15, $31, $31, $2A, $00, $70, $75, $74, $E8,
    $84, $C3, $84, $C4, $85, $84, $85, $00, $1D, $72, $74, $75, $E8, $82, $25, $E2, $CB, $BA, $84,
    $85, $84, $85, $BA, $1D, $34, $E0, $83, $31, $22, $F1, $34, $4B, $4C, $4B, $A1, $A2, $4C, $E0,
    $87, $E7, $45, $21, $31, $1A, $15, $BA, $BA, $E0, $84, $C1, $15, $15, $E0, $81, $21, $1A, $80,
    $85, $84, $E8, $84, $C3, $75, $C4, $74, $75, $74, $71, $1D, $00, $84, $85, $E8, $82, $35, $1D,
    $BC, $E0, $84, $AB, $72, $74, $75, $74, $71, $E1, $42, $E1, $43, $E0, $81, $F1, $4D, $AC, $C4,
    $4A, $E0, $81, $91, $92, $E0, $82, $2A, $45, $15, $70, $71, $00, $C2, $E0, $81, $1A, $BA, $AB,
    $C6, $15, $15, $2D, $E0, $81, $31, $1A, $72, $74, $75, $E8, $84, $C3, $85, $C4, $84, $85, $84,
    $81, $1D, $70, $75, $74, $E8, $82, $73, $E1, $BC, $E4, $BA, $84, $85, $84, $81, $1D, $44, $00,
    $E1, $00, $41, $53, $4C, $4D, $AC, $83, $C9, $90, $AC, $82, $AC, $4A, $4B, $A1, $A2, $4C, $4B,
    $54, $21, $2A, $15, $80, $81, $E3, $41, $31, $2A, $BA, $15, $C7, $2D, $24, $E0, $83, $00, $84,
    $85, $E8, $84, $C3, $74, $C4, $75, $74, $75, $73, $1D, $80, $85, $84, $E8, $82, $BA, $40, $0D,
    $BC, $BC, $E3, $AB, $72, $74, $75, $73, $1D, $BC, $00, $C3, $3F, $56, $AC, $83, $E2, $AC, $90,
    $AC, $0E, $0F, $D4, $19, $31, $21, $1A, $72, $74, $71, $E2, $00, $41, $21, $2A, $2B, $C2, $40,
    $40, $2B, $F1, $24, $34, $E0, $83, $70, $75, $74, $E8, $84, $C3, $84, $C4, $85, $84, $85, $00,
    $1D, $72, $74, $75, $E8, $82, $25, $40, $40, $0D, $BC, $BC, $E3, $BA, $84, $85, $BA, $E6, $41,
    $11, $56, $AC, $C3, $E1, $1E, $1F, $90, $AC, $C1, $83, $19, $21, $31, $1A, $BA, $84, $81, $E2,
    $70, $71, $31, $21, $23, $22, $23, $22, $6B, $6B, $22, $23, $24, $34, $E0, $84, $80, $85, $84,
    $E8, $84, $C3, $75, $C4, $74, $75, $74, $71, $1D, $00, $84, $85, $E8, $82, $35, $BA, $40, $40,
    $0D, $BC, $BC, $E2, $AB, $72, $73, $E2, $BC, $E3, $00, $41, $11, $48, $49, $56, $E1, $C2, $90,
    $AC, $0E, $0F, $E0, $85, $45, $72, $73, $E2, $80, $81, $21, $31, $33, $32, $33, $32, $6A, $6A,
    $32, $33, $34, $E0, $85, $72, $74, $75, $E8, $84, $C3, $85, $C4, $84, $85, $84, $81, $1D, $70,
    $75, $74, $E8, $83, $25, $10, $40, $40, $0D, $E4, $BA, $BA, $40, $BA, $0D, $BC, $E4, $00, $41,
    $F1, $16, $AC, $83, $0E, $0F, $E2, $1E, $1F, $82, $AC, $3E, $41, $E0, $81, $45, $BA, $BA, $E2,
    $72, $73, $E0, $85, $E1, $E0, $83, $44, $41, $21, $E1, $00, $84, $85, $E8, $84, $C3, $74, $C4,
    $75, $74, $75, $73, $1D, $80, $85, $84, $E8, $83, $35, $BA, $10, $40, $1D, $00, $E3, $45, $45,
    $40, $40, $1D, $BC, $70, $71, $E3, $C2, $3F, $E0, $81, $1E, $1F, $D5, $57, $14, $00, $41, $E1,
    $AB, $C3, $BA, $BA, $41, $E0, $89, $44, $00, $00, $31, $21, $1A, $70, $75, $74, $E8, $84, $C3,
    $84, $C4, $85, $84, $85, $00, $1D, $72, $74, $75, $E8, $83, $73, $BA, $E0, $81, $E1, $C3, $E1,
    $45, $E1, $BA, $80, $81, $E6, $11, $56, $82, $82, $AC, $E0, $82, $C1, $57, $14, $44, $70, $71,
    $E6, $C2, $41, $43, $42, $43, $42, $E1, $42, $43, $44, $00, $C1, $41, $E0, $81, $80, $85, $84,
    $E8, $84, $C3, $75, $C4, $74, $75, $74, $71, $1D, $00, $84, $85, $E8, $83, $BA, $10, $E1, $2D,
    $E4, $00, $E1, $45, $1D, $20, $75, $74, $71, $E5, $41, $11, $56, $AC, $83, $17, $D2, $57, $14,
    $44, $00, $80, $81, $E1, $00, $E8, $0A, $94, $7B, $7B, $A4, $EC, $85, $41, $1A, $72, $74, $75,
    $E8, $84, $C3, $85, $C4, $84, $85, $84, $81, $1D, $70, $75, $74, $E8, $83, $25, $40, $40, $2D,
    $14, $E5, $00, $E2, $30, $85, $84, $81, $EE, $86, $41, $11, $56, $E0, $81, $C1, $57, $14, $70,
    $71, $70, $75, $73, $E5, $ED, $02, $E8, $82, $E7, $ED, $84, $1A, $00, $84, $85, $E8, $84, $C3,
    $E0, $85, $75, $74, $75, $73, $1D, $80, $85, $84, $E8, $83, $35, $40, $2D, $14, $24, $E6, $00,
    $E1, $72, $74, $75, $74, $71, $70, $E8, $82, $EE, $82, $41, $11, $48, $49, $9E, $9F, $14, $44,
    $80, $81, $80, $81, $BA, $E5, $ED, $03, $30, $35, $BA, $94, $E3, $94, $BA, $30, $35, $ED, $82,
    $1A, $70, $75, $74, $E8, $84, $C3, $E0, $85, $85, $84, $85, $00, $1D, $72, $74, $75, $E8, $83,
    $73, $1D, $14, $24, $34, $E0, $09, $BA, $84, $85, $84, $81, $80, $E8, $82, $EF, $03, $41, $F1,
    $AE, $AF, $44, $BA, $72, $73, $72, $73, $0A, $40, $E3, $70, $75, $74, $E8, $82, $73, $0A, $F1,
    $40, $40, $D9, $0D, $72, $73, $72, $74, $71, $1A, $80, $85, $84, $E8, $84, $C3, $74, $C5, $75,
    $74, $71, $1D, $00, $84, $85, $E8, $83, $00, $1D, $24, $34, $44, $E0, $08, $40, $0D, $72, $73,
    $E8, $82, $74, $75, $74, $71, $45, $C7, $BA, $C2, $0A, $40, $45, $45, $E2, $80, $85, $84, $E8,
    $82, $0A, $40, $C6, $0D, $00, $00, $80, $81, $1A, $72, $74, $75, $E8, $84, $C3, $84, $C5, $85,
    $84, $81, $E1, $72, $74, $75, $E8, $82, $25, $1D, $34, $44, $00, $70, $71, $E7, $40, $0D, $BA,
    $C2, $84, $85, $84, $81, $AB, $E8, $08, $E1, $0A, $40, $45, $45, $00, $C2, $72, $74, $75, $74,
    $75, $EE, $03, $C5, $BA, $0D, $20, $75, $73, $1A, $00, $84, $85, $E8, $84, $C3, $75, $C5, $74,
    $75, $73, $1D, $BC, $00, $84, $85, $E8, $82, $35, $1D, $44, $BC, $00, $80, $81, $E6, $45, $40,
    $40, $0C, $0C, $0D, $BA, $72, $74, $75, $74, $71, $70, $E8, $82, $00, $EA, $02, $25, $BA, $0A,
    $40, $45, $ED, $02, $C2, $BA, $84, $85, $84, $85, $1A, $45, $C6, $00, $BA, $1D, $30, $35, $00,
    $1A, $70, $75, $74, $E8, $84, $C3, $85, $C5, $84, $85, $00, $40, $0D, $BC, $72, $73, $E8, $83,
    $EC, $02, $70, $75, $74, $71, $70, $71, $E2, $00, $45, $45, $40, $C2, $0D, $BA, $84, $85, $84,
    $81, $80, $E8, $82, $00, $80, $81, $30, $35, $0A, $40, $45, $EB, $82, $AB, $C2, $70, $75, $74,
    $75, $73, $E1, $00, $C3, $70, $71, $70, $25, $BA, $72, $73, $E1, $80, $85, $84, $E8, $84, $C3,
    $74, $C5, $75, $74, $71, $70, $71, $0D, $E9, $82, $70, $25, $BA, $40, $40, $0D, $80, $85, $84,
    $81, $80, $81, $E3, $00, $45, $C2, $40, $40, $0D, $72, $73, $E8, $85, $BA, $EA, $03, $1A, $45,
    $E1, $72, $73, $E3, $80, $85, $84, $85, $00, $E6, $80, $81, $80, $35, $BA, $00, $00, $0A, $40,
    $72, $74, $75, $E8, $84, $C3, $84, $C5, $85, $84, $81, $80, $81, $1D, $E9, $82, $80, $35, $BA,
    $10, $40, $1D, $72, $74, $75, $E8, $82, $71, $E3, $C2, $45, $45, $40, $40, $0C, $E8, $0B, $45,
    $E2, $BA, $BA, $D2, $70, $75, $74, $75, $73, $BA, $E5, $ED, $85, $00, $0A, $40, $40, $00, $84,
    $85, $E8, $84, $C3, $75, $C5, $74, $E8, $82, $73, $1D, $EA, $83, $74, $25, $10, $10, $40, $0D,
    $84, $85, $E8, $82, $81, $BC, $BC, $E4, $00, $45, $45, $40, $E8, $0C, $E1, $AB, $C5, $80, $85,
    $84, $85, $BA, $E6, $ED, $83, $00, $1D, $0A, $40, $C1, $70, $75, $74, $E8, $83, $C4, $85, $C5,
    $84, $E8, $82, $00, $1D, $EA, $83, $84, $35, $E2, $40, $0D, $73, $72, $E8, $82, $BA, $C1, $E2,
    $70, $71, $00, $45, $E8, $0E, $00, $70, $71, $E8, $84, $75, $74, $75, $73, $BA, $0A, $EF, $82,
    $C1, $ED, $86, $40, $C2, $80, $85, $84, $E8, $83, $C4, $74, $C5, $75, $E8, $82, $71, $1D, $72,
    $EB, $84, $25, $20, $25, $40, $40, $0B, $C4, $0D, $BA, $BA, $E1, $80, $81, $D3, $E0, $0D, $80,
    $81, $E8, $84, $85, $84, $85, $BA, $0A, $EF, $02, $C2, $ED, $85, $40, $40, $70, $71, $70, $75,
    $74, $E8, $83, $C5, $84, $C5, $85, $E8, $82, $81, $40, $0D, $EB, $84, $35, $30, $35, $E1, $C6,
    $0D, $BA, $BA, $20, $75, $74, $71, $70, $E8, $8F, $75, $74, $E8, $86, $73, $0A, $45, $45, $00,
    $C2, $BA, $72, $73, $72, $73, $0A, $40, $C1, $80, $81, $80, $85, $84, $E8, $83, $C5, $72, $C5,
    $73, $E8, $83, $40, $40, $0D, $74, $75, $E8, $84, $25, $20, $E8, $84, $E1, $40, $0D, $BA, $30,
    $85, $84, $81, $80, $E8, $8F, $85, $84, $E8, $86, $0A, $45, $45, $00, $C1, $BC, $BA, $0A, $0B,
    $C2, $40, $70, $71, $70, $75, $74, $E8, $85, $C6, $00, $E8, $0D, $0D, $85, $84, $E8, $83, $35,
    $30, $E8, $84, $BA, $E1, $40, $0C, $C7, $0D, $74, $75, $E8, $87, $73, $72, $E8, $87, $0A, $45,
    $45, $AB, $C1, $BC, $BC, $0A, $40, $C4, $80, $81, $80, $85, $84, $E8, $85, $C6, $E0, $0E, $00,
    $74, $75, $E8, $8A, $25, $BA, $E1, $E8, $09, $0D, $85, $84, $E8, $86, $BA, $0A, $0B, $C6, $45,
    $45, $AB, $AB, $70, $71, $BC, $0A, $40, $C2, $70, $71, $70, $75, $74, $E8, $83, $E8, $0B, $E0,
    $0F, $0D, $85, $84, $E8, $89, $35, $BA, $45, $E8, $0A, $40, $0D, $72, $74, $75, $E8, $83, $73,
    $0A, $EF, $84, $C4, $00, $70, $71, $80, $81, $BC, $1A, $E3, $80, $81, $80, $85, $84, $E8, $83,
    $E8, $0B, $E0, $0F, $40, $0B, $F1, $72, $74, $75, $74, $75, $73, $72, $E8, $82, $45, $E8, $0C,
    $40, $0D, $84, $85, $E8, $83, $0A, $45, $45, $70, $71, $00, $C6, $80, $81, $72, $73, $E2, $70,
    $71, $70, $75, $74, $E8, $85, $E0, $9C, $C3, $0D, $84, $85, $84, $85, $BA, $C3, $EF, $85, $C6,
    $45, $45, $40, $0B, $C4, $45, $45, $00, $80, $81, $D1, $BA, $CC, $72, $73, $BA, $BA, $AB, $E1,
    $80, $81, $80, $85, $84, $E8, $85, $E0, $8C, $71, $E8, $0A, $70, $E8, $84, $40, $C1, $0D, $73,
    $72, $73, $AB, $C4, $E4, $ED, $05, $C1, $45, $C7, $70, $F2, $E0, $87, $BA, $BA, $AB, $AB, $0A,
    $40, $70, $75, $74, $E8, $87, $E0, $8D, $81, $E8, $0A, $80, $E8, $84, $E2, $40, $0D, $BA, $BA,
    $AB, $00, $E8, $08, $BC, $C6, $AB, $E6, $00, $80, $81, $BA, $C1, $AB, $C7, $BC, $0A, $40, $40,
    $80, $85, $84, $E8, $87, $E0, $8D, $75, $E8, $0B, $74, $E8, $83, $71, $70, $71, $70, $25, $0D,
    $BA, $BC, $E0, $08, $BC, $BC, $0A, $0C, $C2, $0D, $BC, $BA, $EF, $85, $C1, $72, $73, $AB, $AB,
    $BC, $E8, $08, $0A, $40, $40, $70, $75, $74, $E8, $87, $E0, $8E, $85, $E8, $0B, $84, $E8, $83,
    $81, $80, $81, $80, $35, $40, $0D, $E6, $BC, $C2, $0A, $40, $C4, $0D, $BC, $BC, $E6, $BA, $BA,
    $BC, $BC, $BC, $0A, $0B, $C6, $40, $C1, $80, $85, $84, $E8, $87, $E0, $8E, $74, $E8, $0B, $75,
    $E8, $88, $71, $1D, $E5, $BC, $BC, $0A, $F1, $40, $C6, $0D, $BC, $BC, $C5, $AB, $AB, $D1, $0A,
    $40, $40, $E8, $09, $72, $74, $75, $E8, $87, $E8, $0E, $84, $E8, $0B, $85, $E8, $88, $81, $E5,
    $BC, $BC, $0A, $40, $E8, $0A, $0D, $E6, $C2, $0A, $EF, $83, $C1, $94, $C5, $00, $84, $85, $E8,
    $87, $E8, $0E, $75, $E8, $0B, $74, $E8, $88, $73, $E4, $D9, $0A, $40, $C2, $70, $71, $E8, $85,
    $40, $40, $0B, $0C, $E8, $87, $40, $40, $70, $71, $E8, $8A, $75, $74, $E8, $87, $E8, $0E, $85,
    $E8, $0B, $84, $E8, $88, $00, $1D, $BA, $D1, $BA, $BC, $0A, $40, $C3, $80, $81, $E8, $85, $EE,
    $04, $E8, $08, $80, $81, $E8, $8A, $85, $84, $E8, $87, $E8, $0E, $74, $E8, $0B, $75, $E8, $88,
    $71, $E4, $0A, $40, $C1, $70, $71, $70, $75, $74, $E8, $85, $71, $70, $E8, $8B, $75, $74, $E8,
    $93, $E0, $8F, $84, $E8, $0B, $85, $E8, $88, $81, $E4, $1A, $E2, $80, $81, $80, $85, $84, $E8,
    $85, $81, $80, $E8, $8B, $85, $84, $E8, $93, $E0, $8F, $75, $E8, $0B, $74, $E8, $88, $73, $E7,
    $70, $EF, $04, $E8, $A8, $E0, $90, $85, $E8, $0B, $84, $E8, $88, $00, $E1, $B9, $B9, $E3, $80,
    $EF, $04, $E8, $A8, $E0, $90, $74, $E8, $0B, $75, $E8, $88, $71, $E0, $86, $70, $EF, $05, $E8,
    $95, $E8, $09, $EF, $85, $75, $74, $E0, $91, $84, $E8, $0B, $85, $E8, $88, $81, $E6, $80, $EF,
    $05, $E8, $95, $E8, $23, $75, $E8, $0B, $74, $E8, $88, $73, $E6, $72, $EF, $05, $E8, $82, $E8,
    $36, $85, $E8, $0B, $84, $E8, $88, $00, $E5, $D1, $EF, $05, $E8, $82, $E8, $36, $74, $E8, $0B,
    $75, $E8, $88, $71, $E0, $86, $70, $EF, $05, $75, $74, $E0, $B7, $84, $E8, $0B, $85, $E8, $88,
    $81, $E6, $80, $EF, $05, $85, $84, $E0, $B7, $75, $E8, $0B, $74, $E8, $88, $73, $E6, $72, $EF,
    $05, $74, $75, $E8, $37, $85, $E8, $0B, $84, $E8, $88, $00, $E5, $D1, $EF, $05, $84, $85, $E8,
    $37, $74, $E8, $0B, $75, $E8, $88, $71, $E0, $86, $70, $EF, $05, $75, $74, $E8, $37, $84, $E8,
    $0B, $85, $E8, $88, $81, $E6, $80, $EF, $05, $85, $84, $E8, $37]
}

; Map piece 004C: 96 by 96 tiles; selection status is recorded per room load
dataStruct MapPiece004C, {
  width_and_flags = $BE,
  height_and_flags = $BE,
  compressed_tiles = [$36, $E8, $1E, $00, $96, $E8, $3D, $63, $E8, $12, $E0, $4B, $E0, $9F, $36,
    $E0, $56, $62, $C4, $63, $C1, $E0, $FF, $E0, $1E, $63, $E8, $12, $E0, $4B, $E0, $DF, $E0, $17,
    $62, $C4, $63, $C1, $E0, $FF, $E0, $1E, $63, $E8, $12, $E0, $4B, $E0, $DF, $E0, $17, $62, $C4,
    $63, $C1, $E0, $FF, $E0, $1E, $63, $E8, $12, $E0, $0C, $73, $E0, $DE, $36, $73, $E0, $54, $62,
    $C3, $63, $C1, $ED, $02, $73, $E0, $DD, $C1, $90, $91, $98, $99, $99, $9A, $90, $91, $83, $E0,
    $32, $63, $E8, $12, $E0, $0F, $C1, $A8, $A9, $A9, $AA, $00, $C1, $83, $E0, $D3, $51, $CA, $7B,
    $7C, $7C, $7D, $E2, $00, $90, $91, $90, $91, $83, $E0, $44, $62, $C1, $63, $E8, $83, $51, $51,
    $E0, $83, $6B, $6C, $6C, $6D, $E3, $C4, $83, $E0, $2B, $BE, $E8, $14, $E0, $8B, $C3, $E0, $87,
    $C5, $83, $E0, $2A, $63, $E8, $12, $E0, $83, $36, $62, $EB, $05, $C2, $75, $A0, $A1, $8B, $8C,
    $8C, $8D, $A0, $A1, $74, $E6, $00, $83, $88, $89, $89, $8A, $E0, $25, $36, $E8, $20, $75, $96,
    $C1, $9B, $9C, $9C, $9D, $EB, $02, $74, $E6, $00, $98, $99, $99, $9A, $73, $E0, $41, $1C, $1D,
    $D1, $75, $96, $E8, $0A, $A0, $A1, $A0, $A1, $74, $E2, $A8, $A9, $A9, $AA, $00, $73, $E0, $0A,
    $82, $00, $E8, $16, $E0, $1C, $2C, $2D, $36, $77, $96, $A7, $C9, $4E, $5D, $5D, $4F, $E4, $C1,
    $A7, $A7, $96, $74, $E1, $7B, $7C, $7C, $7D, $00, $00, $90, $91, $90, $98, $9A, $73, $E3, $82,
    $00, $2C, $E8, $16, $63, $E8, $12, $E7, $2E, $CA, $A3, $A6, $96, $4E, $5D, $C2, $5F, $E1, $EB,
    $83, $4F, $96, $96, $A7, $96, $74, $00, $6B, $6C, $6C, $6D, $E1, $C2, $A8, $AA, $00, $90, $91,
    $36, $E8, $38, $63, $E1, $96, $96, $5D, $C1, $5F, $96, $96, $4E, $EB, $02, $C2, $4F, $96, $96,
    $C1, $74, $E0, $85, $C2, $7B, $EB, $03, $E0, $1B, $E0, $8E, $62, $E8, $82, $E0, $0A, $C1, $83,
    $E1, $E8, $09, $5E, $E1, $5D, $4F, $EC, $03, $8B, $8C, $8C, $8D, $74, $E3, $6B, $6D, $E6, $62,
    $E8, $16, $E0, $96, $60, $E9, $04, $C3, $6E, $6F, $83, $A7, $96, $88, $89, $89, $8A, $88, $8A,
    $96, $96, $5E, $E1, $5D, $E3, $9B, $9C, $9C, $9D, $96, $74, $E0, $B1, $E0, $0A, $60, $65, $CC,
    $36, $7E, $7F, $00, $90, $91, $98, $99, $99, $9A, $98, $9A, $73, $96, $C1, $5E, $5D, $C4, $4F,
    $96, $96, $A7, $96, $A0, $A1, $A1, $8B, $8D, $74, $E0, $1D, $E0, $98, $E1, $62, $63, $62, $63,
    $EF, $06, $A8, $A9, $A9, $AA, $A8, $AA, $00, $73, $96, $A7, $A6, $96, $5E, $E3, $5F, $E1, $4E,
    $5D, $5D, $4F, $96, $9B, $9D, $96, $78, $79, $E0, $31, $4B, $4C, $C2, $4D, $EF, $89, $7B, $7C,
    $7C, $7D, $7B, $7D, $00, $00, $73, $96, $A7, $A7, $A6, $DD, $81, $C9, $5E, $5D, $4F, $DB, $00,
    $64, $E2, $62, $63, $E8, $84, $E8, $10, $E0, $15, $5B, $35, $C2, $5C, $E5, $50, $CA, $6B, $6C,
    $6C, $6D, $6B, $6D, $E1, $00, $90, $91, $E8, $83, $73, $88, $89, $89, $8A, $E1, $C1, $82, $6E,
    $6F, $90, $91, $00, $65, $E0, $9A, $63, $E8, $0C, $E5, $61, $E7, $50, $C9, $50, $51, $E0, $8B,
    $C7, $98, $99, $99, $9A, $90, $91, $90, $91, $00, $7E, $7F, $D2, $65, $65, $E0, $08, $E0, $A1,
    $51, $51, $61, $61, $41, $AB, $AC, $C2, $AD, $51, $E0, $84, $C1, $76, $77, $8B, $8C, $8C, $8D,
    $8B, $8D, $74, $E0, $08, $A8, $A9, $A9, $AA, $EC, $04, $36, $E8, $1F, $E0, $8A, $62, $63, $E2,
    $61, $C1, $51, $C9, $EC, $02, $E8, $0A, $A2, $A7, $9B, $9C, $9C, $9D, $9B, $9D, $96, $74, $E7,
    $7B, $7C, $7C, $7D, $E1, $36, $C2, $50, $CB, $62, $63, $E0, $08, $62, $E0, $0E, $65, $E8, $0E,
    $E2, $50, $50, $43, $E2, $51, $E0, $0A, $A3, $4E, $5D, $C1, $4F, $96, $C1, $74, $E6, $6B, $6C,
    $6C, $6D, $E5, $E0, $A9, $64, $C4, $E1, $43, $36, $E8, $0F, $00, $83, $96, $96, $5E, $5D, $5D,
    $DA, $84, $A0, $A1, $E8, $83, $74, $E0, $89, $C3, $62, $63, $D3, $1D, $1C, $1D, $1C, $EE, $03,
    $E8, $0D, $60, $E8, $0E, $E1, $36, $E0, $08, $0E, $1E, $2C, $2D, $2C, $2D, $36, $65, $36, $00,
    $6E, $6F, $73, $A7, $A6, $E2, $C5, $A6, $96, $8B, $8C, $8C, $8D, $78, $79, $00, $2D, $1B, $E1,
    $50, $CF, $2D, $2C, $2D, $2C, $E0, $91, $E0, $0F, $C1, $E0, $08, $0E, $1E, $2E, $36, $EF, $82,
    $64, $C1, $00, $7E, $7F, $00, $73, $96, $A7, $88, $89, $89, $8A, $96, $4E, $5D, $5D, $4F, $96,
    $9B, $9C, $9C, $9D, $92, $93, $61, $61, $2B, $E0, $84, $36, $62, $63, $60, $C5, $EF, $86, $E8,
    $1B, $63, $CD, $1D, $1C, $F1, $2E, $ED, $05, $C5, $00, $90, $91, $98, $99, $99, $9A, $83, $96,
    $5E, $5D, $C1, $5F, $96, $C1, $E3, $61, $1B, $E4, $C3, $60, $62, $63, $ED, $88, $E0, $0A, $63,
    $E8, $08, $E1, $1E, $2E, $D2, $64, $CD, $2D, $2C, $F1, $EB, $02, $62, $63, $E0, $08, $C1, $A8,
    $A9, $A9, $AA, $00, $83, $88, $89, $89, $8A, $96, $96, $82, $6E, $6F, $00, $E2, $2B, $E0, $08,
    $C1, $E0, $82, $C1, $36, $62, $63, $CF, $C4, $E0, $8B, $2E, $CB, $E6, $61, $C4, $60, $C1, $E5,
    $50, $51, $E2, $7B, $7C, $7C, $7D, $00, $00, $98, $99, $99, $9A, $90, $91, $00, $7E, $7F, $E3,
    $61, $E0, $0A, $62, $63, $62, $63, $E0, $90, $E0, $0A, $2E, $EE, $0B, $46, $C5, $63, $EF, $87,
    $E0, $83, $6B, $6C, $6C, $6D, $E1, $A8, $A9, $A9, $AA, $EE, $02, $36, $C1, $62, $63, $62, $63,
    $E6, $4B, $4C, $C1, $4D, $ED, $86, $36, $E0, $97, $BB, $36, $63, $C2, $E2, $4B, $4C, $4C, $4D,
    $E0, $84, $61, $EE, $02, $E0, $09, $E0, $85, $EA, $85, $E3, $C6, $62, $63, $D1, $5B, $35, $C1,
    $5C, $EC, $02, $51, $E0, $8F, $63, $E8, $08, $EF, $85, $36, $64, $36, $41, $36, $5B, $35, $35,
    $5C, $E0, $84, $47, $E0, $09, $75, $A0, $A1, $8B, $8C, $8C, $8D, $74, $00, $6B, $6C, $6C, $6D,
    $E0, $0C, $C1, $62, $63, $E4, $E0, $81, $51, $CF, $E8, $13, $62, $63, $C3, $E1, $61, $41, $AB,
    $AC, $AC, $AD, $36, $61, $E0, $8B, $00, $75, $96, $96, $81, $9B, $9C, $9C, $9D, $96, $74, $E0,
    $85, $36, $36, $50, $CC, $51, $CA, $65, $E0, $86, $EE, $04, $E8, $21, $61, $C1, $41, $EB, $02,
    $46, $E0, $08, $37, $C9, $75, $96, $96, $A7, $81, $81, $D9, $A6, $C9, $8B, $8C, $8C, $8D, $78,
    $E0, $88, $50, $CA, $64, $C9, $AB, $AC, $C1, $AD, $EF, $83, $C3, $62, $E8, $0A, $E0, $0B, $E0,
    $84, $63, $E1, $51, $C9, $41, $E1, $DD, $41, $4B, $4C, $4C, $4D, $E1, $73, $96, $A7, $A7, $5E,
    $5D, $4F, $96, $96, $70, $71, $9B, $9C, $9C, $9D, $92, $93, $00, $00, $E5, $36, $51, $CF, $E8,
    $15, $63, $E8, $08, $E0, $86, $64, $C9, $61, $51, $52, $61, $E2, $46, $C1, $47, $61, $61, $5B,
    $35, $35, $5C, $E1, $36, $73, $96, $C1, $5E, $5D, $5D, $4F, $80, $81, $EC, $02, $96, $A7, $E2,
    $00, $62, $63, $E3, $E8, $29, $62, $E0, $84, $F1, $36, $36, $E0, $81, $E2, $42, $61, $60, $C1,
    $D9, $AB, $AC, $AC, $AD, $36, $50, $C9, $90, $91, $73, $96, $5E, $5D, $5D, $4F, $96, $96, $70,
    $71, $96, $E0, $83, $00, $E0, $85, $E8, $30, $64, $51, $D1, $E3, $36, $61, $46, $47, $61, $60,
    $61, $50, $EC, $82, $36, $51, $EA, $83, $00, $96, $A7, $70, $71, $DA, $80, $81, $A6, $E5, $62,
    $63, $E0, $15, $62, $E0, $1C, $65, $65, $51, $D9, $61, $41, $D1, $52, $61, $61, $36, $61, $61,
    $36, $EE, $82, $C1, $51, $50, $61, $61, $E1, $96, $80, $96, $4E, $5D, $C1, $4F, $96, $72, $00,
    $61, $61, $C1, $36, $4B, $F1, $36, $62, $63, $E0, $0B, $61, $E0, $8F, $63, $E8, $08, $E7, $36,
    $65, $CA, $50, $61, $D1, $42, $61, $43, $D9, $61, $60, $EC, $82, $36, $4B, $F1, $51, $E1, $73,
    $A6, $A6, $96, $5E, $E1, $5F, $96, $72, $00, $E5, $5B, $35, $5C, $D9, $51, $50, $E0, $09, $61,
    $52, $61, $E0, $0E, $E0, $8A, $62, $63, $C5, $51, $E2, $52, $E2, $C1, $EC, $82, $E2, $C1, $41,
    $5B, $35, $5C, $36, $51, $00, $00, $73, $96, $A7, $CB, $72, $00, $00, $61, $C3, $51, $E4, $E8,
    $0B, $51, $61, $52, $61, $E0, $18, $C6, $64, $CB, $61, $61, $4B, $4C, $C1, $4D, $EC, $03, $C3,
    $AB, $F1, $36, $36, $36, $00, $00, $73, $96, $C2, $72, $00, $2E, $61, $C4, $E0, $83, $40, $EC,
    $84, $41, $E6, $36, $ED, $82, $D9, $62, $E0, $22, $43, $5B, $35, $C1, $5C, $51, $E5, $52, $61,
    $41, $36, $C2, $51, $00, $00, $90, $91, $6E, $6F, $00, $00, $61, $C1, $F1, $E2, $AB, $F1, $ED,
    $02, $61, $60, $C1, $E3, $EC, $04, $C2, $61, $E0, $8B, $63, $E8, $08, $E7, $C4, $43, $36, $E7,
    $46, $CF, $41, $36, $C1, $00, $C1, $7E, $7F, $00, $60, $C3, $E0, $83, $36, $40, $DF, $EE, $03,
    $EC, $89, $E0, $94, $62, $62, $47, $C4, $63, $EF, $05, $E4, $EB, $82, $E0, $83, $C5, $41, $EE,
    $82, $C4, $65, $62, $63, $62, $63, $61, $36, $40, $51, $36, $61, $C5, $47, $E7, $46, $47, $46,
    $47, $E0, $17, $C7, $64, $CA, $15, $C9, $AB, $AC, $C1, $AD, $36, $50, $C9, $46, $47, $E8, $82,
    $E3, $52, $41, $E1, $4B, $4C, $4C, $4D, $36, $36, $65, $65, $61, $61, $36, $40, $D1, $41, $CD,
    $45, $36, $36, $4B, $4C, $4C, $4D, $50, $51, $36, $60, $E0, $84, $62, $E0, $0A, $62, $E8, $09,
    $ED, $86, $E2, $15, $CF, $C1, $50, $CB, $51, $51, $E3, $C2, $41, $5B, $35, $35, $29, $E0, $81,
    $65, $61, $61, $36, $40, $61, $52, $61, $36, $42, $46, $DC, $36, $51, $5B, $35, $35, $5C, $36,
    $36, $50, $E2, $46, $47, $E0, $8C, $63, $E8, $08, $E0, $87, $C1, $61, $C1, $DC, $50, $CF, $36,
    $61, $46, $CE, $AB, $AC, $AC, $AD, $65, $65, $61, $61, $36, $40, $D3, $36, $36, $D5, $E0, $81,
    $E5, $E0, $81, $17, $EE, $84, $E8, $17, $62, $63, $E8, $83, $E0, $08, $36, $50, $C9, $4B, $4C,
    $4C, $4D, $EC, $82, $61, $60, $E8, $0B, $61, $36, $52, $D3, $43, $36, $40, $DB, $47, $36, $C1,
    $AB, $AC, $AC, $AD, $E1, $60, $E1, $46, $47, $E0, $1A, $C4, $60, $50, $D1, $61, $C5, $41, $E1,
    $5B, $35, $35, $5C, $50, $E1, $E8, $10, $42, $46, $47, $43, $36, $40, $52, $E0, $84, $E1, $50,
    $C9, $40, $ED, $04, $E0, $82, $36, $36, $62, $E0, $1D, $36, $50, $36, $46, $E5, $C1, $41, $E3,
    $E0, $82, $E8, $11, $40, $E0, $81, $52, $CC, $47, $E2, $EF, $02, $EE, $04, $47, $61, $EE, $04,
    $E0, $0A, $63, $E8, $0A, $E6, $41, $D2, $44, $E4, $64, $C1, $AB, $AC, $AC, $AD, $E0, $09, $4B,
    $4C, $C2, $4D, $E2, $40, $61, $61, $52, $CE, $52, $61, $EF, $85, $C5, $ED, $82, $E8, $1A, $64,
    $C6, $41, $E0, $87, $64, $64, $51, $41, $50, $D1, $E1, $40, $61, $52, $41, $E1, $5B, $35, $C2,
    $5C, $EE, $83, $E8, $08, $47, $61, $36, $50, $C9, $ED, $87, $E0, $1D, $62, $E7, $61, $41, $CD,
    $41, $61, $64, $64, $65, $DF, $EF, $02, $E6, $40, $52, $E0, $08, $45, $61, $36, $C2, $40, $61,
    $60, $E0, $A4, $AF, $65, $C7, $64, $C3, $E1, $41, $61, $60, $CF, $C1, $52, $61, $AB, $AC, $C2,
    $AD, $40, $EF, $86, $C3, $47, $36, $C1, $40, $61, $52, $60, $D5, $EE, $02, $E0, $0E, $63, $E8,
    $0A, $EF, $02, $AF, $E7, $C5, $61, $41, $41, $D5, $36, $C1, $44, $EC, $85, $E8, $0D, $45, $36,
    $50, $50, $36, $EF, $09, $E0, $11, $61, $E8, $1B, $65, $65, $D5, $43, $36, $C3, $AF, $47, $E8,
    $08, $46, $EF, $83, $C7, $40, $E6, $EF, $87, $E8, $1C, $AF, $60, $E8, $09, $E7, $41, $36, $4B,
    $4C, $4C, $4D, $36, $36, $45, $E0, $88, $36, $51, $51, $E0, $09, $EF, $82, $E0, $29, $C2, $45,
    $44, $E0, $87, $C7, $36, $5B, $35, $35, $5C, $51, $51, $36, $46, $C5, $47, $36, $C1, $40, $61,
    $C2, $41, $EC, $07, $C1, $EC, $82, $E8, $28, $46, $E2, $46, $47, $E8, $83, $E5, $43, $E4, $E0,
    $81, $51, $CE, $50, $CA, $61, $61, $52, $60, $52, $61, $EC, $04, $46, $63, $E0, $2E, $36, $44,
    $E0, $83, $43, $EF, $89, $40, $AB, $AC, $AC, $AD, $EC, $03, $50, $50, $EA, $03, $CC, $E0, $83,
    $61, $41, $E1, $46, $63, $E0, $83, $36, $36, $E8, $2C, $47, $46, $47, $61, $4B, $4C, $C1, $4D,
    $E2, $40, $61, $52, $CE, $41, $E0, $81, $4B, $4C, $C1, $4D, $E2, $62, $63, $60, $E2, $52, $CF,
    $E0, $2F, $60, $61, $65, $61, $5B, $35, $BA, $35, $5C, $E1, $40, $61, $52, $CF, $60, $41, $36,
    $5B, $35, $C1, $5C, $E0, $89, $61, $52, $CD, $EF, $82, $E0, $2E, $61, $52, $E1, $19, $AC, $AD,
    $40, $61, $61, $E8, $0B, $41, $AB, $AC, $1A, $E2, $62, $63, $36, $40, $E5, $C6, $E0, $2F, $36,
    $E1, $E0, $82, $5C, $40, $61, $52, $E0, $0D, $61, $41, $36, $AB, $F1, $D9, $40, $EF, $87, $E0,
    $3A, $AB, $F1, $61, $52, $CF, $C6, $EF, $82, $41, $36, $40, $EC, $05, $E0, $0B, $62, $E8, $18,
    $E0, $19, $EA, $04, $EB, $03, $E8, $08, $EF, $84, $E8, $08, $36, $36, $E8, $23, $63, $E8, $16,
    $61, $60, $E1, $60, $61, $36, $E0, $40, $E8, $18, $E3, $36, $E0, $8D, $E8, $4C, $E4, $E8, $5A,
    $E0, $46, $63, $E8, $16, $E0, $FF, $E0, $7F, $E0, $67, $63, $E8, $16, $E6, $62, $E8, $3F, $E0,
    $DF, $E0, $7F, $E0, $3F, $63, $E8, $16, $E6, $62, $E8, $3F, $E0, $DF, $E0, $5F]
}

dataStruct RoomMapPiece04D: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $5E,
  tile_commands = [
    $00, $E8, $11, $85, $5A, $AD, $59, $75, $EF, $8A, $E8, $17, $E0, $7F, $E0, $4E,
    $9E, $9E, $D2, $EA, $04, $E0, $3A, $9E, $9E, $E5, $76, $F1, $E8, $0D, $E0, $16,
    $86, $F1, $E8, $0D, $E0, $0D, $78, $C2, $F1, $E2, $94, $C7, $BB, $C6, $E6, $9E,
    $C2, $E1, $6C, $88, $C2, $F1, $E0, $0B, $4B, $C6, $E0, $0C, $85, $98, $99, $C2,
    $9A, $E0, $0A, $B9, $B9, $E0, $86, $78, $E8, $0A, $F1, $9B, $9C, $C2, $9D, $00,
    $C1, $90, $C1, $34, $34, $D2, $94, $6C, $E6, $88, $E8, $0A, $F1, $94, $C4, $E4,
    $43, $F1, $33, $E2, $BB, $E8, $0D, $94, $E8, $0B, $7D, $7E, $8E, $94, $90, $3B,
    $F2, $90, $94, $94, $4B, $C6, $E6, $6D, $E3, $01, $00, $03, $02, $E8, $82, $04,
    $5A, $39, $59, $94, $94, $90, $C2, $B9, $C2, $E0, $8D, $BB, $E3, $11, $F1, $E8,
    $83, $14, $5A, $49, $59, $00, $03, $02, $C1, $F1, $E0, $81, $6C, $E6, $4C, $C6,
    $E3, $21, $F1, $E8, $83, $24, $48, $3A, $59, $11, $13, $12, $C1, $F1, $E1, $BB,
    $E0, $8D, $B9, $C3, $09, $00, $0B, $0A, $0D, $0A, $00, $30, $5A, $4A, $59, $21,
    $23, $22, $C1, $F1, $E1, $4B, $C6, $E6, $6D, $E0, $83, $19, $00, $1B, $1C, $B0,
    $1E, $00, $40, $5A, $AD, $59, $09, $00, $00, $0A, $0D, $0A, $30, $BC, $B9, $B9,
    $E0, $8D, $BB, $E3, $29, $F2, $B1, $2E, $2B, $2D, $E2, $19, $E1, $41, $B0, $42,
    $40, $BC, $A4, $6C, $E6, $4C, $C6, $E3, $BC, $C1, $00, $5F, $00, $D9, $E2, $29,
    $F2, $B1, $2E, $2D, $E1, $BB, $C5, $9D, $CE, $B9, $C2, $90, $C1, $BC, $BC, $5F,
    $C9, $90, $E2, $BC, $BC, $ED, $02, $00, $D1, $A4, $4B, $C6, $E6, $6D, $E0, $83,
    $C3, $5F, $CA, $E2, $90, $C1, $E1, $CA, $95, $B9, $E0, $85, $E8, $08, $E3, $A0,
    $C6, $00, $C1, $DB, $5F, $94, $C2, $6C, $E6, $4C, $C6, $E2, $A0, $E0, $0E, $C2,
    $E1, $BB, $E0, $8D, $B9, $C1, $A0, $C1, $94, $C5, $7D, $7E, $8E, $E6, $A0, $94,
    $4B, $C6, $E6, $6D, $E0, $81, $E1, $94, $00, $C2, $02, $03, $00, $5A, $AD, $59,
    $98, $99, $C2, $9A, $E1, $A0, $B9, $E0, $8D, $BB, $E4, $BC, $C2, $23, $13, $14,
    $5A, $39, $59, $9B, $9C, $C2, $9D, $94, $E1, $6C, $E6, $4C, $C6, $E3, $90, $E3,
    $22, $F1, $5A, $49, $59, $94, $94, $C5, $A0, $BB, $E0, $8D, $B9, $C1, $E2, $05,
    $F3, $0B, $30, $48, $3A, $59, $00, $02, $02, $03, $C9, $04, $E1, $4B, $C6, $E6,
    $6D, $E0, $84, $15, $F2, $29, $2B, $2D, $5E, $4A, $59, $11, $12, $12, $13, $C9,
    $14, $A4, $A0, $B9, $E0, $8D, $BB, $E4, $09, $0B, $0D, $30, $BC, $BC, $6C, $64,
    $55, $56, $21, $22, $22, $23, $C9, $24, $E1, $6C, $E6, $4C, $C6, $E4, $19, $1C,
    $B0, $37, $BC, $94, $5A, $39, $59, $01, $04, $09, $00, $00, $0C, $0D, $30, $E1,
    $BB, $E0, $8D, $B9, $C1, $E1, $94, $29, $2C, $B1, $47, $95, $E1, $49, $59, $21,
    $24, $19, $E1, $1C, $B0, $37, $E1, $4B, $C6, $E6, $6D, $E0, $83, $D1, $9B, $9C,
    $BB, $D9, $5A, $3A, $38, $19, $40, $29, $2B, $2B, $2C, $B1, $47, $95, $A0, $35,
    $C6, $E6, $BB, $E1, $B7, $C4, $BA, $C1, $5A, $4A, $59, $29, $2D, $BC, $90, $90,
    $9B, $9C, $BB, $94, $A0, $3F, $C6, $4C, $C6, $E1, $94, $E4, $C2, $00, $C1, $A0,
    $C3, $EE, $04, $B4, $98, $99, $C4, $E0, $86, $8D, $E2, $94, $A0, $C5, $E0, $0B,
    $A0, $35, $C6, $4C, $4B, $E8, $84, $90, $C1, $E1, $C6, $7D, $7E, $8E, $BC, $8D,
    $C2, $35, $C2, $BC, $3F, $C6, $62, $C4, $BC, $CF, $C3, $5E, $AD, $59, $BB, $C1,
    $3F, $C5, $EC, $82, $C4, $66, $E8, $11, $67, $E4, $E8, $0E, $AD, $E8, $13, $E0,
    $28, $4B, $E8, $10, $E0, $BD, $E0, $39
  ]
}

dataStruct RoomMapPiece04E: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $5E,
  tile_commands = [
    $72, $E8, $11, $00, $A0, $9F, $A1, $00, $EF, $8A, $E8, $17, $E0, $7F, $E0, $4C,
    $56, $72, $52, $53, $D2, $50, $51, $E0, $1E, $26, $66, $62, $63, $72, $56, $66,
    $60, $61, $E0, $15, $50, $51, $72, $56, $E4, $C7, $59, $5A, $E8, $85, $E0, $0E,
    $60, $61, $66, $27, $E5, $31, $32, $32, $33, $E2, $69, $6A, $E8, $85, $E0, $0B,
    $56, $27, $00, $C4, $E3, $31, $41, $42, $42, $43, $33, $E1, $67, $5B, $5C, $E8,
    $84, $E6, $50, $F2, $E0, $81, $00, $E0, $08, $40, $F1, $C2, $F1, $00, $00, $6B,
    $6C, $E8, $84, $E6, $60, $F2, $66, $27, $E0, $09, $35, $36, $4C, $37, $C1, $1E,
    $39, $00, $59, $5C, $5B, $E8, $84, $5A, $59, $E8, $84, $00, $E8, $0B, $74, $F1,
    $00, $45, $F1, $2D, $48, $49, $00, $00, $69, $6C, $6B, $E8, $84, $6A, $69, $E8,
    $84, $E0, $0C, $84, $F1, $ED, $88, $67, $5B, $5C, $E8, $84, $EB, $06, $5A, $E4,
    $08, $CD, $AB, $9C, $AA, $E0, $08, $00, $6B, $6C, $E8, $84, $EB, $06, $6A, $E4,
    $18, $CD, $A0, $9D, $A1, $08, $E7, $59, $5C, $5B, $E8, $84, $EB, $06, $68, $E4,
    $C6, $A0, $00, $A1, $18, $D7, $69, $6C, $6B, $E8, $84, $EB, $06, $00, $E0, $0B,
    $AB, $E1, $ED, $88, $67, $5B, $5C, $E8, $84, $EB, $06, $5A, $E4, $5D, $C9, $1F,
    $EA, $02, $A0, $9C, $E0, $09, $00, $6B, $6C, $E8, $84, $EB, $06, $6A, $E4, $6D,
    $C9, $2F, $EA, $02, $A0, $9F, $E1, $5E, $5F, $00, $1F, $C9, $8D, $00, $59, $5C,
    $5B, $E8, $84, $EB, $06, $68, $E4, $C6, $E3, $6E, $6F, $00, $2F, $C9, $8F, $00,
    $69, $6C, $6B, $E8, $84, $EB, $06, $00, $C3, $77, $77, $64, $7F, $4E, $7F, $54,
    $77, $E3, $C5, $E1, $67, $5B, $5C, $E8, $84, $EB, $06, $5A, $E0, $85, $77, $77,
    $3F, $C9, $E0, $83, $77, $77, $77, $54, $4E, $7F, $54, $E1, $00, $6B, $6C, $E8,
    $84, $EB, $06, $6A, $E5, $C1, $4F, $CA, $E0, $85, $77, $3F, $CA, $00, $59, $5C,
    $5B, $E8, $84, $EB, $06, $68, $E7, $C3, $74, $F1, $DB, $4F, $CB, $69, $6C, $6B,
    $E8, $84, $EB, $06, $00, $E0, $0B, $84, $F1, $ED, $88, $67, $5B, $5C, $E8, $84,
    $EB, $06, $5A, $E0, $0A, $08, $AB, $9C, $AA, $EE, $89, $6B, $6C, $E8, $84, $EB,
    $06, $6A, $E4, $0B, $0B, $0C, $0B, $E1, $18, $A0, $9F, $A1, $E0, $08, $59, $5C,
    $5B, $E8, $84, $EB, $06, $68, $E4, $2B, $0D, $1B, $2C, $EB, $02, $A0, $9D, $E0,
    $09, $69, $6C, $6B, $E8, $84, $EB, $06, $00, $C4, $0D, $21, $22, $0E, $E3, $00,
    $A1, $08, $D7, $67, $5B, $5C, $E8, $84, $EB, $06, $5A, $E4, $C6, $AB, $E1, $18,
    $EE, $08, $6B, $6C, $E8, $84, $EB, $06, $6A, $E0, $0B, $AD, $9C, $A1, $ED, $88,
    $59, $5C, $5B, $E8, $84, $EB, $06, $68, $E6, $1F, $00, $55, $64, $AE, $93, $9A,
    $9B, $E0, $08, $69, $6C, $6B, $E8, $84, $EB, $06, $00, $C6, $2F, $E1, $00, $A0,
    $9D, $A1, $DA, $5E, $5F, $00, $1F, $CA, $67, $5B, $5C, $E8, $84, $EB, $06, $5A,
    $E6, $00, $58, $C9, $A0, $00, $E3, $6E, $6F, $D5, $6B, $6C, $E8, $84, $EB, $06,
    $6A, $E7, $03, $E3, $AA, $CE, $0F, $CF, $C1, $5C, $5B, $E8, $84, $68, $E7, $C2,
    $A0, $9C, $E0, $82, $54, $CB, $03, $E0, $09, $6C, $6B, $E8, $84, $EF, $88, $C2,
    $74, $F1, $EF, $0B, $C5, $68, $67, $E8, $84, $E0, $0B, $84, $F1, $00, $59, $5A,
    $59, $5A, $E3, $A7, $CF, $E8, $12, $AB, $9C, $AA, $54, $69, $6A, $69, $6A, $E3,
    $A6, $E0, $0D, $66, $E0, $0B, $AD, $9F, $A1, $59, $5C, $5B, $5C, $5B, $5A, $59,
    $E8, $8A, $A2, $E8, $11, $93, $E1, $69, $6C, $6B, $6C, $6B, $6A, $69, $E8, $8A,
    $9F, $E8, $13, $A1, $67, $5B, $5C, $E8, $8E, $E0, $15, $00, $6B, $6C, $E8, $8E,
    $E0, $15, $59, $5C, $5B, $E8, $8E, $E0, $15, $69, $6C, $6B, $E8, $8E, $E0, $15,
    $67, $5B, $5C, $E8, $8E
  ]
}

dataStruct RoomMapPiece04F: RoomMapPieceStorage, {
  width_and_flags = $7E,
  height_and_flags = $5E,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $47, $17, $17, $38, $39, $E4, $06, $E9, $04, $C5,
    $32, $33, $EF, $8D, $C7, $38, $39, $E0, $92, $48, $49, $D4, $16, $E9, $04, $C5,
    $42, $32, $33, $EE, $02, $05, $EF, $88, $C5, $05, $07, $48, $49, $E0, $10, $0A,
    $0A, $EF, $8D, $C4, $52, $42, $43, $DA, $15, $0A, $D3, $18, $E0, $08, $15, $00,
    $20, $22, $E0, $10, $1A, $1A, $D1, $2A, $00, $0C, $E0, $0D, $62, $52, $53, $DB,
    $1A, $C9, $5C, $F1, $E0, $08, $C1, $30, $32, $22, $E0, $0F, $C3, $02, $00, $19,
    $00, $03, $E0, $0A, $2A, $2A, $62, $63, $EB, $84, $0C, $00, $6C, $00, $6E, $E0,
    $0A, $40, $42, $32, $E0, $14, $08, $09, $0B, $E0, $0B, $1B, $1B, $D5, $2A, $C9,
    $E0, $0D, $50, $51, $51, $E0, $13, $00, $E1, $EF, $8D, $E8, $0B, $2A, $EF, $8E,
    $E8, $14, $01, $E0, $19, $E8, $0D, $19, $E0, $0D, $26, $27, $E9, $03, $E8, $18,
    $02, $08, $09, $03, $E7, $26, $27, $E9, $02, $08, $09, $E0, $0D, $36, $37, $E9,
    $03, $E0, $19, $00, $0B, $E0, $08, $36, $37, $E9, $03, $E8, $0E, $46, $47, $E9,
    $03, $E8, $19, $19, $0B, $ED, $08, $46, $47, $E9, $03, $E0, $0E, $56, $57, $E9,
    $03, $E8, $24, $56, $57, $E9, $03, $E8, $14, $70, $72, $72, $71, $E0, $0E, $70,
    $60, $60, $71, $E2, $73, $73, $E0, $08, $E8, $1B, $75, $75, $E0, $90, $75, $75,
    $E0, $8E, $E0, $5B, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $5D, $06, $06, $E0, $3D,
    $16, $16, $E0, $3A, $07, $00, $0D, $0E, $EF, $8B, $E0, $2F, $0C, $00, $1D, $1E,
    $1B, $E0, $37, $05, $EB, $87, $2A, $E0, $35, $15, $00, $08, $09, $EB, $85, $E0,
    $35, $04, $EF, $8E, $E8, $7F, $E0, $7F, $E0, $70, $70, $72, $72, $71, $E0, $BC,
    $75, $75, $E0, $BC, $E0, $40, $E8, $7F, $E0, $7F, $E0, $57
  ]
}

dataStruct RoomMapPiece050: RoomMapPieceStorage, {
  width_and_flags = $7E,
  height_and_flags = $5E,
  tile_commands = [
    $01, $E8, $7F, $E0, $7F, $C6, $57, $58, $C3, $59, $EB, $85, $59, $01, $C5, $EE,
    $04, $C3, $59, $EC, $83, $59, $E4, $EC, $83, $C3, $EE, $85, $C6, $57, $58, $6B,
    $56, $50, $54, $55, $33, $69, $01, $67, $EB, $83, $69, $01, $C5, $67, $50, $C2,
    $54, $55, $50, $33, $69, $67, $7C, $7C, $7D, $69, $E4, $67, $32, $50, $C1, $54,
    $55, $33, $EE, $85, $C6, $67, $7D, $7E, $66, $60, $64, $65, $41, $6A, $58, $6B,
    $03, $04, $64, $65, $E0, $08, $4F, $5E, $60, $60, $64, $65, $60, $41, $E1, $09,
    $0A, $AE, $E6, $03, $04, $60, $60, $64, $65, $41, $E0, $0D, $09, $0A, $76, $70,
    $C1, $43, $32, $50, $33, $13, $14, $70, $70, $E6, $57, $6B, $5F, $4F, $5E, $70,
    $70, $70, $12, $43, $6A, $6B, $19, $1A, $0D, $E6, $13, $14, $12, $70, $C1, $43,
    $E0, $0D, $19, $1A, $83, $83, $A9, $9A, $B8, $40, $60, $41, $23, $24, $A9, $9A,
    $E6, $67, $83, $83, $5F, $4E, $99, $BC, $BC, $22, $83, $32, $33, $AA, $99, $1D,
    $E6, $23, $24, $22, $BC, $3B, $3C, $50, $E0, $0D, $86, $BA, $C2, $B7, $B7, $0D,
    $F1, $A3, $B7, $B7, $E0, $0A, $83, $21, $BC, $C2, $B8, $40, $41, $E1, $2D, $E6,
    $AA, $BC, $BC, $BC, $B8, $4F, $5E, $E0, $0D, $AA, $E3, $BA, $29, $1D, $F1, $2A,
    $BA, $BA, $E0, $08, $B8, $B8, $BC, $C4, $B8, $42, $43, $AA, $AA, $3D, $E0, $0B,
    $C1, $E0, $14, $2D, $F1, $E2, $99, $E7, $AA, $BA, $BA, $C7, $BC, $BC, $B8, $E0,
    $0A, $C2, $E0, $13, $BA, $3D, $F1, $DA, $E0, $15, $BC, $E6, $A3, $B5, $C2, $0D,
    $0E, $E0, $0E, $B7, $C2, $E1, $BA, $28, $CB, $E0, $09, $B5, $C7, $0D, $0F, $99,
    $E0, $08, $B7, $C2, $2D, $2E, $E0, $0D, $AF, $AF, $A3, $E9, $02, $E1, $C4, $9A,
    $E0, $90, $29, $1D, $1F, $2A, $E7, $AF, $AF, $A4, $C9, $3D, $3E, $E0, $3D, $A4,
    $BA, $E0, $13, $B7, $C5, $E0, $09, $EF, $85, $B7, $BA, $BA, $2D, $2F, $BC, $E0,
    $1B, $77, $78, $C5, $99, $99, $D4, $79, $E5, $77, $ED, $83, $99, $99, $D3, $01,
    $01, $D1, $79, $DC, $77, $EF, $03, $C2, $EE, $85, $E8, $0E, $E1, $EF, $8D, $C2,
    $E1, $EF, $8D, $E8, $1C, $7F, $7F, $E0, $10, $BF, $BF, $E0, $2A, $E8, $7F, $E0,
    $7F, $E0, $7F, $E0, $16, $57, $58, $58, $59, $EA, $03, $C2, $59, $01, $E0, $32,
    $67, $56, $33, $6A, $58, $6B, $56, $54, $55, $50, $32, $69, $E0, $34, $03, $04,
    $32, $50, $33, $66, $64, $65, $03, $04, $E0, $35, $13, $14, $40, $60, $41, $76,
    $70, $70, $13, $14, $E0, $35, $23, $24, $42, $70, $43, $B6, $C1, $23, $24, $E0,
    $35, $B6, $E8, $08, $E0, $35, $0B, $E8, $08, $E0, $35, $3D, $3E, $C6, $3F, $E0,
    $35, $2B, $BA, $C6, $BC, $E0, $35, $86, $E0, $3F, $B7, $C2, $E3, $9A, $E0, $35,
    $AA, $E3, $B7, $5A, $78, $C1, $79, $E0, $3A, $8A, $68, $EF, $86, $E0, $2F, $77,
    $78, $78, $E1, $D1, $79, $EF, $87, $E8, $32, $E1, $EF, $8D, $E0, $2F, $7F, $7F,
    $E0, $3D, $E8, $7F, $E0, $7F, $E0, $57
  ]
}

  ; Sleeping goblins cave, Neko cave map piece $051, layer 1. 4x3 metatiles.

dataStruct MapPiece0051Goblin, {
  width_header = $06,
  height_header = $04,
  commands = [$06, $57, $4D, $04, $06, $59, $58, $04, $5E, $02, $02, $5F]
}

  ; Sleeping goblins cave, Neko cave map piece $052, layer 1. 50x80 metatiles.

dataStruct MapPiece0052Goblin, {
  width_header = $62,
  height_header = $9E,
  commands = [$05, $E8, $7F, $E0, $52, $4E, $08, $4F, $E0, $2E, $06, $0B, $07, $08, $C1, $4F, $E0,
    $27, $4E, $4F, $E1, $0E, $0A, $0B, $C1, $04, $05, $4E, $08, $08, $4F, $05, $E0, $21, $F3, $11,
    $0D, $0E, $C1, $EB, $82, $0B, $0B, $07, $08, $4F, $E0, $1F, $4E, $09, $F2, $14, $10, $11, $C1,
    $EB, $82, $0E, $0E, $0A, $0B, $07, $4F, $E0, $1E, $5E, $02, $02, $03, $0F, $46, $13, $14, $9A,
    $9A, $0D, $F1, $11, $11, $0D, $0E, $0A, $04, $E0, $1E, $C2, $06, $12, $46, $C1, $92, $90, $10,
    $F1, $9A, $9A, $10, $11, $0D, $07, $4F, $E0, $1E, $4E, $08, $09, $15, $46, $40, $46, $95, $90,
    $96, $9A, $97, $D9, $96, $14, $10, $0A, $04, $E0, $1E, $06, $0B, $0C, $40, $E0, $82, $46, $99,
    $92, $90, $90, $93, $99, $46, $46, $13, $01, $5F, $E0, $1F, $0E, $0F, $46, $C5, $99, $99, $D4,
    $04, $05, $E0, $1D, $4E, $09, $11, $12, $E6, $46, $47, $02, $49, $31, $31, $47, $5F, $E0, $1E,
    $06, $0C, $14, $15, $E7, $04, $F1, $57, $4D, $04, $05, $E0, $1C, $4E, $08, $09, $0F, $84, $F1,
    $46, $4A, $19, $4C, $E5, $59, $58, $E0, $1E, $06, $01, $03, $12, $8A, $8F, $9E, $86, $28, $2B,
    $2A, $E1, $47, $5F, $E2, $59, $E0, $1D, $4E, $09, $04, $06, $15, $46, $87, $F1, $38, $F1, $E1,
    $04, $05, $05, $5E, $02, $02, $5F, $E0, $1C, $5E, $03, $07, $09, $46, $46, $8A, $F1, $10, $F1,
    $46, $65, $E2, $E8, $21, $5E, $02, $02, $49, $46, $C2, $13, $F1, $40, $E0, $83, $C2, $4E, $08,
    $4F, $E0, $1B, $C2, $5E, $49, $E2, $C4, $07, $4F, $E3, $06, $0B, $EB, $85, $E8, $1A, $06, $E1,
    $4A, $19, $4C, $DA, $0A, $07, $08, $C1, $4F, $06, $0E, $0A, $04, $E0, $21, $38, $2F, $3E, $4C,
    $E1, $0D, $0A, $0B, $C1, $07, $09, $11, $0D, $E0, $20, $85, $86, $10, $28, $2B, $2A, $E1, $10,
    $0D, $0E, $C1, $0A, $0C, $9A, $10, $07, $08, $4F, $E0, $1D, $88, $89, $13, $38, $F1, $E1, $13,
    $10, $11, $C1, $0D, $0F, $90, $96, $0A, $0B, $07, $4F, $E0, $1D, $9E, $86, $10, $F1, $E1, $46,
    $13, $14, $9A, $9A, $10, $12, $90, $90, $0D, $0E, $0A, $04, $E0, $1A, $4E, $09, $88, $88, $89,
    $13, $F1, $E2, $C1, $92, $90, $96, $97, $93, $99, $10, $11, $0D, $E0, $1B, $06, $0C, $8B, $8B,
    $8C, $46, $C7, $99, $92, $93, $D9, $13, $14, $10, $07, $4F, $E0, $1A, $0F, $46, $C2, $47, $02,
    $02, $49, $50, $EC, $03, $C3, $40, $46, $13, $01, $5F, $E0, $19, $5E, $02, $C1, $49, $47, $5F,
    $EC, $03, $49, $47, $E9, $04, $46, $C2, $04, $05, $05, $E8, $1C, $F1, $4F, $DA, $4E, $09, $04,
    $F1, $04, $05, $5E, $76, $AD, $AE, $78, $5F, $E0, $1E, $5E, $03, $F1, $C1, $06, $0C, $07, $F1,
    $EC, $02, $5E, $77, $77, $5F, $EF, $02, $E8, $1D, $5E, $5F, $EA, $03, $03, $0A, $0B, $01, $EC,
    $03, $E8, $29, $06, $01, $02, $5F, $EF, $8B, $E0, $21, $5E, $5F, $EF, $8D, $E8, $7F, $E0, $7F,
    $E0, $7F, $C6, $4E, $08, $08, $4F, $E0, $2C, $4E, $09, $0B, $0B, $07, $4F, $E0, $2B, $06, $0C,
    $6B, $6C, $0A, $04, $E0, $25, $4E, $4F, $EA, $03, $09, $0F, $63, $AB, $0D, $E0, $26, $F2, $C1,
    $09, $0C, $12, $74, $64, $10, $E2, $4E, $08, $4F, $E0, $20, $5E, $03, $0B, $C1, $0C, $0F, $7C,
    $2B, $2B, $7B, $07, $08, $08, $09, $0B, $07, $4F, $E0, $1B, $4E, $08, $4F, $D9, $06, $0E, $C1,
    $0F, $12, $2D, $E1, $2B, $0A, $0B, $0B, $0C, $0E, $0A, $04, $E0, $1A, $4E, $09, $0B, $04, $EA,
    $02, $11, $C1, $12, $7C, $2B, $C1, $2C, $0D, $0E, $0E, $0F, $11, $0D, $E0, $1B, $06, $0F, $0E,
    $07, $F1, $0C, $9A, $14, $14, $7C, $2B, $C1, $1D, $29, $10, $11, $11, $12, $9A, $10, $E1, $4E,
    $08, $08, $4F, $E0, $15, $5E, $03, $11, $0A, $F1, $0F, $90, $93, $2B, $C3, $2C, $30, $96, $9A,
    $9A, $97, $90, $96, $E1, $06, $0B, $0B, $07, $08, $08, $E0, $13, $05, $06, $14, $0D, $F1, $12,
    $90, $2B, $C5, $99, $92, $90, $93, $D9, $1B, $5F, $05, $5E, $03, $0E, $0A, $0B, $0B, $07, $4F,
    $E0, $12, $5E, $02, $03, $11, $12, $97, $93, $E2, $1B, $1C, $2B, $1D, $2D, $2B, $1B, $02, $C1,
    $5F, $05, $4E, $08, $09, $11, $0D, $0E, $0E, $0A, $04, $E0, $12, $C1, $06, $14, $97, $93, $2B,
    $1B, $02, $02, $5F, $5E, $02, $1C, $2B, $1B, $5F, $05, $C1, $4E, $08, $09, $0B, $0C, $9A, $10,
    $11, $11, $0D, $E0, $14, $4E, $09, $2F, $2B, $2B, $2E, $07, $08, $4F, $ED, $82, $5E, $02, $5F,
    $05, $4E, $08, $08, $09, $0B, $0C, $0E, $0F, $90, $96, $9A, $9A, $10, $E0, $14, $06, $0C, $5A,
    $52, $52, $5C, $0A, $0B, $07, $08, $4F, $EE, $82, $4E, $08, $09, $0B, $0B, $0C, $0E, $0F, $11,
    $12, $1D, $92, $90, $90, $96, $07, $4F, $E0, $13, $0F, $E3, $0D, $0E, $0A, $0B, $04, $05, $4E,
    $08, $09, $0B, $0C, $0E, $0E, $0F, $11, $12, $14, $7C, $2B, $2B, $99, $92, $90, $0A, $04, $E0,
    $95, $5B, $5B, $E0, $82, $0D, $0E, $E1, $06, $0B, $0C, $0E, $0F, $D9, $12, $14, $7C, $2B, $C4,
    $92, $01, $5F, $E0, $12, $5E, $03, $46, $C2, $E0, $83, $07, $F1, $0E, $0F, $E0, $83, $7C, $2B,
    $C6, $95, $04, $05, $E8, $13, $5E, $02, $49, $E1, $10, $11, $E0, $81, $0A, $F1, $E0, $83, $11,
    $11, $38, $39, $2F, $2E, $1B, $02, $1C, $31, $31, $1B, $5F, $E0, $14, $05, $4E, $09, $E1, $13,
    $14, $10, $11, $0D, $01, $03, $E0, $81, $11, $12, $14, $ED, $02, $5A, $5C, $04, $05, $5E, $02,
    $02, $5F, $05, $E0, $15, $06, $0C, $E1, $C1, $13, $14, $0A, $07, $09, $11, $12, $14, $7C, $2B,
    $2B, $7B, $14, $E3, $E8, $1A, $06, $0F, $E3, $C1, $01, $03, $0C, $14, $7C, $2B, $C4, $E4, $61,
    $61, $E0, $18, $E0, $84, $C1, $04, $06, $0F, $2B, $C5, $1D, $2B, $1B, $5F, $E0, $9A, $4E, $09,
    $E0, $86, $07, $09, $0C, $2B, $1D, $CD, $1B, $5F, $05, $E0, $1A, $06, $0C, $12, $E5, $0A, $0C,
    $E0, $82, $1B, $76, $AD, $AE, $78, $02, $5F, $05, $E0, $1C, $0F, $15, $E5, $0D, $0C, $12, $2B,
    $1B, $5F, $5E, $77, $77, $5F, $05, $E8, $1D, $5E, $03, $46, $C5, $01, $02, $C1, $5F, $05, $05,
    $E8, $22, $5E, $02, $02, $76, $AD, $AE, $78, $02, $5F, $EF, $86, $E8, $24, $5E, $77, $77, $5F,
    $EF, $8B, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $1B]
}

  ; Sleeping goblins cave, Neko cave map piece $053, layer 2. 50x80 metatiles.

dataStruct MapPiece0053Goblin, {
  width_header = $62,
  height_header = $9E,
  commands = [$00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $6C, $A9, $E8, $30, $E0,
    $B1, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $0F, $A9, $E8, $30, $E0, $B1, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7D, $38, $E8, $30, $3C, $E8, $30,
    $39, $E8, $30, $00, $E8, $7F, $E0, $7F, $E0, $0B, $4D, $32, $32, $4E, $E0, $2D, $14, $16, $16,
    $10, $E0, $5F, $00, $03, $16, $16, $21, $E0, $2D, $00, $E1, $16, $32, $21, $E6, $23, $32, $ED,
    $08, $E0, $1A, $14, $E1, $C1, $4E, $E3, $23, $32, $ED, $08, $E0, $21, $10, $E2, $4D, $EC, $03,
    $C2, $32, $4E, $E0, $27, $EC, $04, $C3, $01, $E0, $2F, $01, $ED, $82, $E0, $1B, $23, $16, $E0,
    $09, $01, $24, $D1, $04, $EC, $82, $E0, $1D, $14, $E7, $23, $16, $01, $DF, $E0, $26, $E8, $2A,
    $24, $E1, $04, $EF, $8B, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $4D]
}

dataStruct RoomMapPiece054: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $BC,
  tile_commands = [
    $05, $E8, $5A, $4E, $08, $08, $4F, $E0, $23, $06, $0B, $0B, $07, $4F, $E0, $21,
    $4E, $09, $0E, $80, $0A, $04, $E0, $21, $06, $0C, $11, $11, $0D, $E0, $23, $0F,
    $14, $14, $10, $E0, $23, $12, $46, $46, $13, $07, $08, $08, $4F, $E0, $1F, $15,
    $E1, $46, $0A, $0B, $0B, $07, $4F, $E0, $1E, $40, $46, $65, $30, $0D, $01, $03,
    $0A, $04, $E0, $1D, $5E, $49, $46, $95, $90, $10, $04, $06, $01, $5F, $E0, $1D,
    $05, $06, $46, $46, $92, $96, $07, $09, $04, $EF, $87, $E0, $17, $5E, $49, $46,
    $C1, $0A, $0C, $E0, $20, $4E, $09, $29, $00, $84, $01, $02, $5F, $E0, $1F, $06,
    $0C, $86, $00, $87, $04, $EF, $89, $E0, $18, $0F, $89, $46, $8A, $E0, $1F, $4E,
    $08, $4F, $06, $12, $8C, $46, $47, $5F, $E0, $1E, $06, $0B, $07, $09, $15, $46,
    $46, $04, $EF, $87, $E0, $18, $0E, $0A, $0C, $69, $46, $69, $E0, $1F, $4E, $09,
    $11, $0D, $0F, $79, $46, $79, $07, $4F, $E0, $1D, $06, $0C, $9A, $10, $12, $BB,
    $C1, $01, $5F, $E0, $1D, $5E, $03, $90, $96, $97, $94, $46, $47, $5F, $EF, $86,
    $E8, $18, $06, $92, $90, $93, $46, $46, $04, $EF, $88, $E0, $17, $5E, $49, $99,
    $46, $46, $95, $E0, $21, $05, $06, $46, $C1, $65, $E0, $26, $40, $07, $4F, $E0,
    $20, $5E, $49, $E1, $46, $0A, $04, $E0, $20, $05, $5E, $76, $AD, $AE, $01, $5F,
    $E0, $21, $05, $5E, $77, $77, $5F, $EF, $8B, $E8, $7F, $E0, $3E, $4E, $08, $C3,
    $4F, $E0, $1E, $4E, $08, $09, $11, $C3, $07, $4F, $E0, $1C, $4E, $09, $11, $12,
    $14, $C3, $10, $07, $4F, $4E, $E1, $4F, $E0, $17, $06, $12, $14, $15, $46, $C3,
    $13, $10, $04, $06, $63, $63, $04, $E0, $18, $15, $46, $C1, $6E, $44, $44, $6F,
    $46, $13, $E3, $07, $4F, $E0, $17, $46, $46, $6E, $44, $45, $11, $11, $43, $7E,
    $46, $E1, $59, $59, $0A, $04, $E0, $12, $4E, $08, $C1, $09, $46, $6E, $45, $11,
    $12, $14, $14, $10, $33, $46, $07, $09, $59, $56, $0D, $E0, $11, $4E, $08, $09,
    $0B, $0B, $11, $12, $46, $35, $12, $14, $7C, $2B, $2B, $7B, $E1, $10, $0C, $55,
    $4D, $10, $E0, $11, $06, $0B, $0C, $6B, $6C, $14, $15, $E1, $7C, $2B, $C2, $60,
    $7F, $46, $13, $0F, $2B, $2B, $7B, $E0, $11, $5E, $03, $0F, $63, $63, $33, $46,
    $46, $7E, $24, $70, $E1, $60, $7F, $EC, $02, $25, $2B, $2D, $2B, $07, $4F, $E0,
    $0F, $05, $06, $12, $74, $64, $43, $44, $6F, $6E, $44, $45, $E1, $EB, $87, $2B,
    $0A, $04, $E0, $11, $7C, $2B, $2B, $10, $11, $5A, $5C, $11, $23, $24, $24, $25,
    $EB, $83, $12, $E2, $01, $5F, $E0, $0F, $4E, $09, $2B, $C1, $7B, $14, $E1, $14,
    $33, $46, $46, $35, $EB, $83, $7C, $E2, $04, $05, $E0, $0F, $06, $0C, $E2, $C1,
    $E1, $2A, $43, $44, $44, $45, $28, $E1, $EF, $04, $E0, $12, $0F, $E4, $C1, $2A,
    $0A, $0B, $0B, $0C, $28, $EE, $06, $07, $4F, $E0, $0E, $4E, $09, $12, $2B, $2D,
    $CA, $2E, $39, $3A, $0D, $0E, $0E, $0F, $38, $2F, $E4, $1B, $02, $5F, $E0, $0E,
    $5E, $02, $02, $1C, $E0, $83, $2A, $11, $12, $10, $D1, $12, $10, $28, $2B, $50,
    $CA, $04, $05, $E8, $11, $4E, $09, $E2, $2E, $3A, $14, $15, $13, $D1, $15, $13,
    $38, $2F, $E0, $83, $E0, $13, $5E, $02, $1C, $E1, $2A, $12, $46, $46, $35, $29,
    $29, $33, $46, $10, $38, $39, $2F, $2E, $39, $E0, $13, $C1, $5E, $1C, $2E, $3A,
    $15, $46, $6E, $3C, $E3, $13, $10, $11, $51, $53, $11, $07, $08, $08, $4F, $E0,
    $11, $05, $06, $3A, $12, $46, $46, $35, $29, $C1, $3B, $6F, $46, $13, $14, $E1,
    $14, $0A, $0B, $0B, $04, $E0, $10, $4E, $08, $09, $12, $15, $46, $6E, $3C, $E2,
    $29, $3B, $44, $44, $6F, $5A, $5C, $46, $0D, $0E, $0E, $07, $4F, $E0, $0F, $06,
    $0B, $0C, $15, $6E, $44, $3C, $29, $C6, $3B, $44, $44, $6F, $10, $11, $11, $0A,
    $07, $4F, $E0, $0F, $0E, $0F, $6E, $3C, $29, $E8, $0B, $3B, $7B, $14, $14, $0D,
    $0A, $04, $E0, $0F, $11, $12, $35, $29, $E8, $0D, $3B, $44, $6F, $10, $0D, $E0,
    $10, $14, $15, $E3, $16, $02, $17, $DB, $26, $24, $24, $27, $EB, $02, $3B, $13,
    $10, $E0, $0E, $4E, $09, $3B, $44, $3C, $E2, $04, $05, $5E, $17, $16, $02, $02,
    $49, $46, $46, $47, $02, $17, $29, $29, $3B, $13, $E0, $0E, $06, $0C, $29, $C4,
    $E1, $05, $5E, $5F, $EF, $02, $AD, $AE, $04, $05, $5E, $17, $29, $29, $3B, $E0,
    $0E, $5E, $03, $29, $26, $24, $24, $27, $29, $07, $4F, $EF, $05, $77, $77, $5F,
    $05, $05, $06, $E1, $16, $EB, $02, $C7, $4E, $08, $08, $4F, $4E, $09, $24, $7F,
    $46, $46, $7E, $27, $01, $5F, $E4, $C5, $5E, $02, $02, $EF, $04, $08, $C5, $09,
    $0B, $0B, $07, $09, $0C, $46, $46, $6E, $44, $6F, $7E, $04, $05, $E8, $12, $0B,
    $C5, $0C, $0E, $0E, $0A, $0C, $0F, $46, $6E, $45, $11, $43, $44, $E0, $14, $0E,
    $C5, $0F, $11, $62, $0D, $0F, $12, $6E, $45, $12, $21, $10, $01, $5F, $E0, $9A,
    $12, $71, $72, $10, $0C, $15, $35, $12, $22, $29, $20, $04, $05, $E0, $9A, $15,
    $2B, $2B, $13, $0F, $43, $45, $22, $29, $C1, $E0, $15, $11, $C5, $38, $2F, $2E,
    $3A, $12, $10, $12, $29, $C1, $16, $5F, $05, $4E, $08, $4F, $E0, $10, $21, $C5,
    $10, $28, $2A, $12, $22, $20, $22, $E1, $16, $5F, $05, $4E, $09, $0B, $07, $08,
    $4F, $E0, $0E, $02, $C3, $17, $29, $20, $E1, $22, $29, $C3, $04, $05, $05, $06,
    $0C, $0E, $0A, $0B, $EB, $82, $E8, $11, $5E, $17, $29, $E1, $29, $26, $24, $27,
    $E5, $0F, $11, $0D, $0E, $07, $4F, $E0, $12, $05, $5E, $17, $28, $3E, $37, $33,
    $46, $35, $36, $19, $E3, $12, $9A, $10, $11, $0A, $07, $08, $C1, $4F, $E0, $0F,
    $05, $06, $28, $2B, $2A, $43, $F1, $28, $1D, $07, $08, $08, $09, $97, $90, $96,
    $14, $0D, $0A, $0B, $C1, $07, $08, $4F, $E0, $0D, $4E, $09, $E1, $3E, $1A, $11,
    $18, $3F, $2D, $10, $0B, $0B, $0C, $90, $93, $46, $65, $10, $0D, $0E, $6B, $6B,
    $0A, $0B, $04, $E0, $0D, $06, $0C, $E1, $2B, $3E, $19, $3F, $D9, $13, $0E, $0E,
    $0F, $90, $94, $46, $40, $13, $10, $12, $63, $63, $0D, $0E, $07, $08, $4F, $E0,
    $0C, $0F, $38, $39, $2F, $2B, $C3, $2A, $11, $11, $12, $93, $46, $C1, $65, $13,
    $97, $74, $64, $10, $11, $0A, $0B, $07, $4F, $E0, $0B, $12, $10, $11, $28, $E3,
    $2E, $3A, $14, $14, $15, $46, $C3, $50, $92, $32, $30, $96, $9A, $01, $02, $02,
    $5F, $E0, $0B, $15, $13, $14, $38, $39, $2F, $2E, $39, $3A, $12, $46, $E8, $08,
    $92, $90, $C1, $07, $4F, $05, $E8, $0B, $5E, $49, $65, $40, $10, $11, $5A, $5C,
    $11, $12, $15, $E7, $40, $C9, $99, $92, $90, $0A, $04, $E0, $0C, $05, $06, $40,
    $46, $13, $14, $E1, $14, $15, $46, $C6, $65, $CC, $92, $01, $5F, $E0, $0D, $5E,
    $49, $46, $C1, $E1, $D3, $40, $65, $D6, $84, $85, $85, $86, $04, $05, $E8, $0E,
    $06, $E2, $E8, $0D, $84, $9F, $8E, $8B, $8C, $E0, $10, $5E, $49, $E3, $65, $E0,
    $0A, $8A, $F1, $46, $47, $5F, $E0, $0F, $05, $5E, $02, $C1, $49, $E0, $86, $40,
    $40, $D4, $47, $02, $5F, $05, $E8, $14, $5E, $02, $02, $49, $E3, $47, $02, $49,
    $31, $31, $47, $02, $5F, $05, $E8, $19, $5E, $49, $E1, $47, $5F, $05, $06, $57,
    $4D, $04, $EF, $84, $E8, $18, $5E, $02, $02, $5F, $05, $05, $06, $59, $58, $E0,
    $1E, $C5, $E1, $59, $E0, $24, $5E, $02, $02, $5F, $E0, $23, $E8, $7F, $E0, $30
  ]
}

dataStruct RoomMapPiece055: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $BC,
  tile_commands = [
    $00, $E8, $7F, $E0, $2C, $50, $E0, $CE, $E0, $7F, $E0, $7F, $E0, $09, $3C, $E8,
    $0D, $38, $E8, $17, $39, $E8, $26, $00, $E8, $76, $A9, $E8, $26, $E0, $A7, $C5,
    $E0, $CF, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $36, $23, $32,
    $32, $21, $E0, $21, $23, $32, $16, $C1, $10, $E0, $21, $14, $16, $C2, $01, $E0,
    $21, $00, $03, $E1, $01, $EF, $8B, $E8, $18, $14, $10, $EF, $8D, $E8, $7F, $E0,
    $7F, $E0, $1A, $91, $90, $E8, $CD, $EF, $0E, $E8, $98, $E0, $FF, $E0, $FF, $E0,
    $E7, $00, $E8, $76, $98, $E8, $7F, $E0, $79, $3C, $C1, $E0, $19, $00, $E8, $76,
    $A9, $E8, $26, $E0, $A7, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $27
  ]
}

dataStruct RoomMapPiece056: RoomMapPieceStorage, {
  width_and_flags = $2C,
  height_and_flags = $16,
  tile_commands = [
    $1C, $2B, $2B, $2A, $12, $46, $46, $35, $00, $00, $33, $46, $10, $38, $39, $2F,
    $2E, $39, $04, $05, $C2, $5E, $1C, $2E, $3A, $15, $46, $6E, $00, $E3, $13, $10,
    $11, $51, $53, $11, $07, $08, $08, $4F, $05, $05, $06, $3A, $12, $46, $46, $35,
    $E2, $00, $6F, $46, $13, $14, $E1, $14, $0A, $0B, $0B, $04, $05, $08, $09, $12,
    $15, $46, $6E, $00, $C4, $44, $44, $6F, $5A, $5C, $46, $0D, $0E, $0E, $07, $4F,
    $0B, $0C, $15, $6E, $44, $00, $E8, $08, $44, $44, $6F, $10, $11, $11, $0A, $07,
    $0E, $0F, $6E, $EF, $84, $E8, $09, $13, $14, $14, $0D, $0A, $11, $12, $35, $E0,
    $0E, $00, $44, $6F, $10, $0D, $14, $15, $E3, $16, $02, $17, $DC, $24, $24, $D4,
    $13, $10, $00, $44, $CB, $04, $05, $5E, $17, $16, $02, $02, $49, $46, $46, $47,
    $02, $17, $EF, $82, $13, $CD, $E1, $05, $5E, $5F, $D1, $06, $E1, $04, $05, $5E,
    $17, $E1, $C2, $24, $24, $D1, $07, $4F, $05, $C3, $5E, $77, $77, $5F, $05, $05,
    $06, $E1, $16, $24, $7F, $46, $46, $7E, $00, $01, $EE, $82, $E8, $08, $5E, $02,
    $02, $5F
  ]
}

dataStruct RoomMapPiece057: RoomMapPieceStorage, {
  width_and_flags = $2C,
  height_and_flags = $16,
  tile_commands = [
    $72, $C7, $74, $E8, $0C, $94, $C6, $83, $84, $E8, $0C, $82, $C6, $83, $83, $92,
    $E8, $0B, $E0, $86, $83, $C2, $E0, $11, $83, $C6, $E0, $0C, $EF, $82, $E8, $09,
    $E5, $82, $C2, $E0, $09, $93, $93, $D1, $E0, $11, $72, $72, $74, $74, $EB, $02,
    $E2, $92, $94, $94, $EC, $02, $E8, $0E, $E1, $D1, $93, $93, $E0, $10, $83, $84,
    $93, $72, $D9, $74, $83, $82, $E8, $0D, $83, $C5, $74, $E8, $10
  ]
}

; Map piece 0058: 2 by 3 tiles; selection status is recorded per room load
dataStruct MapPiece0058, {
  width_and_flags = $02,
  height_and_flags = $04,
  compressed_tiles = [$6B, $6C, $63, $63, $74, $64]
}

dataStruct RoomMapPiece059: RoomMapPieceStorage, {
  width_and_flags = $06,
  height_and_flags = $08,
  tile_commands = [
    $0C, $6A, $6A, $0A, $0F, $79, $79, $0D, $18, $19, $19, $1A, $28, $2B, $2B, $2A,
    $38, $39, $39, $3A
  ]
}

dataStruct RoomMapPiece05A: RoomMapPieceStorage, {
  width_and_flags = $0C,
  height_and_flags = $0A,
  tile_commands = [$00, $E8, $23, $A9, $A9, $D2]
}

dataStruct RoomMapPiece05B: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0A,
  tile_commands = [
    $46, $C1, $1E, $19, $1F, $28, $2B, $2A, $E2, $38, $F1, $25, $11, $23
  ]
}

dataStruct RoomMapPiece05C: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0A,
  tile_commands = [
    $46, $C1, $6E, $44, $6F, $45, $11, $43, $18, $F1, $28, $2B, $2A, $4C, $2B, $4A
  ]
}

dataStruct RoomMapPiece05D: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0A,
  tile_commands = [
    $46, $C1, $6E, $44, $6F, $45, $11, $43, $12, $21, $10, $22, $29, $20, $27, $29,
    $26
  ]
}

dataStruct RoomMapPiece05E: RoomMapPieceStorage, {
  width_and_flags = $76,
  height_and_flags = $C6,
  tile_commands = [
    $05, $E8, $7F, $E0, $7F, $E0, $7C, $06, $2B, $C7, $04, $E0, $7F, $E0, $2D, $1D,
    $E0, $32, $4E, $08, $08, $09, $E0, $91, $4E, $08, $08, $4F, $E0, $20, $4E, $09,
    $0B, $0B, $0C, $E0, $10, $4E, $09, $0B, $0B, $07, $08, $4F, $E0, $1A, $4E, $08,
    $C1, $09, $0C, $0E, $0E, $0F, $E4, $1D, $E0, $0A, $06, $0C, $0E, $0E, $0A, $0B,
    $07, $4F, $E0, $18, $4E, $09, $0B, $C1, $0C, $0F, $11, $11, $12, $E3, $2D, $CA,
    $1D, $07, $4F, $E4, $4E, $09, $0F, $11, $11, $0D, $0E, $0A, $04, $E0, $18, $06,
    $0C, $6B, $6B, $0E, $0F, $12, $14, $14, $15, $70, $E0, $83, $C3, $0A, $07, $08,
    $4F, $E2, $06, $0C, $12, $14, $14, $10, $11, $0D, $E0, $1A, $0F, $63, $63, $10,
    $12, $15, $46, $C1, $35, $E2, $4A, $24, $4C, $D9, $0D, $0A, $0B, $07, $08, $4F,
    $E1, $0F, $15, $46, $46, $13, $14, $10, $E0, $1A, $12, $74, $64, $75, $15, $46,
    $C2, $7E, $70, $1D, $2B, $33, $46, $35, $2D, $2B, $10, $0D, $0E, $0A, $0B, $07,
    $F1, $12, $46, $C3, $13, $E0, $1A, $15, $46, $C7, $35, $2B, $2D, $43, $F1, $2B,
    $60, $13, $10, $11, $0D, $0E, $0A, $F1, $15, $E4, $46, $E0, $18, $4E, $09, $46,
    $E0, $0A, $2B, $10, $F1, $60, $7F, $46, $13, $14, $10, $11, $0D, $F1, $46, $E0,
    $1E, $06, $0C, $E0, $0B, $60, $24, $C1, $7F, $ED, $03, $13, $14, $10, $F1, $E5,
    $47, $5F, $E0, $17, $5E, $02, $49, $E0, $08, $7E, $24, $7F, $7F, $44, $C1, $6F,
    $EE, $04, $13, $F1, $DC, $47, $5F, $05, $E8, $19, $5E, $02, $49, $E5, $6E, $44,
    $C1, $45, $11, $C1, $43, $44, $6F, $EF, $84, $C3, $47, $02, $5F, $05, $E8, $1C,
    $5E, $02, $49, $E3, $35, $11, $C1, $12, $14, $C1, $10, $11, $33, $E4, $47, $02,
    $C1, $5F, $05, $E8, $20, $06, $E4, $14, $C1, $7C, $60, $24, $70, $7B, $14, $43,
    $47, $02, $C2, $5F, $05, $E8, $24, $5E, $49, $E1, $47, $02, $1C, $1D, $2B, $2D,
    $33, $46, $35, $2B, $1B, $02, $5F, $05, $E8, $2A, $06, $E1, $04, $F1, $2B, $C1,
    $43, $F1, $2B, $04, $05, $E8, $2C, $06, $AD, $AE, $E5, $10, $F1, $2B, $07, $08,
    $4F, $E7, $4E, $08, $C1, $EE, $08, $E0, $16, $5E, $77, $77, $5F, $05, $5E, $1C,
    $2B, $1D, $7B, $14, $7C, $2B, $0A, $0B, $07, $08, $C1, $4F, $E2, $4E, $09, $0B,
    $C1, $07, $EC, $83, $E8, $1F, $4E, $09, $2B, $2D, $C9, $2D, $2B, $0D, $0E, $0A,
    $0B, $C1, $07, $08, $08, $4F, $06, $0C, $0E, $80, $0E, $0A, $07, $4F, $E0, $21,
    $06, $0C, $2B, $C2, $60, $24, $10, $11, $0D, $0E, $C1, $0A, $0B, $0B, $07, $09,
    $0F, $11, $C1, $0D, $0A, $04, $E0, $22, $0F, $E1, $2D, $1D, $33, $46, $13, $14,
    $10, $11, $C1, $0D, $0E, $0E, $0A, $0C, $12, $14, $C1, $10, $0D, $07, $08, $C1,
    $4F, $E0, $1E, $12, $4C, $E0, $82, $E1, $C1, $13, $14, $C1, $10, $11, $11, $0D,
    $0F, $15, $EE, $03, $10, $0A, $0B, $C1, $07, $4F, $E0, $1D, $15, $35, $E2, $43,
    $6F, $E1, $C3, $13, $14, $14, $10, $12, $46, $4A, $19, $4C, $46, $13, $0D, $0E,
    $C1, $0A, $04, $E0, $1C, $5E, $49, $E3, $10, $43, $6F, $E4, $46, $50, $46, $13,
    $15, $46, $28, $2B, $2A, $D9, $10, $11, $C1, $0D, $07, $4F, $E0, $1B, $05, $06,
    $E3, $7B, $10, $33, $E4, $40, $50, $50, $46, $65, $6E, $E2, $6F, $46, $13, $14,
    $C1, $10, $0A, $04, $E0, $20, $2D, $2B, $7B, $E3, $40, $46, $50, $65, $40, $46,
    $46, $35, $38, $F1, $EF, $03, $C1, $13, $01, $5F, $E0, $1A, $4E, $08, $09, $45,
    $E0, $82, $C1, $33, $47, $49, $31, $31, $47, $02, $49, $65, $50, $E1, $10, $F1,
    $E2, $47, $49, $31, $31, $04, $05, $E0, $1A, $06, $0B, $0C, $12, $2B, $2D, $E3,
    $04, $06, $57, $4D, $04, $F1, $46, $46, $65, $7E, $13, $F1, $7F, $46, $47, $5F,
    $06, $57, $4D, $E0, $17, $4E, $08, $C2, $09, $0E, $0F, $7C, $E0, $83, $1D, $E2,
    $59, $58, $E1, $5E, $49, $46, $C1, $7E, $24, $7F, $47, $02, $5F, $05, $06, $59,
    $58, $E0, $16, $4E, $09, $0B, $C2, $0C, $11, $12, $2B, $C3, $60, $7F, $04, $5E,
    $02, $02, $5F, $05, $05, $06, $40, $46, $47, $02, $02, $EC, $83, $05, $5E, $EB,
    $05, $E0, $10, $4E, $08, $09, $0C, $0E, $6B, $6B, $0E, $0F, $14, $15, $70, $E3,
    $33, $46, $04, $05, $C4, $06, $46, $A8, $EC, $86, $E8, $17, $4E, $09, $0B, $0C,
    $0F, $11, $63, $63, $11, $12, $46, $46, $35, $2B, $1D, $2B, $2D, $33, $47, $5F,
    $E6, $A8, $40, $07, $4F, $E0, $19, $4E, $08, $08, $09, $0C, $0E, $0F, $12, $14,
    $74, $64, $14, $15, $E3, $E0, $83, $04, $05, $E7, $A8, $0A, $07, $4F, $E0, $17,
    $4E, $09, $0B, $0B, $0C, $0F, $11, $12, $15, $46, $C4, $47, $02, $1C, $E0, $0A,
    $4E, $09, $46, $40, $0D, $0A, $EE, $06, $E0, $11, $06, $0C, $0E, $0E, $0F, $12,
    $14, $15, $46, $C1, $47, $02, $C1, $5F, $05, $06, $E1, $1D, $33, $07, $4F, $E1,
    $4E, $08, $08, $09, $0C, $46, $46, $10, $0D, $E0, $19, $0F, $11, $11, $12, $15,
    $46, $C1, $47, $02, $5F, $EF, $83, $4E, $09, $E0, $83, $0A, $07, $08, $08, $09,
    $0B, $0B, $0C, $0F, $E1, $13, $10, $E0, $19, $12, $14, $14, $15, $46, $C2, $04,
    $EF, $04, $4E, $09, $0C, $E3, $0D, $0A, $0B, $0B, $0C, $0E, $0E, $0F, $12, $E1,
    $46, $13, $E0, $19, $15, $46, $C4, $4A, $E5, $06, $0C, $0F, $1D, $2D, $E1, $10,
    $0D, $0E, $0E, $0F, $11, $11, $12, $15, $E2, $46, $E0, $17, $4E, $09, $46, $C4,
    $4A, $3F, $07, $4F, $E4, $0F, $E0, $82, $1D, $33, $13, $10, $11, $11, $12, $14,
    $14, $15, $46, $C1, $47, $02, $5F, $E0, $16, $06, $0C, $E3, $4A, $19, $3F, $2B,
    $10, $04, $E0, $86, $E1, $2D, $43, $6F, $13, $14, $14, $15, $46, $C2, $47, $02,
    $5F, $05, $E8, $17, $06, $0F, $E1, $4A, $19, $3F, $2B, $C1, $7B, $07, $08, $4F,
    $E0, $83, $12, $ED, $82, $10, $33, $46, $C3, $47, $02, $02, $5F, $05, $E8, $19,
    $06, $12, $E1, $28, $2B, $C4, $10, $11, $07, $08, $08, $09, $12, $15, $2B, $1D,
    $2B, $7B, $E4, $47, $5F, $05, $E8, $1C, $06, $15, $E0, $08, $7B, $14, $10, $0B,
    $0B, $0C, $15, $EC, $82, $2D, $60, $7F, $E3, $04, $05, $E0, $1E, $40, $65, $50,
    $38, $39, $39, $2F, $E2, $C1, $7B, $0E, $0E, $0F, $2B, $60, $24, $C1, $7F, $46,
    $C2, $47, $5F, $E0, $1F, $50, $46, $40, $10, $11, $11, $38, $39, $C3, $3A, $11,
    $11, $12, $24, $7F, $6E, $44, $44, $6F, $E3, $04, $05, $E0, $1E, $5E, $49, $46,
    $65, $13, $14, $14, $10, $11, $C3, $12, $14, $14, $15, $6E, $44, $45, $11, $11,
    $43, $6F, $E2, $07, $4F, $E0, $1E, $05, $06, $46, $C3, $13, $14, $C3, $15, $EC,
    $82, $35, $11, $12, $14, $14, $10, $43, $47, $02, $C1, $5F, $E0, $1F, $05, $49,
    $E3, $E8, $08, $6E, $45, $14, $7C, $2B, $2B, $7B, $10, $04, $05, $E8, $23, $5E,
    $02, $49, $E7, $47, $02, $C2, $1C, $2B, $C1, $1D, $7B, $E0, $25, $C1, $06, $E2,
    $47, $02, $C2, $5F, $EE, $84, $2B, $2D, $CA, $E0, $27, $5E, $02, $C1, $5F, $EE,
    $88, $E1, $1D, $E0, $2A, $E8, $0D, $E1, $C3, $E0, $7F, $E0, $7F, $E8, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $4C, $00, $00, $E0, $7F, $E0,
    $33
  ]
}

dataStruct RoomMapPiece05F: RoomMapPieceStorage, {
  width_and_flags = $76,
  height_and_flags = $C6,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7D, $14, $16, $C5, $10, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $56, $03, $E0, $3A, $00, $14, $E1, $01, $00, $03, $E0, $35, $03, $16,
    $10, $DA, $14, $E0, $34, $00, $14, $E4, $01, $E0, $35, $16, $21, $00, $23, $01,
    $EF, $89, $E0, $2C, $01, $EF, $8D, $E8, $7F, $E0, $25, $23, $32, $C1, $21, $E0,
    $33, $4D, $32, $32, $16, $01, $00, $03, $16, $4E, $E0, $32, $03, $16, $16, $10,
    $EB, $02, $14, $01, $E0, $32, $00, $E6, $EF, $88, $E0, $2B, $14, $16, $16, $21,
    $00, $23, $10, $E0, $34, $03, $E1, $16, $32, $16, $E0, $35, $00, $E2, $C1, $E0,
    $0D, $50, $E0, $27, $14, $E2, $01, $EF, $8A, $E0, $AB, $E3, $EF, $8B, $E0, $2B,
    $03, $E0, $3A, $00, $14, $E0, $3D, $21, $E0, $3A, $16, $21, $E0, $3A, $10, $E0,
    $3B, $98, $E8, $1A, $E0, $19, $23, $16, $E0, $39, $14, $E4, $EF, $89, $E8, $2B,
    $E4, $01, $E0, $35, $03, $E2, $10, $EF, $8A, $E8, $2C, $14, $E0, $76, $03, $E0,
    $3A, $00, $E0, $3B, $14, $E0, $7F, $E0, $7F, $E0, $29, $23, $16, $C1, $21, $E0,
    $35, $23, $16, $C2, $10, $E0, $35, $14, $E3, $01, $E0, $36, $01, $EF, $8D, $E8,
    $7F, $E0, $25, $23, $32, $32, $21, $E0, $36, $4D, $16, $C2, $21, $E0, $35, $03,
    $E3, $10, $E0, $35, $00, $E0, $3B, $14, $E0, $7F, $E0, $7F, $E0, $66, $E8, $7F,
    $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F,
    $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $5B
  ]
}

; Map piece 0060: 3 by 6 tiles; selection status is recorded per room load
dataStruct MapPiece0060, {
  width_and_flags = $04,
  height_and_flags = $0A,
  compressed_tiles = [$18, $F1, $28, $2B, $2A, $E2, $38, $F1, $10, $F4]
}

dataStruct RoomMapPiece061: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $02,
  tile_commands = [$69, $69, $46, $79, $79, $46]
}

dataStruct RoomMapPiece062: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $02,
  tile_commands = [$69, $46, $46, $79, $C9]
}

; Watts forge conditional passage: selected only for whole-byte CF14 in 7..15; not loaded here
dataStruct MapPiece0063, {
  width_and_flags = $04,
  height_and_flags = $02,
  compressed_tiles = [$46, $C4]
}

dataStruct RoomMapPiece064: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $08,
  tile_commands = [$11, $C1, $21, $C1, $43, $F1, $10, $F1, $20, $F1]
}

dataStruct RoomMapPiece065: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0A,
  tile_commands = [$11, $C1, $21, $C1, $63, $E8, $0A]
}

; Shared Dwarf Village cave layer 1
dataStruct MapPiece0066, {
  width_and_flags = $62,
  height_and_flags = $9E,
  compressed_tiles = [$05, $E8, $3D, $4E, $08, $C2, $4F, $E0, $29, $4E, $08, $09, $0B, $C2, $04,
    $EC, $83, $C4, $4F, $E0, $1E, $4E, $09, $0B, $0C, $0E, $C2, $07, $08, $08, $09, $0B, $C4, $EC,
    $82, $4F, $E0, $1B, $06, $0C, $0E, $0F, $B0, $11, $C1, $0A, $0B, $0B, $0C, $0E, $C4, $EC, $82,
    $07, $4F, $E0, $1A, $5E, $03, $11, $12, $B1, $14, $C1, $0D, $0E, $0E, $0F, $11, $11, $B0, $CA,
    $EC, $82, $0A, $04, $E0, $1A, $05, $06, $14, $15, $9B, $46, $46, $35, $E0, $82, $12, $14, $14,
    $B1, $C9, $9A, $10, $11, $11, $0D, $07, $08, $C2, $4F, $E0, $15, $4E, $09, $43, $44, $6F, $6E,
    $44, $45, $E0, $82, $15, $46, $46, $9B, $C9, $92, $96, $9A, $9A, $10, $0A, $0B, $C2, $04, $E0,
    $15, $06, $0C, $0A, $0B, $5A, $5C, $0B, $EA, $82, $0B, $43, $44, $C1, $6F, $46, $46, $92, $90,
    $93, $13, $0D, $0E, $C2, $07, $E0, $16, $0F, $0D, $0E, $E1, $0E, $EA, $82, $0E, $0A, $0B, $C1,
    $43, $6F, $46, $46, $99, $40, $46, $10, $11, $B0, $C9, $0A, $04, $E0, $96, $10, $11, $E1, $11,
    $12, $10, $11, $11, $0D, $0E, $C1, $0A, $33, $E1, $C2, $13, $29, $B1, $14, $29, $0D, $E0, $14,
    $4E, $09, $0F, $7B, $29, $E1, $14, $7C, $7B, $D1, $10, $11, $B0, $11, $0D, $E5, $46, $3D, $9B,
    $46, $3D, $E0, $95, $06, $0C, $0C, $50, $3D, $E1, $2B, $1D, $2B, $98, $2B, $7B, $29, $B1, $14,
    $10, $43, $44, $6F, $E3, $C2, $35, $E0, $95, $06, $0F, $0F, $32, $2B, $C2, $2D, $30, $90, $32,
    $2B, $3D, $9B, $2B, $7B, $0A, $0B, $43, $44, $44, $6F, $E4, $E0, $93, $4E, $08, $09, $0C, $12,
    $90, $32, $E1, $30, $90, $C2, $94, $2B, $2B, $C1, $0D, $0E, $0A, $0B, $0B, $43, $44, $6F, $6E,
    $44, $45, $0D, $07, $4F, $E0, $10, $5E, $03, $0C, $0F, $97, $90, $90, $94, $2B, $92, $DA, $93,
    $2B, $C3, $10, $11, $0D, $0E, $0E, $0A, $0B, $5A, $5C, $0B, $0C, $10, $0A, $04, $E0, $10, $05,
    $06, $0F, $0C, $90, $93, $99, $E0, $81, $2B, $DA, $DD, $7B, $14, $10, $11, $11, $0D, $0E, $E1,
    $0E, $0F, $7B, $0D, $E0, $13, $E0, $81, $90, $94, $2B, $E8, $08, $2D, $CB, $7B, $14, $14, $10,
    $11, $E1, $11, $12, $50, $E0, $93, $5E, $03, $E0, $81, $94, $2D, $E2, $2E, $39, $39, $2F, $E0,
    $84, $C4, $7B, $14, $E1, $14, $7C, $2B, $01, $5F, $E0, $11, $05, $5E, $02, $02, $1C, $E0, $82,
    $2E, $3A, $11, $11, $38, $39, $C2, $2F, $E4, $C1, $E1, $D2, $04, $05, $E8, $15, $06, $E2, $2A,
    $12, $14, $14, $10, $11, $0B, $C1, $38, $2F, $E5, $2B, $1D, $C9, $1B, $5F, $E0, $1B, $15, $46,
    $46, $13, $14, $0E, $C1, $0A, $28, $E6, $C2, $04, $05, $E0, $17, $2F, $2E, $39, $3A, $46, $C2,
    $35, $11, $11, $62, $0D, $E0, $0A, $07, $4F, $E0, $17, $5A, $5C, $11, $12, $E4, $14, $71, $72,
    $10, $38, $2F, $E1, $1D, $CA, $2D, $2B, $98, $0A, $04, $E0, $15, $4E, $09, $E1, $14, $15, $E4,
    $2B, $C1, $7B, $0A, $28, $DE, $30, $90, $01, $5F, $E0, $15, $06, $0F, $E1, $46, $C4, $E3, $2B,
    $0D, $38, $39, $2F, $E3, $95, $90, $90, $04, $05, $E0, $16, $0C, $46, $C6, $E3, $1E, $24, $10,
    $11, $38, $39, $39, $2F, $E0, $1C, $0F, $E0, $0B, $33, $46, $13, $14, $10, $11, $11, $38, $2F,
    $2B, $92, $E0, $18, $5E, $03, $E3, $6E, $6F, $6E, $44, $45, $E2, $43, $44, $44, $6F, $13, $14,
    $14, $10, $28, $2B, $2B, $99, $E0, $17, $05, $5E, $49, $E1, $6E, $45, $5A, $5C, $11, $12, $E2,
    $10, $11, $11, $43, $44, $6F, $46, $13, $E2, $30, $E0, $18, $05, $06, $44, $44, $45, $12, $E1,
    $14, $7C, $E2, $7B, $14, $69, $10, $11, $43, $44, $44, $E2, $92, $07, $4F, $E0, $18, $11, $0B,
    $12, $7C, $E1, $2B, $2B, $6A, $E9, $03, $7A, $7B, $14, $10, $11, $11, $38, $39, $2F, $2E, $0A,
    $04, $E0, $18, $69, $14, $69, $6A, $2B, $C1, $6A, $7A, $6A, $2B, $79, $E8, $82, $2B, $7B, $14,
    $14, $0A, $0B, $51, $53, $E0, $1A, $79, $2B, $79, $7A, $D2, $79, $C1, $DF, $2B, $0D, $0E, $E1,
    $01, $5F, $E0, $16, $4E, $09, $2B, $C1, $79, $E0, $83, $E9, $86, $EA, $83, $10, $11, $E1, $04,
    $05, $E0, $16, $06, $0C, $E2, $C3, $79, $E9, $83, $6A, $EC, $85, $7B, $69, $E0, $1B, $0F, $E1,
    $6A, $6A, $D7, $79, $2B, $6A, $E8, $82, $EB, $82, $5A, $5C, $E0, $17, $4E, $09, $E0, $82, $79,
    $7A, $D1, $6A, $CE, $79, $2B, $EE, $02, $C3, $E0, $17, $06, $0C, $E0, $82, $2B, $79, $6A, $2B,
    $7A, $2B, $D9, $D2, $EA, $02, $79, $CB, $6A, $1B, $5F, $E0, $17, $01, $02, $1C, $E1, $2B, $79,
    $E8, $82, $7A, $7A, $6A, $6A, $2B, $79, $E0, $81, $C3, $6A, $79, $04, $05, $E0, $16, $5E, $5F,
    $05, $06, $E2, $C3, $79, $C2, $ED, $06, $2B, $79, $1B, $5F, $E0, $17, $C2, $5E, $1C, $E5, $E8,
    $09, $1B, $02, $02, $5F, $05, $E8, $1B, $5E, $02, $C1, $1C, $1B, $02, $1C, $E7, $1B, $5F, $05,
    $E8, $22, $5E, $5F, $05, $5E, $76, $AD, $AE, $78, $02, $C2, $5F, $05, $E8, $27, $5E, $77, $77,
    $5F, $EF, $8B, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $15, $4E, $08, $C3, $4F, $E0, $29,
    $4E, $09, $0B, $C3, $04, $E0, $29, $06, $0C, $6B, $6C, $0E, $C1, $E0, $20, $4E, $C9, $4F, $EB,
    $03, $08, $08, $09, $0F, $63, $63, $10, $11, $0D, $07, $EF, $03, $E0, $1B, $06, $C9, $04, $C9,
    $4E, $09, $0B, $0B, $0C, $12, $74, $64, $75, $14, $10, $0A, $07, $4F, $E0, $1D, $09, $E4, $06,
    $0C, $0E, $0E, $0F, $7C, $2B, $C2, $7B, $0D, $0A, $04, $4E, $E1, $4F, $E0, $15, $4E, $08, $08,
    $4F, $03, $63, $63, $07, $08, $08, $09, $0F, $11, $11, $0C, $39, $C1, $2F, $2B, $2B, $10, $0D,
    $07, $09, $63, $63, $04, $E0, $15, $06, $0B, $0B, $07, $09, $59, $59, $0A, $0B, $01, $03, $12,
    $14, $14, $0F, $11, $C1, $38, $2F, $2B, $7B, $10, $0A, $0C, $E0, $19, $0E, $0E, $0A, $0C, $59,
    $56, $0D, $0E, $07, $09, $7C, $2B, $2B, $1A, $14, $C1, $10, $28, $2B, $2B, $7B, $0D, $0F, $59,
    $59, $E0, $99, $0D, $0F, $55, $4D, $E0, $81, $0A, $0C, $2B, $C1, $2A, $46, $C1, $13, $38, $39,
    $C1, $E0, $81, $59, $56, $07, $4F, $E0, $14, $5E, $03, $E0, $82, $5B, $5B, $E0, $81, $0D, $0F,
    $2B, $2E, $39, $3A, $E2, $46, $10, $11, $C1, $E0, $81, $55, $4D, $0A, $04, $E0, $14, $05, $06,
    $11, $E0, $81, $30, $90, $10, $11, $E0, $81, $5A, $5C, $11, $12, $E3, $13, $14, $5A, $5C, $10,
    $12, $5B, $5B, $0D, $E0, $17, $14, $10, $12, $92, $90, $96, $9A, $E0, $81, $E1, $14, $15, $E3,
    $C1, $E1, $13, $EC, $82, $01, $5F, $E0, $16, $46, $13, $15, $46, $99, $92, $90, $10, $12, $E1,
    $46, $E8, $0C, $04, $05, $E0, $17, $C4, $92, $96, $15, $DF, $E0, $1D, $4E, $08, $09, $E1, $47,
    $02, $02, $49, $46, $99, $CB, $EC, $84, $E0, $1D, $5E, $03, $01, $02, $02, $5F, $EB, $82, $49,
    $46, $C1, $47, $EC, $83, $06, $E3, $84, $85, $85, $86, $47, $EE, $02, $E8, $13, $5E, $5F, $EB,
    $86, $02, $C1, $ED, $04, $5E, $49, $E1, $47, $EE, $02, $EE, $85, $E8, $24, $5E, $02, $02, $5F,
    $EF, $8B, $E8, $7F, $E0, $7F, $E0, $33]
}

; Shared Dwarf Village cave layer 2
dataStruct MapPiece0067, {
  width_and_flags = $62,
  height_and_flags = $9E,
  compressed_tiles = [$A9, $E8, $7F, $E0, $21, $0A, $4C, $4C, $E0, $2E, $1A, $97, $5C, $DE, $4C,
    $C1, $E0, $24, $E8, $09, $5C, $97, $5C, $E0, $2E, $E8, $6D, $4C, $C1, $E0, $2E, $5C, $97, $5C,
    $E0, $23, $4C, $C1, $DF, $15, $C9, $05, $E0, $19, $06, $CF, $5C, $97, $5C, $DF, $E8, $26, $17,
    $EF, $8E, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $1B, $98, $E8, $62, $A9, $E8, $7F, $E0, $7F, $E0,
    $77, $8E, $E0, $C7, $8E, $E8, $0D, $8F, $8F, $E0, $0A, $EF, $82, $E8, $12, $E0, $B1, $E0, $53,
    $8E, $E8, $0E, $E0, $D3, $E0, $57, $98, $E9, $86, $E8, $7F, $E0, $7F, $E0, $3F, $98, $E8, $7F,
    $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $22]
}

; Map piece 0068: 20 by 30 tiles; selection status is recorded per room load
dataStruct MapPiece0068, {
  width_and_flags = $26,
  height_and_flags = $3A,
  compressed_tiles = [$05, $E8, $68, $4E, $C9, $4F, $E0, $0F, $06, $63, $63, $04, $E0, $10, $59,
    $59, $E0, $11, $54, $54, $E0, $93, $07, $4F, $E0, $11, $0A, $07, $08, $4F, $E0, $0F, $01, $03,
    $0B, $04, $E0, $0F, $04, $06, $01, $5F, $E0, $0B, $4E, $09, $E2, $5E, $5F, $EF, $88, $C3, $06,
    $0F, $E2, $EF, $8A, $C3, $5E, $03, $E0, $11, $05, $06, $E0, $39, $4E, $09, $E0, $11, $06, $0C,
    $E0, $12, $0F, $E0, $95, $07, $4F, $E0, $0D, $5E, $03, $E1, $0A, $04, $E0, $0D, $05, $06, $54,
    $54, $0D, $E0, $10, $E0, $81, $01, $5F, $E0, $0E, $5E, $02, $02, $5F, $EF, $8B, $E8, $39]
}

; Tropicallo arena overlay, 22 by 13 cells
dataStruct MapPiece006A, {
  width_and_flags = $2A,
  height_and_flags = $18,
  compressed_tiles = [$69, $14, $69, $6A, $2B, $C1, $6A, $7A, $6A, $2B, $79, $6A, $79, $D9, $7B,
    $69, $14, $0A, $0B, $51, $79, $2B, $7A, $7A, $6A, $2B, $6A, $79, $C1, $2B, $2B, $E9, $02, $C1,
    $7A, $2B, $0D, $0E, $51, $EB, $02, $79, $79, $2B, $79, $6A, $D1, $D1, $D4, $E1, $10, $11, $E3,
    $CB, $79, $E9, $02, $79, $6A, $E5, $7B, $69, $E3, $6A, $2B, $EF, $04, $C1, $79, $EC, $02, $6A,
    $E1, $2B, $7A, $5A, $ED, $82, $7A, $6A, $79, $6A, $2B, $C3, $E0, $81, $7A, $6A, $7A, $79, $E1,
    $EF, $04, $79, $ED, $82, $2B, $D1, $2B, $6A, $EB, $82, $79, $79, $2B, $2B, $6A, $6A, $7A, $1C,
    $E1, $2B, $79, $79, $79, $6A, $7A, $7A, $E9, $02, $79, $79, $EE, $82, $2B, $79, $7A, $79, $06,
    $EB, $83, $EC, $82, $C4, $ED, $85, $2B, $79, $1B, $5E, $1C, $ED, $06, $E8, $08, $1B, $02, $02,
    $5F, $05, $5E, $DA, $1C, $1B, $02, $1C, $E7, $1B, $5F, $05, $C6, $5E, $5F, $05, $5E, $76, $AD,
    $AE, $78, $02, $C2, $5F, $05, $E8, $0B, $5E, $02, $02, $5F, $EE, $08]
}

  ; Gnome dungeon - bridge room map piece $06B, layer 1. 2x7 metatiles.

dataStruct MapPiece006B, {
  width_and_flags = $02,
  height_and_flags = $0C,
  compressed_tokens = [$0C, $0D, $1C, $1D, $2C, $2D, $E1, $7A, $7B, $8A, $8B, $6E, $6F]
}

; Dwarf inn layer 1
dataStruct MapPiece006C, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  compressed_tiles = [$05, $E8, $7F, $E0, $7D, $4E, $08, $4F, $E0, $24, $06, $0B, $07, $08, $C1,
    $4F, $E0, $18, $4E, $08, $4F, $EA, $03, $08, $09, $0E, $0A, $0B, $C1, $07, $EE, $02, $E0, $14,
    $4E, $09, $0B, $07, $08, $08, $09, $0B, $0B, $0C, $11, $0D, $0E, $C1, $0A, $04, $E0, $16, $06,
    $0C, $0E, $0A, $0B, $0B, $0C, $0E, $01, $03, $14, $10, $11, $C1, $01, $5F, $4E, $08, $4F, $E0,
    $14, $0F, $11, $0D, $0E, $0E, $0F, $11, $07, $09, $46, $13, $14, $C1, $04, $4E, $09, $0B, $04,
    $05, $4E, $4F, $E0, $11, $12, $14, $10, $11, $11, $12, $14, $0A, $0C, $46, $46, $A7, $A7, $46,
    $04, $06, $0C, $0E, $07, $F1, $04, $E0, $11, $15, $46, $13, $14, $14, $15, $46, $0D, $0F, $BB,
    $C2, $A7, $07, $09, $0F, $11, $0A, $F1, $E0, $12, $46, $C5, $10, $12, $E3, $BB, $0A, $0C, $12,
    $14, $0D, $F1, $E0, $11, $5E, $49, $E5, $13, $15, $D4, $0D, $0F, $15, $46, $10, $F1, $E0, $11,
    $05, $06, $6E, $44, $E8, $08, $6F, $46, $10, $12, $D1, $13, $F1, $E0, $13, $35, $00, $A3, $A4,
    $E9, $06, $33, $46, $7B, $15, $D3, $47, $5F, $E0, $10, $4E, $09, $35, $BB, $29, $29, $E9, $06,
    $E1, $A7, $CC, $04, $05, $E0, $10, $06, $0C, $E0, $81, $E1, $E9, $06, $E2, $29, $29, $C2, $E0,
    $12, $5E, $03, $E0, $0C, $DD, $07, $4F, $E0, $10, $05, $06, $E1, $E8, $08, $E7, $0A, $04, $E0,
    $12, $7E, $24, $E8, $08, $7F, $46, $C5, $01, $5F, $E0, $12, $46, $6E, $44, $C5, $6F, $46, $C7,
    $04, $05, $E0, $10, $4E, $09, $46, $35, $00, $C1, $A0, $CA, $33, $E0, $1B, $06, $0C, $E2, $A1,
    $29, $C1, $A2, $E3, $47, $49, $D3, $47, $5F, $E0, $11, $5E, $03, $E1, $BB, $29, $C3, $BB, $E2,
    $04, $5E, $76, $AD, $AE, $78, $5F, $05, $E8, $12, $06, $E2, $BB, $E2, $D9, $E2, $07, $4F, $5E,
    $77, $77, $5F, $05, $E0, $16, $00, $C5, $E2, $01, $5F, $05, $E8, $17, $5E, $49, $7E, $24, $C5,
    $7F, $47, $02, $5F, $05, $05, $E8, $18, $5E, $02, $C1, $49, $46, $46, $47, $02, $02, $5F, $EF,
    $84, $E8, $1B, $5E, $02, $02, $5F, $EF, $8B, $E8, $7F, $E0, $7F, $E0, $4B]
}

; Dwarf inn layer 2
dataStruct MapPiece006D, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  compressed_tiles = [$A9, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $26, $AB, $E8,
    $12, $E0, $1D, $B0, $B1, $E9, $06, $E0, $1E, $B2, $B3, $E9, $06, $E0, $1E, $B4, $B5, $E9, $06,
    $C1, $8A, $8B, $C2, $8C, $EC, $02, $E8, $1E, $9D, $9E, $C2, $9F, $E0, $21, $E8, $6E, $86, $F1,
    $E0, $23, $A3, $9A, $F1, $A5, $E0, $A3, $9D, $F1, $E0, $A3, $E8, $7F, $E0, $7F, $E0, $7F, $E0,
    $54]
}

; Dwarf shop layer 1
dataStruct MapPiece006E, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tiles = [$05, $E8, $7F, $C5, $4E, $08, $C2, $4F, $E0, $16, $4E, $09, $0B, $C2, $04,
    $E0, $16, $06, $0C, $0E, $C2, $07, $4F, $E0, $16, $0F, $11, $11, $6B, $11, $0A, $04, $E0, $16,
    $12, $A5, $A6, $63, $A0, $0D, $E0, $17, $15, $5D, $6D, $24, $29, $10, $07, $4F, $E0, $15, $29,
    $C3, $13, $0A, $07, $4F, $E0, $19, $29, $0D, $0A, $04, $E0, $1A, $10, $0D, $07, $4F, $E0, $13,
    $BB, $C4, $13, $10, $0A, $04, $E0, $13, $46, $00, $C2, $46, $46, $13, $01, $5F, $E0, $12, $5E,
    $49, $E5, $47, $5F, $EF, $85, $E8, $0E, $06, $E3, $47, $02, $5F, $EF, $87, $E0, $0D, $5E, $76,
    $AD, $AE, $78, $5F, $EF, $89, $E8, $0E, $5E, $B4, $B4, $5F, $EF, $8B, $E8, $7F, $E0, $7F, $E0,
    $47]
}

; Dwarf shop layer 2
dataStruct MapPiece006F, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tiles = [$00, $E8, $7F, $E0, $6E, $8E, $E8, $1C, $A9, $E8, $11, $A5, $E8, $09, $E0,
    $12, $E8, $0A, $8A, $E8, $0E, $8B, $C2, $8C, $E8, $08, $9D, $E8, $0E, $9E, $C2, $9F, $E8, $08,
    $A9, $E8, $0E, $B6, $B7, $B7, $B8, $EE, $89, $A6, $E8, $0F, $BC, $BC, $A7, $E8, $09, $E0, $1D,
    $B9, $E8, $0F, $BA, $BA, $BB, $E8, $09, $00, $E8, $7F, $E0, $7F, $E0, $7F, $C4]
}

; Watts forge layer 1
dataStruct MapPiece0070, {
  width_and_flags = $4E,
  height_and_flags = $3A,
  compressed_tiles = [$05, $E8, $7F, $C1, $4E, $4F, $EB, $86, $C9, $EC, $86, $E0, $10, $4E, $08,
    $C2, $09, $07, $D1, $4F, $E2, $06, $63, $63, $04, $E0, $16, $06, $0B, $00, $00, $0B, $0C, $0A,
    $D1, $04, $E1, $4E, $09, $59, $59, $E0, $16, $4E, $09, $0E, $B9, $BA, $0E, $0F, $0D, $D1, $07,
    $4F, $05, $06, $0C, $59, $56, $E0, $16, $06, $0C, $11, $C2, $12, $10, $D1, $0A, $04, $F1, $0F,
    $55, $4D, $E0, $17, $0F, $14, $A5, $A6, $14, $15, $13, $D1, $0D, $07, $F1, $12, $5B, $5B, $E0,
    $17, $12, $A7, $5D, $6D, $46, $C1, $A7, $A7, $10, $0A, $F1, $15, $46, $46, $07, $4F, $E0, $15,
    $15, $46, $C6, $13, $0D, $F1, $69, $C1, $0A, $04, $E0, $15, $44, $C5, $6F, $46, $46, $10, $F1,
    $79, $C1, $01, $5F, $E0, $15, $29, $C5, $33, $E1, $13, $F1, $DA, $04, $05, $E0, $1F, $C4, $47,
    $5F, $E0, $18, $B8, $00, $A7, $E3, $47, $02, $C3, $5F, $05, $E0, $16, $24, $27, $29, $E1, $26,
    $24, $7F, $46, $04, $EF, $84, $E8, $16, $4E, $09, $46, $35, $00, $C1, $33, $46, $C1, $E0, $1C,
    $06, $0C, $46, $7E, $24, $C1, $7F, $E0, $20, $0F, $46, $C7, $E0, $1C, $5E, $03, $E7, $47, $5F,
    $E0, $1B, $05, $5E, $02, $49, $E3, $47, $02, $5F, $EF, $85, $E8, $19, $5E, $76, $AD, $AE, $78,
    $5F, $EF, $89, $E8, $18, $5E, $77, $77, $5F, $EF, $8B, $E8, $7F, $E0, $7F, $E0, $27]
}

; Watts forge layer 2
dataStruct MapPiece0071, {
  width_and_flags = $4E,
  height_and_flags = $3A,
  compressed_tiles = [$00, $E8, $7F, $E0, $46, $AD, $C7, $AE, $E8, $1D, $BD, $C7, $BE, $E8, $1D,
    $00, $E8, $26, $8E, $E8, $26, $A9, $E8, $76, $90, $C5, $91, $E8, $84, $E8, $1A, $91, $C5, $90,
    $91, $E8, $83, $E8, $1A, $E0, $87, $AF, $AB, $AB, $E0, $9C, $C7, $BF, $E1, $EF, $8C, $E0, $0F,
    $AB, $E8, $26, $00, $E8, $1E, $E0, $27, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $3F]
}

dataStruct RoomMapPiece072: RoomMapPieceStorage, {
  width_and_flags = $02,
  height_and_flags = $06,
  tile_commands = [$6B, $6B, $63, $63, $74, $64, $32, $30]
}

dataStruct RoomMapPiece073: RoomMapPieceStorage, {
  width_and_flags = $0C,
  height_and_flags = $04,
  tile_commands = [
    $02, $76, $AD, $AE, $78, $02, $02, $05, $5E, $77, $77, $5F, $05, $C7
  ]
}

  ; Sprite show back room map piece $074, layer 1. 32x30 metatiles.

dataStruct MapPiece0074, {
  width_and_flags = $3E,
  height_and_flags = $3A,
  compressed_tiles = [$05, $E8, $7F, $E0, $2A, $4E, $08, $C7, $4F, $E0, $14, $06, $00, $00, $0B,
    $C5, $07, $4F, $E0, $14, $B9, $BA, $0E, $C5, $0A, $04, $E0, $11, $4E, $08, $09, $11, $C7, $0D,
    $07, $4F, $E0, $0F, $4E, $09, $0B, $0C, $14, $A5, $A6, $14, $A3, $A4, $E9, $02, $10, $0A, $04,
    $E0, $0F, $06, $0C, $0E, $0F, $A7, $5D, $6D, $46, $29, $29, $E9, $02, $13, $0D, $E0, $11, $0F,
    $11, $12, $A7, $46, $C1, $E4, $47, $02, $5F, $E6, $08, $C7, $09, $12, $14, $15, $46, $E5, $C1,
    $04, $05, $C5, $08, $08, $0B, $C7, $0C, $15, $46, $E8, $08, $47, $5F, $E6, $0B, $0B, $0E, $C7,
    $0F, $46, $E0, $09, $04, $05, $C6, $0E, $0E, $11, $C7, $12, $E4, $00, $00, $A0, $C9, $46, $07,
    $08, $08, $4F, $E4, $11, $11, $14, $C7, $15, $E1, $47, $02, $49, $A1, $29, $C1, $00, $A7, $0A,
    $0B, $01, $5F, $E4, $14, $14, $46, $C4, $48, $CC, $04, $05, $09, $29, $E4, $0D, $0E, $04, $05,
    $C4, $46, $C6, $E3, $47, $02, $5F, $06, $0C, $BB, $E3, $46, $10, $11, $E0, $08, $02, $E8, $08,
    $5F, $05, $4E, $09, $0F, $00, $C3, $46, $13, $14, $E6, $02, $02, $D7, $C3, $06, $0C, $12, $46,
    $C6, $E6, $E8, $0D, $5E, $03, $15, $E2, $47, $02, $49, $46, $47, $5F, $E0, $13, $05, $5E, $49,
    $AD, $AE, $78, $5F, $05, $5E, $02, $5F, $05, $E8, $15, $5E, $77, $77, $5F, $EF, $8B, $E8, $7F,
    $E0, $41]
}

  ; Sprite show back room map piece $075, layer 2. 32x30 metatiles.

dataStruct MapPiece0075, {
  width_and_flags = $3E,
  height_and_flags = $3A,
  compressed_tiles = [$00, $E8, $7F, $E0, $3E, $AD, $E8, $0C, $AE, $E8, $10, $BD, $E8, $0C, $BE,
    $E8, $10, $00, $E8, $1E, $8E, $E8, $1E, $A9, $E8, $0E, $B0, $B0, $B1, $B1, $F1, $E8, $09, $E0,
    $0F, $B2, $B2, $B3, $B3, $F1, $E8, $09, $E0, $0F, $B4, $B4, $B5, $E8, $0C, $E0, $0F, $E8, $2F,
    $B6, $E8, $0E, $B7, $C1, $B8, $E8, $0B, $A6, $E8, $0E, $86, $F1, $A7, $E0, $8B, $A3, $E8, $0E,
    $9A, $F1, $E0, $0C, $E0, $8F, $9D, $F1, $A7, $E8, $0B, $B9, $E8, $0E, $BA, $C1, $BB, $E8, $0B,
    $00, $E8, $7F, $E0, $7F, $E0, $3E]
}

dataStruct RoomMapPiece076: RoomMapPieceStorage, {
  width_and_flags = $02,
  height_and_flags = $04,
  tile_commands = [$14, $14, $46, $C2]
}

  ; Sprite showroom map piece $077, layer 1. 30x30 metatiles.

dataStruct MapPiece0077, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tiles = [$05, $E8, $46, $4E, $08, $C2, $4F, $E0, $16, $4E, $09, $0B, $C2, $07, $08,
    $C2, $4F, $E0, $10, $4E, $09, $0C, $0E, $C2, $0A, $0B, $C2, $07, $4F, $E0, $0F, $06, $0C, $0F,
    $11, $C2, $0D, $0E, $C2, $10, $04, $E0, $10, $0F, $12, $14, $C2, $10, $18, $19, $C1, $13, $E0,
    $0F, $4E, $09, $12, $15, $46, $C2, $13, $28, $2B, $C2, $E0, $0F, $06, $0C, $15, $46, $C4, $E0,
    $15, $0F, $46, $00, $C3, $E0, $16, $12, $E0, $0A, $1B, $5F, $E0, $0F, $15, $E0, $09, $1B, $5F,
    $05, $05, $E0, $0E, $46, $E0, $09, $07, $08, $C6, $E0, $11, $38, $39, $39, $0A, $0B, $C6, $E0,
    $08, $5E, $49, $E6, $10, $5A, $5C, $0D, $0E, $C6, $E7, $4E, $4F, $06, $46, $C5, $13, $E1, $10,
    $11, $C6, $E6, $4E, $09, $07, $09, $E6, $46, $E1, $13, $14, $C6, $E6, $5E, $02, $03, $0C, $E4,
    $29, $C1, $DC, $48, $CC, $E6, $C1, $06, $0F, $E0, $1B, $5E, $03, $E5, $CB, $47, $02, $C6, $E0,
    $08, $05, $06, $E7, $47, $02, $5F, $EF, $83, $E8, $0D, $5E, $76, $AD, $AE, $78, $02, $C2, $5F,
    $EF, $85, $E8, $0E, $5E, $77, $77, $5F, $EF, $8B, $E8, $7F, $E0, $54]
}

  ; Sprite showroom map piece $078, layer 2. 30x30 metatiles.

dataStruct MapPiece0078, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tiles = [$00, $E8, $7F, $E0, $7F, $E0, $18, $B6, $B7, $C1, $B8, $E0, $18, $A6, $BC,
    $C1, $A7, $E0, $72, $B9, $BA, $C1, $BB, $E0, $18, $E8, $3F, $86, $8B, $8C, $E0, $1A, $89, $9E,
    $9F, $E0, $1B, $EF, $8E, $E0, $2B, $E8, $7F, $E0, $7D]
}

  ; Sprite show entrance map piece $079, layer 1/2. 40x40 metatiles.

dataStruct MapPiece0079, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  compressed_tiles = [$05, $E8, $7F, $E0, $2A, $4E, $08, $4F, $ED, $09, $ED, $89, $E0, $0C, $4E,
    $08, $C1, $09, $0B, $04, $EE, $87, $09, $0B, $0B, $07, $08, $C1, $4F, $E0, $0F, $4E, $09, $0B,
    $C1, $0C, $0E, $E5, $4E, $4F, $06, $0C, $0E, $0E, $0A, $0B, $C1, $07, $4F, $E0, $0E, $06, $0C,
    $0E, $C1, $0F, $11, $07, $08, $4F, $EE, $03, $07, $09, $0F, $11, $11, $0D, $0E, $C1, $0A, $04,
    $E0, $0F, $0F, $11, $C1, $12, $9A, $0A, $0B, $07, $4F, $E2, $0A, $0C, $12, $14, $14, $10, $11,
    $C1, $0D, $E0, $10, $12, $14, $14, $9A, $97, $90, $0D, $0E, $0A, $04, $E2, $0D, $0F, $97, $94,
    $46, $13, $14, $C1, $10, $07, $4F, $E0, $0E, $15, $46, $46, $92, $90, $90, $10, $11, $0D, $07,
    $4F, $05, $5E, $03, $12, $90, $32, $46, $46, $C2, $13, $0A, $04, $E0, $0D, $5E, $49, $E1, $46,
    $99, $92, $96, $14, $10, $0A, $04, $05, $05, $06, $97, $90, $93, $E3, $40, $46, $0D, $E0, $0E,
    $05, $06, $E2, $C1, $99, $46, $13, $0D, $07, $08, $08, $09, $90, $90, $94, $E3, $65, $47, $02,
    $5F, $E0, $0F, $32, $40, $E2, $C2, $10, $01, $03, $0B, $0C, $90, $93, $EC, $82, $50, $C9, $04,
    $05, $E8, $0E, $4E, $09, $90, $94, $E5, $13, $04, $06, $0E, $0F, $32, $ED, $85, $46, $07, $4F,
    $E0, $0E, $06, $0C, $E1, $47, $49, $E3, $46, $07, $09, $11, $12, $90, $E4, $40, $46, $01, $5F,
    $E0, $0E, $5E, $03, $93, $47, $5F, $09, $E1, $40, $50, $46, $0A, $0C, $9A, $97, $93, $E0, $85,
    $47, $5F, $05, $E8, $0F, $5E, $02, $5F, $06, $0C, $E0, $82, $65, $40, $0D, $0F, $90, $93, $46,
    $40, $C9, $47, $02, $02, $5F, $05, $E8, $12, $4E, $09, $0F, $E2, $C1, $10, $12, $93, $DC, $04,
    $05, $E8, $15, $06, $01, $02, $49, $E3, $13, $15, $D2, $47, $02, $02, $5F, $E0, $16, $5E, $5F,
    $05, $06, $E3, $C4, $04, $05, $05, $E8, $1A, $5E, $49, $E5, $84, $85, $E0, $1D, $05, $06, $E5,
    $87, $88, $07, $4F, $E0, $1C, $5E, $02, $49, $E2, $84, $9F, $88, $0A, $04, $E0, $1C, $C1, $06,
    $E2, $87, $88, $88, $0D, $E0, $1E, $4E, $09, $50, $E1, $8A, $8B, $8B, $10, $07, $4F, $E0, $1C,
    $06, $0C, $32, $E1, $C1, $65, $13, $0A, $04, $E0, $1D, $0F, $90, $E3, $46, $40, $0D, $E0, $1B,
    $4E, $08, $09, $12, $93, $E4, $47, $02, $5F, $E0, $1A, $5E, $03, $0C, $15, $65, $E3, $84, $04,
    $4E, $4F, $E0, $1A, $05, $06, $0F, $32, $46, $C3, $8A, $07, $09, $04, $E0, $1B, $5E, $02, $C1,
    $49, $E1, $78, $02, $03, $01, $5F, $E0, $1B, $C3, $5E, $02, $02, $5F, $05, $5E, $5F, $05, $E8,
    $7F, $E0, $7F, $E0, $25]
}

  ; Gnome dungeon - entrance orb room map piece $07A, layer 1. 11x8 metatiles.

dataStruct MapPiece007A, {
  width_and_flags = $14,
  height_and_flags = $0E,
  compressed_tokens = [$11, $11, $12, $14, $15, $46, $C1, $35, $00, $00, $14, $EC, $04, $6E, $44,
    $00, $00, $C3, $44, $C1, $DF, $E8, $12, $35, $CA, $24, $C2, $E0, $85, $33, $4A, $19, $4C, $46,
    $7E, $24, $24, $E2, $6E, $28, $2B, $2A, $6F, $46, $C1]
}

  ; Gnome dungeon - entrance orb room map piece $07B, layer 2. 11x8 metatiles.

dataStruct MapPiece007B, {
  width_and_flags = $14,
  height_and_flags = $0E,
  compressed_tokens = [$82, $E8, $08, $83, $94, $C7, $83, $C2, $92, $92, $EC, $06, $E8, $0A, $74,
    $CA, $93, $C2, $E2, $82, $82, $83, $72, $C1, $74, $C1, $93, $93, $94, $83, $84, $C7, $93, $93,
    $72, $C7]
}

  ; Gnome dungeon - entrance orb room map piece $07C, layer 1. 30x30 metatiles.

dataStruct MapPiece007C, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tokens = [$05, $E8, $62, $4E, $08, $C4, $4F, $E0, $13, $4E, $08, $09, $0B, $C4, $07,
    $4F, $E0, $0F, $4E, $08, $08, $09, $0B, $0C, $6B, $6C, $0E, $C2, $0A, $04, $E0, $0F, $06, $0B,
    $0B, $0C, $0E, $0F, $63, $63, $10, $11, $C1, $01, $5F, $E0, $10, $0E, $0E, $0F, $11, $12, $74,
    $64, $75, $14, $C1, $04, $EF, $82, $E0, $0C, $4E, $09, $11, $11, $12, $14, $15, $46, $C1, $35,
    $29, $29, $E0, $10, $06, $0C, $14, $14, $15, $46, $C1, $6E, $44, $3C, $E0, $13, $0F, $29, $29,
    $3B, $44, $C1, $3C, $29, $29, $E0, $13, $12, $E1, $E8, $08, $E0, $11, $15, $27, $E0, $09, $07,
    $4F, $E0, $0F, $46, $35, $E1, $26, $24, $C2, $27, $E1, $0A, $04, $E0, $0E, $5E, $49, $3C, $E1,
    $33, $4A, $19, $4C, $46, $7E, $24, $24, $0D, $E0, $0F, $05, $06, $29, $29, $26, $6E, $28, $80,
    $2A, $6F, $46, $C1, $10, $E0, $11, $24, $24, $7F, $35, $38, $F1, $33, $E1, $40, $13, $E0, $10,
    $5E, $49, $46, $46, $7E, $25, $11, $23, $7F, $E0, $82, $46, $E0, $10, $05, $06, $E1, $46, $7E,
    $24, $D4, $47, $5F, $E0, $14, $C2, $65, $46, $47, $02, $5F, $EF, $83, $E0, $0D, $5E, $49, $E4,
    $47, $02, $5F, $EF, $85, $E8, $0E, $5E, $76, $AD, $AE, $78, $02, $5F, $EF, $88, $E8, $0E, $5E,
    $77, $77, $5F, $EF, $8B, $E8, $7F, $E0, $57]
}

  ; Gnome dungeon - entrance orb room map piece $07D, layer 2. 30x30 metatiles.

dataStruct MapPiece007D, {
  width_and_flags = $3A,
  height_and_flags = $3A,
  compressed_tokens = [$91, $90, $E8, $9B, $EF, $0E, $E8, $8E, $E0, $E4, $98, $98, $E0, $B9, $E8,
    $92, $E0, $FF, $E0, $DC, $A9, $E0, $BA, $E8, $92, $E0, $FF, $E0, $FF, $E0, $E7]
}

  ; Gnome dungeon - two-switch room map piece $07E, layer 1. 48x48 metatiles.

dataStruct MapPiece007E, {
  width_and_flags = $5E,
  height_and_flags = $5E,
  compressed_tokens = [$36, $E8, $7F, $E0, $7F, $C3, $63, $76, $71, $71, $76, $64, $E0, $1F, $63,
    $76, $76, $64, $EC, $05, $77, $04, $6A, $6A, $04, $75, $EE, $06, $76, $76, $EC, $05, $E0, $0E,
    $63, $76, $77, $C1, $75, $76, $64, $EC, $82, $77, $04, $14, $5A, $5B, $14, $04, $75, $ED, $83,
    $76, $77, $75, $C1, $76, $EC, $82, $E0, $0D, $63, $76, $77, $C5, $75, $76, $64, $67, $15, $14,
    $25, $3A, $4A, $25, $14, $15, $65, $63, $76, $77, $75, $C5, $76, $64, $E0, $0B, $63, $76, $77,
    $E8, $09, $75, $77, $24, $25, $24, $AA, $AA, $EA, $02, $75, $77, $CF, $C2, $76, $64, $E0, $09,
    $67, $E8, $0B, $04, $04, $25, $24, $24, $BC, $BC, $D1, $25, $04, $04, $EF, $83, $C7, $65, $E0,
    $16, $14, $14, $24, $24, $34, $BA, $BA, $34, $24, $24, $14, $14, $E0, $17, $BA, $E8, $0A, $25,
    $25, $24, $34, $B9, $C2, $34, $24, $25, $25, $EF, $83, $C7, $E0, $17, $24, $24, $34, $B9, $C4,
    $34, $24, $24, $E0, $25, $EC, $91, $E0, $1B, $34, $34, $EC, $91, $E0, $1B, $E8, $17, $E0, $0A,
    $73, $52, $E0, $2D, $36, $73, $52, $E1, $50, $51, $C2, $EB, $82, $E0, $0D, $50, $51, $C3, $52,
    $EC, $02, $74, $E0, $0A, $36, $73, $51, $51, $EF, $84, $73, $52, $E0, $0D, $50, $74, $36, $C3,
    $73, $51, $51, $EC, $05, $C5, $63, $76, $76, $71, $71, $D1, $64, $ED, $02, $73, $51, $C3, $52,
    $E1, $50, $EC, $04, $74, $36, $63, $76, $76, $64, $63, $76, $71, $71, $76, $64, $E0, $09, $67,
    $20, $04, $6A, $6A, $04, $13, $65, $EF, $87, $36, $73, $51, $51, $74, $ED, $06, $67, $C1, $75,
    $77, $04, $6A, $6A, $04, $65, $E0, $0A, $30, $14, $C2, $23, $E0, $08, $63, $76, $71, $71, $76,
    $64, $E0, $08, $C1, $14, $C2, $E0, $0C, $25, $C2, $E7, $63, $76, $77, $04, $6A, $6A, $04, $75,
    $76, $64, $E0, $08, $25, $C2, $E0, $0C, $24, $C2, $E7, $67, $65, $65, $14, $C2, $65, $65, $EF,
    $84, $E4, $24, $C2, $E0, $0D, $BA, $BA, $E6, $63, $76, $77, $75, $75, $25, $C2, $75, $75, $75,
    $76, $64, $E7, $BA, $BA, $E0, $0C, $40, $3E, $E1, $3E, $33, $E4, $67, $65, $C2, $24, $C2, $EB,
    $83, $65, $E2, $BA, $C2, $34, $E9, $02, $E0, $0B, $BA, $BA, $C1, $55, $56, $74, $E0, $09, $BA,
    $BA, $E0, $0C, $C3, $E0, $0F, $75, $76, $64, $E1, $63, $76, $77, $75, $C2, $34, $E1, $34, $EB,
    $83, $75, $76, $64, $67, $06, $C1, $E0, $12, $AA, $AA, $0C, $0D, $65, $EC, $82, $06, $C2, $BA,
    $BA, $C5, $ED, $83, $65, $67, $16, $C1, $06, $E0, $0F, $06, $06, $E1, $1C, $1D, $E3, $BA, $E8,
    $0E, $65, $73, $56, $57, $26, $16, $AA, $AA, $E0, $0D, $16, $16, $BA, $BA, $2C, $2D, $65, $63,
    $76, $77, $16, $16, $ED, $83, $E9, $06, $C2, $75, $76, $64, $67, $BB, $26, $E1, $06, $06, $E0,
    $0B, $BA, $C2, $E2, $67, $26, $C4, $E1, $26, $16, $16, $EA, $83, $C4, $65, $E1, $BB, $BA, $BA,
    $16, $16, $E0, $0F, $55, $56, $74, $E5, $BB, $E1, $BB, $EA, $87, $E3, $73, $56, $57, $E1, $C1,
    $E0, $0D, $16, $16, $65, $63, $76, $77, $16, $16, $16, $BB, $C1, $B9, $B9, $D3, $EA, $84, $16,
    $16, $16, $75, $76, $64, $67, $E0, $11, $26, $26, $65, $67, $D4, $E5, $BA, $BA, $E5, $E0, $82,
    $C1, $65, $67, $16, $16, $E0, $0F, $BB, $BB, $E1, $D4, $16, $16, $BB, $BA, $BA, $C5, $ED, $83,
    $C3, $E1, $26, $26, $E0, $13, $16, $C2, $BB, $26, $26, $E2, $83, $C9, $85, $E2, $ED, $82, $16,
    $C2, $E1, $BB, $BB, $E0, $13, $26, $C2, $BB, $BB, $C1, $16, $C6, $ED, $83, $26, $C2, $E0, $13,
    $EF, $82, $67, $BB, $E8, $16, $E1, $BA, $C2, $E0, $0D, $81, $E2, $16, $16, $E2, $EA, $02, $E0,
    $88, $E9, $02, $C1, $D9, $E2, $81, $E0, $93, $26, $26, $E2, $EA, $02, $C9, $EF, $83, $EC, $04,
    $D2, $D9, $E0, $90, $73, $51, $C2, $74, $73, $56, $E8, $16, $74, $73, $51, $C2, $74, $E0, $09,
    $E8, $7F, $E0, $6A]
}

  ; Gnome dungeon - two-switch room map piece $07F, layer 2. 48x48 metatiles.

dataStruct MapPiece007F, {
  width_and_flags = $5E,
  height_and_flags = $5E,
  compressed_tokens = [$00, $E8, $7F, $E0, $7F, $E0, $4E, $31, $E8, $0B, $32, $EE, $8C, $C7, $32,
    $E8, $0B, $13, $E8, $15, $17, $17, $EF, $8D, $E8, $08, $03, $E8, $0B, $04, $EC, $88, $17, $27,
    $ED, $08, $03, $04, $E8, $0B, $21, $E8, $0B, $22, $E8, $08, $27, $37, $EF, $83, $C5, $EF, $83,
    $E8, $08, $31, $E8, $0B, $32, $C7, $56, $57, $57, $58, $EF, $82, $C5, $EF, $82, $E8, $09, $56,
    $E8, $0B, $58, $C6, $56, $7B, $55, $55, $7A, $58, $56, $C6, $58, $58, $E8, $0A, $E0, $0A, $57,
    $7B, $7A, $57, $E4, $56, $7B, $55, $C2, $7A, $58, $56, $C3, $57, $7B, $7A, $57, $E0, $13, $57,
    $7B, $55, $C2, $7A, $57, $E2, $66, $EC, $83, $C1, $68, $E2, $57, $7B, $EC, $83, $7A, $57, $E0,
    $0F, $57, $7B, $55, $C6, $7A, $57, $ED, $87, $EC, $89, $ED, $83, $E6, $66, $C5, $55, $E8, $20,
    $68, $C5, $EF, $88, $E0, $4F, $E8, $66, $00, $E8, $7F, $E0, $0E, $31, $E8, $13, $32, $EA, $85,
    $E8, $13, $75, $C7, $55, $03, $E8, $09, $04, $EA, $85, $E8, $0A, $75, $55, $C6, $66, $C5, $ED,
    $03, $68, $E0, $86, $32, $13, $C6, $31, $32, $C3, $66, $55, $C4, $68, $C5, $76, $C4, $E2, $6A,
    $77, $78, $E0, $86, $04, $31, $C1, $75, $55, $32, $C1, $03, $04, $C3, $76, $77, $77, $6B, $E0,
    $09, $39, $C4, $66, $6A, $77, $78, $37, $14, $13, $C6, $03, $04, $66, $55, $55, $68, $03, $04,
    $EF, $87, $13, $76, $6B, $E0, $08, $17, $C4, $76, $78, $39, $37, $14, $14, $31, $C5, $32, $56,
    $57, $7B, $E1, $7A, $57, $58, $31, $32, $C7, $76, $77, $6B, $E0, $0C, $C2, $39, $24, $C2, $03,
    $C3, $04, $66, $6A, $77, $6B, $E9, $02, $68, $03, $04, $C7, $39, $37, $76, $78, $C5, $56, $C7,
    $58, $34, $E8, $08, $66, $68, $76, $76, $78, $78, $66, $68, $E8, $09, $17, $39, $37, $C6, $E6,
    $57, $7B, $68, $44, $C1, $31, $31, $32, $C3, $E1, $CC, $68, $31, $31, $C2, $EF, $82, $C1, $56,
    $58, $C7, $66, $C5, $6A, $77, $78, $03, $C3, $04, $04, $46, $44, $44, $E7, $44, $44, $45, $03,
    $03, $04, $C3, $66, $7A, $57, $E0, $0D, $68, $C1, $13, $C5, $56, $58, $EE, $82, $DB, $E1, $68,
    $56, $58, $13, $13, $C4, $76, $77, $6B, $68, $68, $C4, $E0, $09, $31, $C3, $32, $32, $76, $78,
    $E2, $56, $56, $E4, $76, $78, $31, $31, $32, $C5, $EE, $82, $E0, $0E, $03, $C3, $04, $C3, $66,
    $7A, $57, $7B, $E9, $02, $68, $EF, $82, $C1, $EF, $82, $C3, $E0, $11, $78, $C5, $34, $34, $76,
    $76, $77, $6B, $55, $55, $6A, $77, $ED, $83, $56, $C7, $E0, $11, $C4, $56, $C1, $58, $C2, $66,
    $39, $37, $ED, $03, $ED, $84, $C5, $E0, $0E, $7A, $57, $58, $C1, $76, $C4, $78, $34, $C1, $66,
    $17, $39, $68, $EB, $02, $76, $78, $66, $C5, $56, $57, $7B, $E0, $0D, $55, $55, $EF, $86, $C3,
    $56, $57, $7B, $55, $55, $7A, $57, $58, $76, $E8, $08, $66, $55, $55, $E6, $EF, $85, $76, $77,
    $77, $78, $C1, $66, $C7, $55, $C4, $68, $E8, $09, $76, $77, $77, $78, $C5, $00, $E8, $7F, $E0,
    $7F, $E0, $1E]
}

  ; Gnome dungeon - bridge room map piece $080, layer 1. 48x48 metatiles.

dataStruct MapPiece0080, {
  width_and_flags = $5E,
  height_and_flags = $5E,
  compressed_tokens = [$36, $E8, $7F, $E0, $78, $63, $76, $71, $71, $76, $64, $EE, $89, $E8, $0C,
    $64, $E0, $10, $63, $77, $04, $6A, $6A, $04, $75, $64, $E6, $67, $01, $20, $C2, $04, $20, $04,
    $13, $04, $13, $C2, $75, $64, $E0, $0D, $63, $76, $77, $30, $14, $5A, $5B, $14, $23, $65, $E7,
    $11, $30, $C2, $14, $30, $14, $23, $14, $23, $C2, $12, $65, $E0, $0D, $67, $30, $C1, $25, $3A,
    $4A, $25, $E5, $63, $76, $76, $77, $21, $E3, $25, $30, $25, $23, $25, $23, $C2, $22, $75, $76,
    $64, $E0, $0F, $24, $AA, $AA, $24, $E5, $67, $01, $31, $C1, $E3, $24, $30, $24, $23, $24, $23,
    $C2, $32, $C1, $65, $E0, $10, $BC, $BC, $E7, $11, $41, $C1, $E0, $0C, $42, $C1, $E0, $0E, $23,
    $40, $34, $BA, $BA, $34, $33, $E1, $63, $76, $76, $77, $21, $BA, $23, $CC, $34, $40, $34, $33,
    $34, $EC, $84, $30, $23, $E0, $0A, $63, $76, $77, $E1, $BA, $C4, $E1, $67, $01, $31, $C1, $E1,
    $B9, $E8, $0D, $E0, $0C, $67, $20, $13, $BA, $C5, $50, $74, $E1, $11, $41, $C1, $B9, $E0, $1D,
    $30, $23, $B9, $C5, $65, $63, $76, $77, $21, $BA, $23, $CF, $E8, $0B, $E0, $15, $67, $31, $C1,
    $E1, $EE, $86, $E8, $0C, $E0, $0D, $BA, $C5, $E1, $41, $C1, $B9, $E0, $22, $26, $26, $E2, $D9,
    $E1, $30, $23, $EC, $02, $C6, $50, $51, $C3, $52, $EE, $05, $E0, $0B, $BB, $C2, $E2, $D9, $E3,
    $B9, $E8, $08, $65, $36, $C3, $67, $E0, $15, $B9, $C1, $E0, $28, $26, $26, $B9, $C5, $E1, $BA,
    $E8, $0A, $75, $76, $64, $E0, $14, $73, $56, $57, $BA, $BA, $C4, $E1, $B9, $C6, $E3, $20, $13,
    $65, $E0, $14, $C1, $67, $E0, $10, $C3, $30, $23, $E3, $73, $51, $52, $E1, $50, $51, $74, $E0,
    $0B, $73, $51, $51, $52, $E1, $50, $51, $74, $E0, $09, $E0, $81, $E2, $75, $76, $64, $36, $C1,
    $73, $51, $51, $74, $EB, $02, $E8, $0D, $73, $51, $51, $74, $EA, $82, $52, $E0, $8C, $20, $13,
    $65, $E1, $63, $76, $71, $71, $76, $64, $E0, $0A, $63, $76, $64, $63, $76, $76, $71, $71, $76,
    $64, $36, $36, $73, $52, $BA, $E8, $08, $E1, $30, $23, $E1, $63, $77, $04, $6A, $6A, $04, $75,
    $64, $E0, $09, $67, $13, $75, $77, $20, $04, $6A, $6A, $04, $65, $EE, $03, $E0, $09, $C1, $E3,
    $67, $04, $14, $C2, $04, $65, $36, $E0, $09, $23, $10, $10, $30, $14, $5A, $5B, $14, $75, $76,
    $76, $64, $67, $B9, $E8, $0A, $E4, $14, $25, $C2, $14, $E0, $0F, $25, $3A, $4A, $25, $04, $C1,
    $65, $73, $51, $51, $52, $E0, $0D, $25, $24, $C2, $25, $E0, $0F, $24, $BA, $BA, $24, $14, $C1,
    $75, $76, $64, $36, $67, $BA, $BA, $E8, $08, $E2, $24, $24, $BA, $BA, $D1, $E0, $13, $25, $C1,
    $04, $10, $65, $36, $73, $51, $51, $52, $E0, $85, $C1, $E3, $34, $E1, $34, $E0, $0C, $33, $BA,
    $BA, $40, $34, $D1, $34, $24, $C1, $14, $10, $75, $76, $C1, $64, $73, $51, $51, $52, $E0, $81,
    $50, $56, $56, $74, $E1, $34, $BA, $BA, $C1, $34, $E0, $0B, $EF, $82, $C4, $E2, $25, $10, $04,
    $01, $02, $04, $65, $36, $C1, $73, $51, $51, $74, $EB, $02, $E1, $BA, $81, $C9, $80, $BA, $E0,
    $13, $34, $C1, $24, $10, $14, $11, $12, $14, $75, $76, $C2, $71, $71, $D2, $64, $E2, $C4, $E0,
    $0D, $26, $35, $26, $DA, $E9, $82, $E1, $25, $21, $22, $25, $04, $65, $65, $D1, $6A, $6A, $EB,
    $02, $65, $E1, $26, $26, $E1, $D1, $E0, $0D, $BB, $C1, $26, $35, $26, $BB, $35, $26, $34, $BA,
    $24, $31, $32, $24, $14, $E1, $D4, $E4, $BB, $BB, $E1, $D1, $E0, $10, $C5, $26, $E1, $41, $42,
    $24, $25, $BA, $BA, $D6, $E0, $16, $C4, $A6, $E2, $BD, $BA, $34, $C9, $34, $24, $D1, $D6, $E2,
    $BA, $80, $C9, $81, $BA, $E0, $12, $BD, $E2, $A6, $EC, $84, $E4, $E9, $83, $E4, $83, $C9, $85,
    $E0, $13, $BA, $E1, $55, $52, $E4, $34, $E9, $02, $E9, $84, $34, $E3, $C4, $E0, $0A, $73, $51,
    $52, $E6, $55, $74, $67, $EC, $85, $E8, $08, $E0, $13, $C1, $73, $51, $52, $E1, $26, $26, $55,
    $74, $EC, $85, $E0, $20, $C1, $73, $56, $C2, $74, $EC, $84, $51, $E8, $0B, $74, $EF, $82, $56,
    $C2, $EC, $02, $E8, $7F, $E0, $73]
}

  ; Gnome dungeon - bridge room map piece $081, layer 2. 48x48 metatiles.

dataStruct MapPiece0081, {
  width_and_flags = $5E,
  height_and_flags = $5E,
  compressed_tokens = [$00, $E8, $7F, $E0, $7F, $E0, $1E, $05, $E8, $18, $06, $23, $01, $02, $C4,
    $01, $02, $20, $05, $06, $C7, $15, $E8, $18, $16, $33, $11, $12, $C4, $11, $12, $30, $15, $16,
    $C7, $20, $C7, $23, $17, $E8, $0E, $26, $33, $21, $22, $C4, $21, $22, $30, $25, $26, $C7, $30,
    $C7, $33, $E2, $27, $E8, $08, $06, $23, $00, $36, $33, $31, $32, $C4, $31, $32, $30, $35, $00,
    $20, $23, $C5, $E0, $09, $27, $C1, $37, $E8, $08, $16, $33, $00, $46, $33, $03, $04, $C4, $03,
    $04, $30, $45, $00, $30, $33, $C5, $E0, $09, $66, $55, $C2, $68, $C4, $26, $C1, $33, $50, $51,
    $E8, $0B, $52, $E0, $19, $06, $C1, $23, $00, $36, $33, $60, $53, $E8, $0B, $62, $E7, $20, $C5,
    $23, $56, $57, $7B, $E2, $6A, $C2, $16, $C1, $33, $00, $46, $E0, $17, $E0, $86, $33, $66, $55,
    $C3, $68, $C2, $26, $C1, $33, $50, $51, $51, $7F, $E0, $0C, $7E, $51, $52, $C5, $E0, $10, $20,
    $23, $00, $36, $33, $60, $53, $E8, $10, $62, $C5, $E7, $76, $77, $6B, $55, $6A, $77, $78, $C1,
    $30, $33, $00, $46, $E0, $22, $C1, $66, $55, $68, $C1, $ED, $03, $50, $51, $51, $7F, $E0, $18,
    $56, $C5, $58, $C1, $E0, $08, $60, $53, $E8, $13, $E6, $76, $C5, $78, $C1, $E0, $25, $E0, $86,
    $C1, $57, $7B, $55, $7A, $57, $58, $C1, $50, $51, $7F, $E7, $6E, $E0, $12, $66, $C7, $55, $C3,
    $68, $C1, $60, $53, $E8, $08, $62, $20, $23, $E0, $2D, $30, $33, $E0, $09, $C6, $55, $E8, $0F,
    $E0, $0D, $E8, $10, $53, $E8, $1A, $E2, $20, $23, $E8, $0E, $E0, $1E, $30, $33, $E0, $AA, $7E,
    $51, $52, $E0, $2C, $C1, $62, $E0, $10, $14, $C6, $10, $65, $C2, $E0, $2E, $75, $E0, $10, $7E,
    $51, $52, $75, $C4, $55, $C7, $EF, $05, $C5, $55, $E0, $10, $C1, $62, $E4, $55, $E0, $08, $66,
    $C5, $EE, $86, $E0, $0F, $66, $C5, $55, $C2, $68, $C5, $E0, $0D, $EE, $86, $E8, $0F, $6A, $77,
    $77, $6B, $E6, $76, $C4, $66, $6A, $77, $C1, $6B, $55, $6A, $77, $6B, $68, $EF, $84, $E8, $0E,
    $78, $56, $58, $76, $78, $C5, $E0, $86, $68, $34, $C1, $76, $F1, $D1, $78, $E0, $93, $C1, $68,
    $C7, $E0, $0A, $C5, $76, $6B, $E0, $24, $CF, $C3, $45, $46, $76, $E8, $0F, $78, $C7, $E6, $7A,
    $57, $C3, $58, $56, $C2, $7B, $55, $C2, $EC, $03, $E8, $09, $57, $C2, $58, $C5, $E6, $55, $C4,
    $68, $ED, $08, $75, $C4, $ED, $04, $C1, $66, $CB, $68, $C5, $E0, $0D, $CF, $E8, $09, $68, $66,
    $C2, $55, $39, $37, $E7, $55, $E8, $09, $6A, $77, $78, $E0, $17, $17, $39, $E7, $77, $E8, $09,
    $78, $55, $E8, $12, $E5, $EC, $03, $C5, $00, $E8, $7F, $E0, $7F, $E0, $1E]
}

dataStruct RoomMapPiece082: RoomMapPieceStorage, {
  width_and_flags = $3E,
  height_and_flags = $66,
  tile_commands = [
    $36, $E8, $7F, $E0, $2B, $63, $76, $C1, $64, $E0, $18, $63, $76, $77, $3A, $00,
    $4A, $75, $76, $64, $E0, $15, $63, $77, $C1, $BF, $C1, $D9, $75, $64, $E0, $12,
    $63, $76, $77, $04, $C1, $E2, $DA, $75, $76, $64, $E0, $0F, $63, $77, $14, $C3,
    $E2, $DC, $75, $64, $E0, $0E, $67, $04, $25, $C3, $E2, $DC, $04, $65, $E0, $0F,
    $14, $24, $C3, $BA, $C1, $DC, $14, $E0, $10, $25, $E2, $BA, $C5, $E2, $25, $E0,
    $10, $24, $C1, $34, $E6, $34, $ED, $82, $E0, $11, $BA, $E8, $0B, $E0, $11, $34,
    $E0, $0C, $34, $E0, $10, $BA, $E8, $0D, $E0, $7F, $E0, $7F, $E0, $0F, $73, $56,
    $57, $E0, $0A, $55, $56, $74, $E0, $0E, $C1, $73, $51, $52, $E6, $50, $51, $74,
    $EF, $82, $E8, $11, $73, $51, $52, $E2, $50, $51, $74, $EF, $86, $E8, $11, $73,
    $51, $C1, $74, $EF, $8A, $E0, $0F, $63, $76, $71, $71, $76, $64, $E0, $17, $63,
    $76, $77, $04, $6A, $6A, $04, $75, $76, $64, $E0, $15, $67, $65, $65, $14, $C2,
    $65, $65, $65, $E0, $13, $63, $76, $77, $75, $75, $25, $C2, $75, $75, $75, $76,
    $64, $E0, $11, $67, $65, $C2, $24, $C2, $EB, $83, $65, $E0, $0F, $63, $76, $77,
    $75, $C2, $24, $BA, $BA, $24, $EB, $83, $75, $76, $64, $E0, $0D, $67, $65, $C4,
    $34, $E1, $34, $EC, $85, $65, $E0, $0B, $63, $76, $77, $BA, $E8, $0E, $75, $76,
    $64, $E0, $09, $67, $0C, $0D, $E3, $B9, $C6, $E3, $0C, $0D, $65, $E0, $0A, $1C,
    $1D, $B9, $C4, $83, $E0, $81, $85, $EC, $85, $1C, $1D, $E0, $0B, $2C, $2D, $E0,
    $81, $E3, $B9, $EB, $08, $2C, $2D, $E0, $0D, $E0, $85, $E8, $09, $E0, $0D, $4E,
    $4F, $E0, $81, $E8, $0D, $7A, $7B, $E0, $0A, $73, $56, $57, $E0, $8F, $55, $56,
    $74, $E0, $09, $C1, $73, $51, $E8, $0E, $74, $36, $E8, $7F, $E0, $7F, $C5
  ]
}

dataStruct RoomMapPiece083: RoomMapPieceStorage, {
  width_and_flags = $3E,
  height_and_flags = $66,
  tile_commands = [
    $00, $E8, $7F, $E0, $3E, $01, $C2, $02, $CF, $01, $65, $C1, $DB, $02, $CF, $E8,
    $0E, $02, $E3, $02, $EF, $89, $C2, $11, $E8, $0B, $12, $E1, $75, $11, $12, $EF,
    $89, $C2, $22, $E8, $0C, $65, $75, $55, $EF, $8C, $C1, $32, $E8, $0C, $75, $55,
    $55, $EF, $8C, $C1, $63, $C7, $01, $F1, $03, $04, $56, $F1, $03, $04, $04, $01,
    $02, $E8, $09, $11, $E8, $08, $12, $12, $75, $55, $66, $55, $68, $CA, $ED, $02,
    $E8, $08, $03, $E8, $08, $04, $75, $55, $55, $76, $F1, $DA, $03, $04, $E8, $09,
    $21, $C7, $75, $55, $E8, $14, $65, $C7, $EF, $86, $E0, $1C, $50, $51, $C1, $52,
    $E0, $19, $50, $7F, $53, $C1, $7E, $52, $E0, $17, $50, $7F, $53, $C3, $7E, $52,
    $E0, $16, $60, $53, $C5, $62, $E0, $56, $70, $6F, $E4, $6E, $72, $E0, $16, $55,
    $70, $6F, $E2, $6E, $72, $EC, $82, $E0, $15, $55, $70, $71, $C1, $72, $EC, $03,
    $E8, $69, $00, $E8, $5E, $20, $E8, $0B, $23, $C3, $EA, $85, $C7, $30, $E8, $0B,
    $33, $C3, $EA, $85, $C7, $E0, $8A, $23, $E7, $20, $23, $E0, $94, $33, $E2, $75,
    $55, $EB, $85, $E0, $91, $23, $E3, $65, $55, $C1, $E3, $20, $23, $E0, $90, $33,
    $E1, $65, $C1, $E2, $55, $65, $ED, $83, $E0, $8E, $23, $E5, $75, $E0, $08, $20,
    $E0, $8D, $33, $E1, $65, $C1, $55, $C6, $65, $EF, $83, $C5, $E0, $0B, $75, $E1,
    $39, $37, $E0, $16, $65, $C1, $55, $C2, $17, $39, $D5, $65, $E0, $11, $75, $E3,
    $C7, $E0, $08, $EF, $86, $55, $65, $CF, $E8, $0E, $00, $E8, $7F, $E0, $7F, $E0,
    $1E
  ]
}

  ; Gnome dungeon - two-switch room, Gnome dungeon - bridge room, Gold Tower - upper floor and other
  ; rooms map piece $084, layer 1. 4x3 metatiles.

dataStruct MapPiece0084, {
  width_and_flags = $06,
  height_and_flags = $04,
  compressed_tokens = [$3C, $5A, $5B, $3C, $25, $B2, $B6, $25, $3D, $B3, $B7, $3D]
}

  ; Gnome dungeon - two-switch room, Gnome dungeon - bridge room, Gold Tower - upper floor and other
  ; rooms map piece $085, layer 1. 2x6 metatiles.

dataStruct MapPiece0085, {
  width_and_flags = $02,
  height_and_flags = $0A,
  compressed_tokens = [$20, $13, $30, $23, $E5, $40, $33]
}

  ; Gnome dungeon - two-switch room, Gnome dungeon - bridge room, Gold Tower - upper floor and other
  ; rooms map piece $086, layer 1. 4x3 metatiles.

dataStruct MapPiece0086, {
  width_and_flags = $06,
  height_and_flags = $04,
  compressed_tokens = [$93, $BC, $BC, $95, $93, $AA, $AA, $95, $A3, $A4, $A4, $A5]
}

dataStruct RoomMapPiece087: RoomMapPieceStorage, {
  width_and_flags = $02,
  height_and_flags = $04,
  tile_commands = [$5A, $5B, $B0, $B4, $B1, $B5]
}

  ; Gnome dungeon - bridge room map piece $088, layer 1. 4x6 metatiles.

dataStruct MapPiece0088, {
  width_and_flags = $06,
  height_and_flags = $0A,
  compressed_tokens = [$80, $BA, $BA, $81, $BA, $26, $26, $BA, $26, $36, $36, $26, $BB, $C6, $81,
    $BA, $BA, $80]
}

dataStruct RoomMapPiece089: RoomMapPieceStorage, {
  width_and_flags = $7E,
  height_and_flags = $7E,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $7E
  ]
}

dataStruct RoomMapPiece08A: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0E,
  tile_commands = [$09, $F1, $19, $F1, $29, $F1, $10, $C1, $06, $C1, $BA, $C7]
}

dataStruct RoomMapPiece08B: RoomMapPieceStorage, {
  width_and_flags = $04,
  height_and_flags = $0E,
  tile_commands = [
    $01, $02, $22, $11, $12, $32, $21, $22, $32, $00, $C4, $56, $F1, $66, $55, $68,
    $76, $F1
  ]
}

dataStruct RoomMapPiece08C: RoomMapPieceStorage, {
  width_and_flags = $02,
  height_and_flags = $02,
  tile_commands = [$51, $00, $C1]
}

dataStruct RoomMapPiece08D: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $62,
  tile_commands = [
    $00, $E8, $7F, $C2, $47, $E9, $04, $E0, $1F, $37, $01, $06, $04, $F1, $08, $09,
    $E0, $1F, $10, $F1, $14, $15, $17, $F1, $E0, $1F, $20, $F1, $8C, $8C, $27, $F1,
    $E0, $1F, $30, $F1, $9C, $9C, $42, $38, $39, $E0, $1E, $23, $24, $41, $32, $AE,
    $AC, $42, $48, $25, $26, $E0, $9E, $40, $E1, $42, $C1, $48, $49, $E0, $9E, $E3,
    $0B, $0C, $E0, $25, $1B, $1C, $E0, $21, $23, $24, $E1, $2B, $2C, $E1, $25, $26,
    $E0, $1B, $37, $3A, $3B, $13, $55, $54, $3D, $3F, $66, $56, $16, $5A, $5B, $09,
    $E0, $19, $10, $4A, $22, $B4, $B5, $66, $42, $66, $42, $B4, $B5, $27, $6B, $19,
    $E0, $19, $20, $41, $32, $B6, $B7, $EC, $03, $B6, $B7, $42, $48, $29, $E0, $18,
    $43, $44, $31, $32, $8C, $9E, $E3, $9E, $8C, $42, $38, $45, $46, $E0, $17, $23,
    $24, $E0, $81, $9C, $AE, $E3, $AC, $9C, $66, $48, $25, $26, $E0, $17, $00, $40,
    $E1, $0D, $F1, $8F, $7F, $EA, $02, $42, $48, $49, $00, $00, $E0, $16, $43, $44,
    $31, $32, $1D, $F1, $AF, $7E, $EA, $02, $42, $38, $45, $46, $E0, $17, $23, $24,
    $E0, $81, $2D, $1E, $2F, $6F, $6F, $EA, $02, $E0, $81, $25, $26, $E0, $17, $00,
    $40, $E1, $3D, $3C, $3F, $0B, $0C, $EA, $02, $E1, $49, $00, $00, $E0, $9A, $9E,
    $42, $9E, $1B, $1C, $EA, $02, $E0, $9E, $2A, $0A, $C1, $2B, $2C, $D2, $1A, $E0,
    $9A, $E2, $6A, $C1, $42, $3D, $3F, $42, $EB, $02, $E0, $1A, $43, $44, $31, $52,
    $B4, $B5, $42, $00, $00, $42, $EA, $82, $38, $45, $46, $E0, $17, $23, $24, $41,
    $52, $B6, $B7, $0A, $E1, $0A, $B6, $B7, $42, $48, $25, $26, $E0, $17, $00, $40,
    $51, $52, $66, $42, $6A, $C2, $66, $42, $57, $58, $49, $00, $00, $E0, $17, $30,
    $61, $F1, $C6, $67, $68, $39, $E0, $19, $70, $F2, $75, $C4, $F3, $E0, $19, $80,
    $F2, $85, $C4, $F3, $E0, $19, $90, $F2, $95, $C4, $F3, $E0, $19, $A0, $F2, $A5,
    $C4, $F3, $E0, $19, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $20
  ]
}

dataStruct RoomMapPiece08E: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $62,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $62, $97, $98, $98, $99, $E0,
    $23, $A7, $A8, $A8, $A9, $E0, $23, $B7, $B8, $B8, $B9, $E0, $23, $E8, $7F, $E0,
    $7F, $E0, $18, $97, $99, $E0, $25, $B7, $B9, $E0, $4D, $E8, $7F, $E0, $7F, $E0,
    $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $62
  ]
}

dataStruct RoomMapPiece08F: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  tile_commands = [
    $6A, $E8, $7F, $E0, $7F, $E0, $4A, $6B, $6A, $6B, $9B, $F1, $69, $EA, $04, $6A,
    $69, $6A, $E0, $1B, $AB, $F1, $E1, $EA, $03, $E0, $1E, $E0, $A1, $86, $E0, $A5,
    $86, $E0, $84, $6C, $5A, $C1, $6D, $EA, $04, $E4, $86, $E0, $09, $7A, $E8, $0A,
    $7B, $7A, $5D, $86, $86, $5C, $7A, $7A, $5D, $6A, $6A, $5C, $7A, $79, $CF, $C5,
    $E0, $86, $9B, $F1, $69, $6B, $95, $96, $79, $7A, $7A, $7B, $47, $47, $EA, $83,
    $95, $96, $69, $6B, $9B, $F1, $E0, $88, $C6, $AB, $F1, $E1, $A5, $A6, $50, $45,
    $45, $38, $B0, $B4, $EA, $83, $A5, $A6, $E1, $AB, $F1, $E0, $0F, $E0, $84, $46,
    $41, $51, $E1, $51, $B1, $B5, $EA, $83, $41, $41, $E0, $99, $43, $04, $52, $41,
    $41, $52, $04, $EA, $84, $14, $04, $E0, $8F, $5A, $C6, $E3, $19, $CF, $EC, $02,
    $E1, $5A, $C4, $E0, $8C, $86, $86, $6A, $E1, $19, $19, $35, $5E, $C6, $36, $19,
    $19, $E1, $86, $6A, $86, $6A, $E8, $10, $86, $E0, $83, $69, $59, $F1, $6A, $6A,
    $EA, $02, $ED, $83, $6B, $6A, $6A, $E0, $11, $E0, $83, $E2, $69, $F1, $C9, $EA,
    $02, $E4, $E0, $81, $E8, $0F, $86, $86, $D1, $E4, $79, $F1, $C9, $EA, $02, $E0,
    $85, $86, $E0, $0F, $6A, $86, $C1, $E3, $79, $7A, $E1, $B8, $B8, $EA, $83, $E5,
    $C1, $DF, $7A, $E8, $08, $E3, $50, $45, $45, $50, $E1, $EA, $83, $E3, $7A, $E8,
    $0A, $E0, $86, $9B, $F1, $E3, $51, $E1, $51, $AE, $AE, $EA, $83, $E3, $9B, $F1,
    $6A, $E8, $0E, $AB, $F1, $E1, $19, $19, $52, $41, $41, $52, $14, $04, $EA, $83,
    $19, $19, $E1, $AB, $F1, $E0, $0F, $E0, $86, $19, $C9, $E9, $08, $E0, $99, $E0,
    $0F, $E0, $8B, $5A, $E8, $0A, $5E, $E8, $0C, $5A, $5A, $E8, $0B, $E0, $86, $E8,
    $7F, $E0, $7F, $E0, $7F, $E0, $08
  ]
}

dataStruct RoomMapPiece090: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  tile_commands = [
    $00, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0,
    $16, $36, $E8, $3A, $35, $E8, $24, $36, $35, $25, $E8, $12, $00, $E8, $10, $35,
    $25, $EF, $8D, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $7F, $E0, $0D
  ]
}

dataStruct RoomMapPiece091: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  tile_commands = [
    $6A, $E8, $7F, $E0, $54, $6B, $CF, $69, $E0, $46, $86, $E0, $23, $86, $E0, $84,
    $86, $86, $6A, $E2, $EA, $03, $E0, $15, $86, $86, $E0, $83, $EA, $02, $EC, $82,
    $86, $E0, $81, $86, $6A, $ED, $03, $E0, $08, $7A, $E8, $0C, $7B, $CF, $79, $CF,
    $C7, $E0, $86, $6B, $86, $6B, $EA, $02, $95, $96, $60, $C6, $95, $96, $69, $6A,
    $6A, $69, $86, $EA, $02, $E8, $0D, $6B, $E8, $82, $86, $6B, $A5, $A6, $11, $12,
    $12, $13, $E9, $83, $A5, $A6, $69, $86, $E0, $14, $E0, $81, $7A, $7A, $7B, $97,
    $98, $21, $22, $22, $23, $E9, $83, $97, $98, $79, $7A, $7A, $69, $6A, $69, $86,
    $E0, $11, $45, $45, $50, $7D, $7D, $31, $32, $32, $33, $E9, $83, $7D, $7D, $50,
    $45, $45, $E0, $13, $6A, $6B, $E1, $51, $06, $F1, $19, $06, $07, $EA, $04, $08,
    $51, $E4, $CF, $E0, $8A, $46, $41, $52, $26, $F1, $19, $26, $27, $EA, $04, $28,
    $52, $41, $41, $E0, $13, $E0, $81, $19, $E8, $10, $69, $86, $69, $86, $E0, $11,
    $06, $08, $19, $06, $F1, $E9, $82, $EA, $04, $E9, $82, $08, $E2, $E0, $92, $16,
    $18, $19, $16, $F2, $16, $17, $EA, $04, $E9, $82, $18, $69, $6A, $E0, $11, $86,
    $6B, $26, $28, $19, $26, $F1, $E9, $82, $EA, $04, $E9, $82, $28, $E2, $86, $E0,
    $91, $19, $E8, $10, $69, $86, $E0, $93, $06, $08, $19, $06, $F1, $E9, $82, $EA,
    $04, $E9, $82, $08, $E0, $82, $E0, $12, $16, $18, $19, $16, $F2, $16, $17, $EA,
    $04, $E9, $82, $18, $E0, $83, $86, $E0, $0E, $6A, $6B, $26, $28, $19, $26, $F1,
    $E9, $82, $EA, $04, $E9, $82, $28, $E0, $93, $E1, $19, $E8, $10, $E0, $13, $86,
    $6B, $06, $08, $19, $06, $F1, $E9, $82, $EA, $04, $E9, $82, $08, $E0, $95, $16,
    $18, $19, $16, $F2, $16, $17, $EA, $04, $E9, $82, $18, $69, $86, $E0, $09, $5A,
    $E8, $09, $5E, $C4, $36, $E1, $35, $EC, $85, $5E, $5A, $E8, $0A, $E0, $86, $C1,
    $59, $F1, $E9, $84, $6B, $5E, $5E, $69, $EE, $08, $E8, $12, $69, $F1, $E9, $84,
    $6B, $89, $89, $E1, $EE, $07, $E0, $12, $79, $F1, $E9, $84, $6B, $C9, $E1, $EE,
    $07, $E8, $1A, $E4, $E8, $22, $E0, $27, $E8, $7F, $E0, $5E
  ]
}

dataStruct RoomMapPiece092: RoomMapPieceStorage, {
  width_and_flags = $4E,
  height_and_flags = $4E,
  tile_commands = [
    $71, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $36, $88, $E8, $26, $E0, $A7, $E0, $4F,
    $AD, $AB, $F1, $E9, $23, $BD, $BB, $F1, $E9, $23, $E0, $FF, $E0, $FF, $E0, $FF,
    $E0, $DF, $71, $E8, $7F, $E0, $7F, $E0, $7F, $E0, $36
  ]
}

dataStruct RoomMapPiece093: RoomMapPieceStorage, {
  width_and_flags = $16,
  height_and_flags = $06,
  tile_commands = [
    $91, $93, $60, $C6, $90, $91, $99, $96, $11, $12, $12, $13, $E9, $83, $99, $96,
    $A9, $A6, $21, $22, $22, $23, $E9, $83, $A9, $A6, $7D, $7D, $31, $32, $32, $33,
    $E9, $83, $7D, $7D
  ]
}

dataStruct RoomMapPiece094: RoomMapPieceStorage, {
  width_and_flags = $16,
  height_and_flags = $06,
  tile_commands = [
    $91, $60, $C2, $04, $04, $D3, $91, $99, $11, $12, $12, $13, $43, $04, $EA, $83,
    $96, $A9, $21, $22, $22, $23, $E1, $EA, $83, $A6, $7D, $31, $32, $32, $33, $7D,
    $EA, $85
  ]
}

dataStruct RoomMapPiece095: RoomMapPieceStorage, {
  width_and_flags = $16,
  height_and_flags = $06,
  tile_commands = [
    $60, $C2, $43, $04, $C1, $EB, $83, $11, $12, $12, $13, $E3, $EB, $83, $21, $22,
    $22, $23, $E3, $EB, $83, $31, $32, $32, $33, $7D, $C2, $EB, $83
  ]
}

dataStruct RoomMapPiece096: RoomMapPieceStorage, {
  width_and_flags = $1A,
  height_and_flags = $14,
  tile_commands = [
    $43, $04, $E8, $0B, $E0, $37, $4A, $C1, $2A, $E5, $29, $ED, $02, $95, $96, $92,
    $2B, $E5, $2B, $9B, $F1, $A5, $F1, $E7, $AB, $F1, $97, $98, $E0, $8B, $95, $96,
    $E0, $08, $E0, $82, $A5, $F1, $E0, $8A
  ]
}

dataStruct RoomMapPiece097: RoomMapPieceStorage, {
  width_and_flags = $06,
  height_and_flags = $04,
  tile_commands = [$36, $04, $04, $35, $6C, $5E, $5E, $6D, $6A, $89, $89, $6A]
}

; Layout 0098, 32x54; CDF217..CDF47E.
dataStruct MapPiece0098WoodsCDF217, {
  width_and_flags = $3E,
  height_and_flags = $6A,
  compressed_tiles = [$BB, $C6, $BA, $C2, $ED, $87, $E8, $12, $00, $22, $23, $22, $23, $00, $E0,
    $18, $00, $24, $12, $13, $12, $13, $21, $00, $E0, $16, $00, $24, $14, $E0, $83, $11, $21, $00,
    $E0, $14, $00, $24, $14, $E0, $85, $11, $21, $00, $E0, $14, $14, $E0, $87, $11, $E0, $15, $E0,
    $82, $32, $33, $32, $33, $E0, $9A, $34, $94, $BA, $BA, $94, $31, $E0, $98, $34, $BA, $BA, $94,
    $94, $D1, $31, $E0, $96, $34, $94, $C6, $31, $E0, $15, $BA, $BA, $E5, $BA, $BA, $E0, $14, $BB,
    $94, $C1, $BB, $AB, $AB, $EB, $04, $E8, $15, $E1, $AB, $B3, $B3, $AB, $BB, $94, $CF, $E0, $0F,
    $08, $E0, $81, $B9, $B9, $E0, $81, $05, $E0, $17, $BB, $E0, $81, $A0, $A0, $E0, $81, $E8, $19,
    $BA, $01, $BC, $BC, $01, $BA, $E0, $1A, $94, $C2, $E0, $1B, $AC, $A0, $A0, $AC, $E0, $19, $BA,
    $24, $BC, $C2, $E0, $1A, $14, $94, $E0, $81, $94, $E0, $19, $08, $24, $AB, $94, $94, $AB, $E0,
    $1A, $14, $1F, $BC, $C1, $21, $BA, $E0, $17, $C1, $1D, $1F, $1E, $1D, $11, $E0, $1A, $BA, $1D,
    $C1, $21, $21, $BA, $E0, $1A, $94, $2E, $11, $11, $E0, $1C, $94, $E0, $81, $21, $BA, $C1, $E0,
    $14, $BA, $24, $E2, $31, $11, $11, $21, $F1, $BA, $E0, $0B, $EE, $07, $BA, $14, $1D, $1F, $94,
    $94, $E0, $81, $11, $F1, $21, $BA, $C1, $E5, $EC, $02, $22, $E0, $89, $1D, $E1, $31, $E0, $83,
    $E9, $83, $BA, $C4, $22, $23, $24, $12, $E0, $89, $2F, $E1, $94, $E0, $84, $E9, $83, $F1, $22,
    $23, $24, $12, $13, $14, $E0, $86, $BA, $24, $24, $2F, $90, $90, $E1, $31, $E0, $86, $11, $F1,
    $12, $13, $14, $E0, $86, $BA, $C1, $24, $14, $34, $94, $94, $90, $90, $D1, $31, $F1, $E0, $8D,
    $BA, $C1, $EC, $82, $14, $24, $1F, $00, $E0, $81, $C2, $00, $1D, $1D, $31, $E0, $8B, $32, $E9,
    $82, $EC, $82, $E0, $81, $1D, $1F, $00, $E1, $1D, $C4, $31, $F1, $E0, $85, $32, $0E, $C1, $12,
    $F1, $E0, $84, $1D, $C4, $90, $C1, $DA, $0E, $0E, $31, $F1, $32, $33, $34, $0E, $0E, $C1, $E0,
    $86, $34, $1D, $6C, $6D, $D1, $90, $90, $D3, $AE, $3B, $3C, $0E, $E8, $08, $E0, $85, $34, $6D,
    $1D, $0E, $0E, $D3, $E0, $81, $94, $2E, $1D, $01, $0F, $3B, $E5, $3C, $3B, $0E, $E0, $82, $32,
    $F1, $0E, $0E, $1D, $3B, $3C, $6C, $6D, $1D, $1F, $94, $C2, $2E, $BA, $BA, $0F, $E0, $88, $32,
    $F1, $DC, $6D, $0F, $0F, $D9, $E0, $81, $E3, $94, $01, $AE, $BA, $3B, $3C, $E8, $83, $E1, $3B,
    $CF, $0E, $1D, $1D, $3B, $3C, $1D, $AE, $E3, $B1, $01, $00, $2E, $0F, $C1, $2F, $B2, $B9, $C2,
    $E0, $08, $6D, $AE, $0F, $0F, $E0, $81, $1F, $E1, $B0, $B0, $01, $DD, $B2, $CB, $E0, $08, $0E,
    $1D, $C3, $90, $E0, $82, $C7, $E4, $3B, $3C, $3B, $E6, $6D, $1D, $6C, $6D, $1D, $90, $C1, $E4,
    $BA, $C1, $6C, $6D, $E8, $83, $BA, $E0, $88, $0E, $1D, $E9, $02, $1D, $E1, $90, $E2, $BA, $1E,
    $1D, $1D, $0E, $0E, $C3, $BB, $BB, $0E, $3B, $CD, $3C, $6C, $3B, $3C, $E1, $94, $C2, $6C, $6D,
    $BA, $6C, $6D, $6C, $E7, $BA, $DF, $C2, $BA, $2F, $E2, $BA, $EB, $82, $CF, $E2, $BB, $0E, $3B,
    $3C, $E8, $83, $EB, $02, $BA, $00, $94, $C1, $BA, $BA, $ED, $84, $3B, $BA, $BA, $C3, $E2, $C1,
    $E0, $87, $BA, $94, $E3, $EC, $02, $0F, $0F, $BA, $BB, $E8, $0B, $1D, $3B, $3C, $1D, $BA, $0F,
    $BA, $2F, $E5, $1D, $BA, $BA, $BB, $E8, $0E, $BA, $BA, $D2, $0E, $B2, $C3, $0E, $ED, $03, $E8,
    $14, $BA, $94, $E0, $84, $EF, $88, $E0, $63]
}

; Layout 0099, 32x54; CDF47E..CDF681.
dataStruct MapPiece0099WoodsCDF47E, {
  width_and_flags = $3E,
  height_and_flags = $6A,
  compressed_tiles = [$00, $C6, $18, $19, $18, $19, $ED, $87, $E8, $12, $1A, $CB, $17, $E0, $18,
    $1A, $CD, $17, $E0, $16, $1A, $CF, $17, $E0, $14, $26, $ED, $09, $23, $E0, $18, $0E, $0F, $E0,
    $1B, $0E, $0F, $1E, $1F, $0E, $0F, $E0, $19, $1E, $1F, $2E, $2F, $1E, $1F, $E0, $17, $0E, $0F,
    $2E, $2F, $00, $00, $2E, $2F, $0E, $0F, $E0, $15, $1E, $1F, $DD, $1E, $1F, $E0, $15, $2E, $2F,
    $D9, $20, $20, $D1, $2E, $2F, $E0, $14, $00, $16, $C9, $20, $E9, $04, $13, $CF, $E8, $0E, $16,
    $CD, $13, $CF, $E0, $0F, $26, $E0, $85, $23, $E0, $17, $00, $16, $CB, $13, $EF, $89, $E0, $0F,
    $26, $CB, $23, $E0, $1A, $20, $D1, $20, $E0, $1A, $1A, $E0, $9D, $26, $CC, $E0, $1B, $20, $C9,
    $20, $E0, $9F, $17, $E0, $1E, $00, $23, $E0, $17, $00, $15, $16, $D3, $17, $E0, $18, $00, $26,
    $CC, $23, $E0, $1E, $17, $E0, $18, $1A, $CD, $17, $F1, $E0, $14, $26, $ED, $09, $17, $E0, $0B,
    $18, $E0, $11, $00, $17, $F1, $DD, $18, $19, $1A, $E0, $92, $C3, $17, $F1, $18, $19, $1A, $EF,
    $89, $00, $ED, $8B, $E8, $12, $1A, $EF, $8E, $E0, $0C, $18, $F1, $EF, $8C, $E0, $09, $59, $5A,
    $59, $18, $F1, $ED, $85, $64, $EA, $89, $59, $5A, $D6, $69, $6A, $69, $DF, $C1, $65, $E0, $88,
    $69, $6A, $59, $5A, $E8, $84, $5C, $5B, $5C, $E0, $08, $59, $5A, $E0, $08, $67, $F2, $E8, $84,
    $6C, $6B, $6C, $E5, $59, $5A, $00, $69, $6A, $E0, $08, $C1, $67, $5B, $5C, $E8, $83, $68, $67,
    $5B, $E5, $69, $6A, $00, $67, $68, $59, $5A, $E0, $08, $00, $6B, $6C, $E8, $83, $EB, $82, $5A,
    $59, $E8, $83, $5C, $5B, $5A, $00, $00, $69, $6A, $D6, $08, $08, $00, $67, $68, $E8, $83, $E1,
    $67, $6A, $69, $E8, $83, $6C, $6B, $6A, $ED, $82, $EF, $82, $C3, $5D, $5E, $00, $07, $CF, $00,
    $5B, $5C, $E8, $86, $5A, $EF, $85, $C2, $6D, $6E, $65, $ED, $88, $00, $6B, $6C, $E8, $86, $6A,
    $E0, $08, $E8, $0C, $67, $68, $67, $5B, $5C, $E8, $84, $5A, $00, $59, $5A, $00, $E0, $0A, $59,
    $5A, $E8, $83, $EC, $02, $6B, $6C, $E8, $84, $6A, $00, $69, $6A, $00, $C7, $07, $08, $08, $69,
    $6A, $E8, $83, $15, $16, $00, $67, $5B, $5C, $E8, $83, $68, $59, $5C, $68, $E5, $59, $5A, $08,
    $59, $5A, $59, $5C, $5B, $E8, $83, $E0, $81, $16, $00, $6B, $6C, $E8, $83, $00, $69, $6A, $D6,
    $69, $6A, $07, $69, $6A, $69, $6C, $6B, $E8, $83, $E1, $26, $00, $67, $68, $67, $5B, $5C, $68,
    $EB, $02, $00, $08, $CB, $08, $67, $68, $E9, $02, $67, $5B, $5C, $E8, $83, $EF, $82, $16, $CA,
    $69, $6A, $D3, $07, $65, $EA, $03, $07, $D4, $13, $14, $14, $15, $E8, $82, $ED, $03, $15, $16,
    $00, $67, $68, $D3, $08, $EA, $08, $13, $14, $D7, $C4, $16, $C9, $13, $15, $16, $07, $ED, $84,
    $07, $00, $13, $F1, $DF, $C7, $15, $15, $D2, $16, $CC, $13, $14, $D7, $E8, $0F, $26, $CC, $23,
    $EF, $88, $E0, $63]
}

; Layout 009A, 5x8; CDF681..CDF6A5.
dataStruct MapPiece009AWoodsCDF681, {
  width_and_flags = $08,
  height_and_flags = $0E,
  compressed_tiles = [$03, $BA, $BA, $01, $02, $13, $D9, $11, $F1, $E3, $23, $D9, $21, $22, $33,
    $02, $02, $31, $32, $06, $70, $12, $04, $05, $16, $12, $70, $14, $15, $26, $E0, $81, $24, $25]
}

; Layout 009B, 5x8; CDF6A5..CDF6CB.
dataStruct MapPiece009BWoodsCDF6A5, {
  width_and_flags = $08,
  height_and_flags = $0E,
  compressed_tiles = [$03, $BA, $01, $02, $02, $13, $BA, $11, $12, $12, $E4, $23, $BA, $21, $22,
    $22, $33, $02, $31, $32, $32, $06, $70, $04, $05, $05, $16, $12, $14, $15, $15, $26, $70, $24,
    $25, $25]
}

; Layout 009C, 5x8; CDF6CB..CDF6E8.
dataStruct MapPiece009CWoodsCDF6CB, {
  width_and_flags = $08,
  height_and_flags = $0E,
  compressed_tiles = [$03, $01, $02, $C1, $12, $E8, $08, $23, $21, $22, $C1, $33, $31, $32, $C1,
    $06, $04, $05, $C1, $16, $14, $15, $C1, $26, $24, $25, $C1]
}

dataStruct RoomMapPiece09D: RoomMapPieceStorage, {
  width_and_flags = $3E,
  height_and_flags = $3E,
  tile_commands = [
    $1C, $E8, $7F, $E0, $65, $47, $E8, $10, $E0, $0C, $48, $BA, $E8, $10, $46, $E0,
    $0A, $45, $BA, $BA, $01, $02, $E8, $0C, $03, $BA, $BA, $43, $E0, $0B, $01, $77,
    $74, $C4, $85, $E9, $86, $78, $03, $E0, $0D, $11, $76, $12, $E8, $0C, $73, $13,
    $E0, $0E, $73, $E0, $4D, $76, $E0, $BE, $E0, $10, $76, $E0, $AD, $76, $E0, $1E,
    $E0, $9F, $E0, $10, $83, $84, $C1, $75, $78, $E3, $77, $75, $ED, $02, $86, $E0,
    $0E, $21, $22, $22, $E0, $82, $76, $CB, $EA, $03, $22, $22, $23, $E0, $0C, $98,
    $31, $32, $32, $21, $22, $22, $83, $84, $C2, $86, $22, $22, $23, $32, $32, $33,
    $9A, $E0, $0B, $A8, $04, $05, $05, $31, $32, $32, $21, $22, $C2, $23, $32, $32,
    $33, $05, $05, $06, $AA, $E0, $0C, $14, $15, $15, $04, $05, $05, $31, $32, $C2,
    $33, $05, $05, $06, $15, $15, $16, $E0, $0C, $9B, $24, $25, $25, $14, $15, $15,
    $04, $05, $C2, $06, $15, $15, $16, $25, $25, $26, $9D, $E0, $0A, $1C, $42, $9B,
    $9C, $9C, $24, $25, $25, $14, $15, $C2, $16, $25, $25, $26, $9C, $9C, $9D, $40,
    $1C, $E8, $0B, $41, $41, $42, $9B, $9C, $9C, $24, $25, $C2, $26, $9C, $9C, $9D,
    $40, $41, $41, $1C, $E8, $0F, $41, $41, $42, $9B, $9C, $C2, $9D, $40, $41, $41,
    $EF, $83, $E8, $12, $41, $C4, $EF, $89, $E8, $22
  ]
}

dataStruct RoomMapPiece09E: RoomMapPieceStorage, {
  width_and_flags = $3E,
  height_and_flags = $3E,
  tile_commands = [
    $00, $E8, $21, $02, $F2, $EB, $03, $16, $1B, $E0, $12, $02, $17, $18, $12, $F6,
    $13, $1A, $1B, $E0, $0A, $02, $F2, $E2, $19, $13, $C1, $0E, $0F, $E9, $02, $30,
    $F2, $14, $F2, $03, $04, $E4, $11, $F6, $31, $32, $13, $1D, $1E, $00, $35, $51,
    $2F, $50, $F1, $13, $C4, $F1, $18, $2C, $E1, $21, $F2, $13, $0E, $0F, $30, $51,
    $52, $3B, $3C, $00, $00, $45, $46, $0F, $13, $C1, $EF, $02, $F2, $EC, $02, $14,
    $1B, $00, $C2, $34, $35, $51, $2F, $50, $49, $F1, $ED, $83, $00, $21, $24, $0F,
    $1D, $F1, $40, $F2, $E2, $13, $1A, $1B, $E2, $00, $45, $F2, $EB, $83, $C6, $24,
    $2E, $2F, $50, $F1, $13, $0E, $0F, $30, $F1, $2B, $2C, $E2, $E8, $0E, $34, $35,
    $13, $C1, $0E, $0F, $51, $2F, $50, $F1, $3B, $3C, $E0, $0B, $02, $F2, $EB, $03,
    $12, $13, $1D, $1E, $21, $46, $F5, $E0, $0A, $11, $F7, $E0, $82, $51, $1B, $00,
    $00, $E8, $0F, $21, $F2, $13, $0E, $0F, $30, $F2, $13, $13, $1A, $17, $03, $04,
    $E3, $02, $1B, $E0, $08, $C2, $34, $35, $51, $2F, $50, $F1, $E0, $81, $C3, $F7,
    $E0, $0A, $C1, $46, $F3, $E9, $02, $4B, $22, $F1, $13, $0E, $0F, $30, $F1, $2B,
    $2C, $E0, $0B, $E8, $0A, $34, $35, $51, $2F, $50, $F1, $3B, $3C, $E0, $16, $00,
    $45, $F5, $EF, $88, $E8, $2D, $02, $F2, $EB, $03, $16, $1B, $E0, $0B, $02, $F2,
    $EB, $03, $17, $18, $12, $F6, $13, $1A, $1B, $E1, $17, $03, $04, $DC, $11, $F7,
    $13, $C1, $0E, $0F, $E9, $02, $30, $F2, $14, $F1, $13, $13, $F1, $18, $2C, $E1,
    $21, $F2, $13, $0E, $0F, $30, $F1, $13, $1D, $F1, $35, $51, $2F, $50, $F1, $13,
    $C2, $32, $33, $D2, $14, $1B, $00, $C2, $34, $35, $51, $2F, $50, $F1, $3B, $3C,
    $00, $00, $45, $46, $0F, $13, $C1, $0E, $0F, $30, $31, $42, $43, $E2, $13, $1A,
    $1B, $E2, $00, $45, $F5, $ED, $03, $00, $21, $24, $0F, $1D, $F1, $40, $41, $52,
    $13, $0E, $0F, $30, $F1, $2B, $2C, $E2, $E8, $0D, $1F, $24, $2E, $2F, $50, $51,
    $0E, $0F, $51, $EA, $82, $52, $3B, $3C, $E0, $10, $00, $34, $35, $13, $C1, $1E,
    $21, $46, $F5, $E0, $0B, $02, $F2, $EB, $03, $12, $13, $1D, $51, $1B, $EC, $02,
    $E8, $0E, $11, $F7, $E0, $82, $13, $1A, $17, $03, $04, $E3, $02, $1B, $E0, $08,
    $21, $F2, $13, $0E, $0F, $30, $F2, $E1, $C2, $F7, $E7, $C2, $34, $35, $51, $2F,
    $50, $F1, $E0, $81, $4A, $4B, $22, $F1, $13, $0E, $0F, $30, $F1, $2B, $2C, $E0,
    $09, $C1, $46, $F3, $48, $49, $ED, $03, $34, $35, $51, $2F, $50, $F1, $3B, $3C,
    $E0, $0B, $E8, $0B, $45, $F5, $EF, $88, $E0, $0A
  ]
}

; Layout 009F, 2x2; CDF9A0..CDF9A6.
dataStruct MapPiece009FWoodsCDF9A0, {
  width_and_flags = $02,
  height_and_flags = $02,
  compressed_tiles = [$12, $12, $8C, $8C]
}

; Layout 00A0, 48x48; CDF9A6..CDFC6F.
dataStruct MapPiece00A0WoodsCDF9A6, {
  width_and_flags = $5F,
  height_and_flags = $5E,
  compressed_tiles = [$22, $95, $F1, $A5, $F1, $B5, $F1, $FF, $1C, $E8, $7F, $E0, $7F, $E0, $0D,
    $47, $C6, $E0, $26, $48, $BA, $C6, $46, $E0, $1F, $47, $C3, $48, $BA, $BA, $01, $02, $C2, $03,
    $BA, $BA, $46, $47, $E0, $1C, $48, $BA, $C5, $01, $7B, $12, $C3, $03, $ED, $02, $43, $E0, $1A,
    $45, $BA, $01, $02, $C2, $03, $01, $12, $12, $7B, $CC, $02, $03, $E0, $1E, $11, $F8, $C9, $12,
    $89, $8B, $D1, $79, $CD, $13, $E0, $1C, $48, $E1, $C2, $12, $12, $89, $8B, $D1, $79, $7B, $E8,
    $82, $E0, $14, $47, $C7, $48, $BA, $E5, $23, $32, $21, $22, $C2, $E0, $81, $7B, $22, $23, $E0,
    $11, $48, $BA, $E8, $0A, $21, $22, $C1, $23, $33, $05, $31, $32, $C2, $4C, $4C, $D1, $33, $E0,
    $0F, $47, $48, $BA, $01, $02, $C7, $03, $BA, $31, $32, $C1, $33, $06, $15, $04, $05, $C2, $E1,
    $D1, $06, $E0, $0E, $48, $BA, $BA, $01, $12, $C3, $7B, $79, $7B, $89, $12, $12, $03, $F1, $C1,
    $06, $16, $25, $14, $15, $C2, $E1, $D1, $16, $E0, $0D, $48, $BA, $01, $02, $12, $C4, $79, $CA,
    $89, $C9, $14, $15, $C1, $16, $26, $12, $24, $25, $C2, $E1, $D1, $33, $9A, $E0, $0B, $45, $BA,
    $01, $12, $C6, $7B, $CA, $8B, $C9, $24, $25, $C1, $26, $EF, $83, $C2, $3C, $3C, $12, $13, $06,
    $AA, $E0, $0D, $11, $E1, $77, $85, $84, $C1, $78, $79, $7B, $89, $8B, $E0, $81, $77, $74, $89,
    $8B, $12, $E8, $09, $22, $23, $16, $E0, $11, $73, $CB, $EA, $04, $EB, $04, $89, $CA, $7B, $79,
    $8B, $89, $77, $85, $74, $78, $32, $33, $26, $9D, $E0, $0D, $21, $E1, $83, $84, $78, $EA, $02,
    $75, $EA, $02, $12, $77, $86, $EC, $82, $EC, $02, $79, $C9, $8B, $73, $D1, $73, $05, $06, $AA,
    $40, $1C, $E0, $0B, $98, $31, $21, $12, $C1, $76, $CB, $89, $CA, $73, $CB, $73, $7B, $79, $7B,
    $EF, $02, $76, $E2, $15, $16, $AA, $43, $E0, $0C, $A8, $04, $31, $21, $E1, $83, $84, $78, $D9,
    $8B, $E7, $76, $79, $D2, $89, $E0, $84, $25, $26, $E0, $0F, $14, $04, $31, $4C, $4C, $32, $21,
    $83, $84, $84, $86, $E2, $83, $78, $D1, $77, $86, $E0, $82, $79, $77, $EF, $83, $73, $BB, $BB,
    $9D, $E0, $0D, $9B, $24, $14, $04, $E1, $05, $31, $32, $32, $21, $22, $22, $E1, $12, $73, $E9,
    $04, $EC, $05, $12, $77, $86, $BB, $AA, $40, $1C, $E8, $0C, $42, $9B, $24, $14, $E1, $15, $04,
    $05, $05, $31, $32, $32, $21, $E1, $83, $F2, $E4, $83, $79, $8B, $84, $86, $23, $E1, $43, $E0,
    $0D, $45, $BA, $A8, $24, $E1, $25, $14, $15, $15, $04, $05, $05, $31, $21, $12, $E8, $0A, $22,
    $23, $32, $33, $BB, $9D, $E0, $11, $12, $3C, $3C, $12, $24, $25, $25, $14, $15, $15, $04, $31,
    $21, $E5, $22, $C2, $23, $32, $33, $05, $06, $AA, $40, $1C, $E0, $11, $C5, $24, $25, $25, $14,
    $04, $31, $21, $22, $C2, $23, $32, $C2, $33, $05, $06, $15, $16, $AA, $43, $E0, $10, $9B, $9C,
    $E5, $12, $79, $7B, $24, $14, $04, $31, $32, $C2, $33, $05, $C2, $06, $15, $16, $25, $26, $9D,
    $E0, $0F, $1C, $41, $41, $42, $9B, $E5, $12, $79, $7B, $24, $14, $04, $05, $C2, $06, $15, $C2,
    $16, $25, $26, $12, $9D, $40, $1C, $E8, $12, $42, $A8, $77, $79, $8B, $74, $78, $12, $12, $79,
    $12, $24, $14, $15, $C2, $16, $25, $C2, $26, $9C, $9C, $9D, $40, $1C, $E0, $13, $45, $A8, $73,
    $E0, $82, $E9, $82, $7B, $C9, $24, $25, $C2, $26, $9C, $C2, $9D, $40, $41, $41, $1C, $E0, $14,
    $48, $E7, $E0, $81, $9D, $9B, $9C, $C2, $9D, $40, $41, $C2, $1C, $E8, $14, $47, $47, $48, $98,
    $12, $E3, $76, $E0, $82, $9D, $40, $41, $C4, $1C, $E8, $18, $48, $98, $99, $99, $12, $E3, $77,
    $86, $D1, $9D, $40, $1C, $E8, $1E, $45, $98, $12, $C3, $83, $F2, $12, $12, $9D, $40, $1C, $E0,
    $20, $A8, $F8, $C9, $E1, $C4, $9D, $40, $1C, $1C, $E0, $21, $C2, $12, $9C, $C3, $9D, $40, $EF,
    $82, $E0, $20, $9B, $C2, $9D, $40, $41, $C3, $EF, $83, $E8, $20, $42, $9B, $F1, $40, $EF, $8A,
    $E8, $20, $41, $C1, $EF, $8C, $E8, $7F, $E0, $7F, $E0, $37]
}

; Layout 00A1, 48x48; CDFC6F..CDFF1A.
dataStruct MapPiece00A1WoodsCDFC6F, {
  width_and_flags = $5F,
  height_and_flags = $5E,
  compressed_tiles = [$22, $95, $F1, $A5, $F1, $B5, $F1, $FF, $1C, $E8, $7F, $E0, $7F, $C5, $47,
    $C1, $E0, $2B, $48, $BA, $C1, $46, $E0, $29, $48, $BA, $01, $F1, $BA, $46, $E0, $27, $45, $BA,
    $01, $F8, $C9, $03, $BA, $43, $E0, $26, $48, $BA, $11, $C2, $13, $BA, $46, $E0, $23, $47, $47,
    $48, $BA, $E6, $BA, $46, $47, $E0, $20, $48, $BA, $C2, $01, $12, $70, $E8, $82, $03, $EC, $82,
    $46, $47, $C7, $E0, $12, $47, $C1, $48, $BA, $01, $02, $C1, $12, $C5, $02, $03, $BA, $E8, $09,
    $46, $E0, $10, $48, $BA, $C2, $01, $12, $C3, $70, $E9, $85, $70, $02, $E8, $08, $03, $BA, $43,
    $E0, $0E, $48, $BA, $01, $02, $C1, $12, $C2, $70, $CF, $E8, $0A, $13, $E0, $0F, $45, $BA, $01,
    $12, $12, $70, $CF, $70, $12, $ED, $03, $70, $22, $E8, $08, $23, $E0, $11, $70, $E1, $C5, $E0,
    $82, $22, $C4, $23, $32, $C5, $4C, $4C, $32, $33, $E0, $11, $11, $70, $70, $E1, $D2, $22, $C1,
    $23, $32, $C4, $33, $05, $C5, $E1, $05, $06, $E0, $11, $21, $E1, $7D, $7D, $D1, $23, $32, $C1,
    $33, $05, $C4, $06, $15, $C5, $E1, $15, $16, $9A, $E0, $10, $31, $21, $70, $8D, $8D, $70, $23,
    $33, $05, $C1, $06, $15, $C4, $16, $E0, $82, $11, $F1, $E0, $84, $AA, $E0, $10, $04, $31, $32,
    $4C, $4C, $32, $33, $06, $15, $C1, $16, $25, $C2, $E0, $85, $E2, $E0, $84, $E0, $0F, $48, $BA,
    $14, $04, $05, $E1, $05, $06, $16, $25, $C1, $26, $F8, $C9, $13, $E0, $82, $ED, $02, $21, $F1,
    $25, $E1, $25, $26, $E0, $0E, $48, $BA, $01, $24, $14, $15, $E1, $15, $16, $26, $79, $7B, $12,
    $C3, $23, $25, $25, $26, $EB, $02, $31, $F1, $12, $3C, $3C, $D1, $E0, $0D, $45, $BA, $01, $89,
    $8B, $24, $25, $E1, $25, $26, $79, $7B, $79, $7B, $E3, $33, $CD, $04, $F1, $DC, $E0, $0F, $11,
    $12, $12, $8B, $89, $3C, $3C, $12, $12, $C1, $7B, $79, $22, $C1, $23, $06, $E5, $14, $F1, $DC,
    $9D, $E0, $11, $E8, $08, $23, $32, $C1, $33, $16, $E5, $24, $F1, $DB, $AA, $40, $1C, $E0, $0D,
    $21, $E0, $09, $23, $33, $05, $C1, $06, $26, $E5, $8B, $CD, $AA, $43, $E0, $0D, $98, $31, $21,
    $E4, $22, $C1, $23, $33, $06, $15, $C1, $16, $EF, $04, $89, $8B, $89, $E0, $15, $A8, $04, $31,
    $21, $22, $C1, $23, $32, $C1, $33, $06, $16, $25, $C1, $26, $E1, $9C, $C1, $8B, $89, $12, $12,
    $C4, $9D, $E0, $0F, $14, $04, $31, $32, $C1, $33, $05, $C1, $06, $16, $26, $12, $C3, $9D, $40,
    $F1, $9B, $8B, $E4, $9C, $9D, $40, $1C, $E0, $0D, $9B, $24, $14, $04, $05, $C1, $06, $15, $C1,
    $16, $26, $12, $C3, $9D, $40, $1C, $C1, $42, $A8, $ED, $05, $41, $ED, $82, $E8, $0C, $42, $9B,
    $24, $14, $15, $C1, $16, $25, $C1, $26, $12, $C3, $AA, $BA, $46, $47, $E1, $45, $9B, $9C, $ED,
    $03, $43, $1C, $1C, $E8, $0F, $42, $9B, $24, $25, $C1, $26, $9D, $9B, $9C, $12, $C5, $9A, $BA,
    $BA, $46, $1C, $1C, $41, $42, $9B, $E2, $46, $47, $E0, $10, $1C, $42, $9B, $9C, $C1, $9D, $40,
    $F1, $9B, $E2, $9C, $CA, $99, $9A, $BA, $46, $47, $47, $48, $BA, $A8, $12, $9A, $BA, $BA, $46,
    $E0, $10, $1C, $41, $C3, $EB, $82, $42, $A8, $12, $9D, $BA, $9B, $DB, $9A, $BA, $C2, $98, $12,
    $12, $7B, $99, $99, $9A, $43, $E0, $10, $47, $C3, $E2, $48, $A8, $AA, $40, $F1, $A8, $E2, $12,
    $99, $C2, $EB, $02, $79, $C9, $AA, $E0, $10, $48, $98, $F1, $BA, $BA, $46, $F1, $98, $12, $AA,
    $43, $1C, $45, $9B, $E3, $C5, $79, $7B, $D1, $9D, $E0, $0F, $45, $98, $F8, $C9, $99, $C3, $12,
    $E3, $1C, $42, $9B, $9C, $C7, $9D, $9B, $9C, $9D, $40, $1C, $E0, $0F, $A8, $C2, $12, $C5, $9D,
    $E2, $1C, $41, $E8, $0C, $1C, $1C, $E0, $0F, $9B, $C2, $9C, $C4, $9D, $40, $EF, $82, $E8, $20,
    $42, $9B, $F1, $40, $41, $C4, $EF, $84, $E8, $20, $41, $C1, $EF, $8C, $E8, $7F, $E0, $7F, $E0,
    $34]
}

; Layout 00A2, 48x48; CDFF1A..CE0249.
dataStruct MapPiece00A2WoodsCDFF1A, {
  width_and_flags = $5F,
  height_and_flags = $5E,
  compressed_tiles = [$22, $95, $F1, $A5, $F1, $B5, $F1, $FF, $1C, $E8, $7F, $E0, $7F, $C5, $47,
    $E8, $0D, $E0, $1F, $48, $BA, $E8, $0D, $46, $E0, $11, $47, $C1, $E0, $08, $45, $BA, $01, $02,
    $C2, $03, $E2, $EC, $06, $43, $E0, $0F, $48, $BA, $C1, $46, $E0, $09, $11, $12, $C2, $BC, $E2,
    $A1, $EC, $03, $13, $E0, $10, $48, $BA, $01, $F1, $BA, $46, $E0, $0D, $A1, $E2, $BC, $E0, $14,
    $45, $BA, $01, $F8, $C9, $03, $BA, $43, $E7, $21, $22, $C2, $23, $E2, $EC, $03, $E0, $13, $11,
    $C2, $13, $E6, $47, $48, $BA, $31, $32, $4C, $4C, $32, $33, $E2, $31, $32, $C1, $11, $12, $E0,
    $11, $21, $C2, $23, $E5, $48, $BA, $C1, $04, $05, $E1, $05, $06, $EC, $04, $C1, $11, $E0, $92,
    $31, $4C, $C1, $33, $E4, $48, $BA, $98, $99, $99, $14, $15, $E1, $15, $16, $99, $99, $EC, $02,
    $C1, $E0, $13, $04, $E2, $06, $E3, $45, $BA, $98, $12, $C1, $24, $25, $E1, $25, $26, $EC, $04,
    $C1, $E0, $13, $14, $E2, $16, $BA, $46, $E3, $A8, $E2, $C1, $3C, $3C, $D2, $9C, $9C, $9D, $40,
    $F1, $E0, $12, $98, $24, $E2, $26, $9A, $BA, $46, $F1, $E3, $9C, $CD, $9D, $40, $41, $41, $1C,
    $1C, $45, $E2, $46, $47, $E0, $0D, $9B, $12, $3C, $C1, $12, $AA, $BA, $C2, $98, $12, $12, $9D,
    $BA, $9B, $12, $C2]
}
