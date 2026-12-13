; Generated bank 014.

org $D40000

  includeAsset("../assets/images/packed-d4/weapon-d40000.png", "som.tile.packed3bpp", tiles: 112, symbols: {
    WeaponTilesGlove: { region: "WeaponTilesGlove", offset: 0, size: 0 },
    WeaponTilesSword: { region: "WeaponTilesSword", offset: 1152, size: 0 },
    WeaponTilesAxe: { region: "WeaponTilesAxe", offset: 1872, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/weapon-d40a80.png", "som.tile.packed3bpp", tiles: 84, symbols: {
    WeaponTilesSpear: { region: "WeaponTilesSpear", offset: 672, size: 0 }
  })

; The actor converter uses this 64-tile block in either slot's first half.
  includeAsset("../assets/images/packed-d4/actor-d41260.png", "som.tile.packed3bpp", tiles: 64, symbols: {
    WeaponTilesWhip: { region: "WeaponTilesWhip", offset: 0, size: 0 },
    WeaponTilesBow: { region: "WeaponTilesBow", offset: 1416, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/weapon-d41860.png", "som.tile.packed3bpp", tiles: 82, symbols: {
    WeaponTilesBoomerang: { region: "WeaponTilesBoomerang", offset: 1056, size: 0 }
  })

; The 64-tile window from D42010 shares its last six tiles with the D42580 window.
  includeAsset("../assets/images/packed-d4/actor-d42010.png", "som.tile.packed3bpp", tiles: 58, symbols: {
    WeaponTilesSet39: { region: "WeaponTilesSet39", offset: 0, size: 0 },
    WeaponTilesBoomerangAlternate: { region: "WeaponTilesBoomerangAlternate", offset: 48, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/actor-d42580.png", "som.tile.packed3bpp", tiles: 64, symbols: {
    WeaponTilesSet21: { region: "WeaponTilesSet21", offset: 0, size: 0 },
    WeaponTilesIffish: { region: "WeaponTilesIffish", offset: 240, size: 0 },
    WeaponTilesSet0B: { region: "WeaponTilesSet0B", offset: 384, size: 0 },
    WeaponTilesSet08: { region: "WeaponTilesSet08", offset: 816, size: 0 },
    WeaponTilesBasilisk: { region: "WeaponTilesBasilisk", offset: 1200, size: 0 },
    WeaponTilesJavelin: { region: "WeaponTilesJavelin", offset: 1296, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/weapon-d42b80.png", "som.tile.packed3bpp", tiles: 28)
  includeAsset("../assets/images/packed-d4/effect-d42e20.png", "som.tile.packed3bpp", tiles: 19, symbols: {
    WeaponTilesWeepyEye: { region: "WeaponTilesWeepyEye", offset: 240, size: 0 }
  })

; Several graphics selectors start at this solid tile immediately before the first frame directory.
WeaponTileAllPlanesSet:
  fillWith($FF, ACTOR_PACKED_3BPP_TILE_BYTES)

; Graphics selector $00 uses this bank-local frame directory.
dataStructs FrameDirectoryGlove: BankPointer count 241 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [24] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [25] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [26] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [35] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [36] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [41] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [42] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [43] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [44] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [46] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [47] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [48] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [49] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [50] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [71] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [72] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [73] = { offset = (FrameGlove49 & $FFFF) }
  [74] = { offset = (FrameGlove4A & $FFFF) }
  [75] = { offset = (FrameGlove4B & $FFFF) }
  [76] = { offset = (FrameGlove4C & $FFFF) }
  [77] = { offset = (FrameGlove4D & $FFFF) }
  [78] = { offset = (FrameGlove4E & $FFFF) }
  [79] = { offset = (FrameGlove4F & $FFFF) }
  [80] = { offset = (FrameGlove50 & $FFFF) }
  [81] = { offset = (FrameGlove51 & $FFFF) }
  [82] = { offset = (FrameGlove52 & $FFFF) }
  [83] = { offset = (FrameGlove53 & $FFFF) }
  [84] = { offset = (FrameGlove54 & $FFFF) }
  [85] = { offset = (FrameGlove55 & $FFFF) }
  [86] = { offset = (FrameGlove56 & $FFFF) }
  [87] = { offset = (FrameGlove57 & $FFFF) }
  [88] = { offset = (FrameGlove58 & $FFFF) }
  [89] = { offset = (FrameGlove59 & $FFFF) }
  [90] = { offset = (FrameGlove5A & $FFFF) }
  [91] = { offset = (FrameGlove5B & $FFFF) }
  [92] = { offset = (FrameGlove5C & $FFFF) }
  [93] = { offset = (FrameGlove5D & $FFFF) }
  [94] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [95] = { offset = (FrameGlove5F & $FFFF) }
  [96] = { offset = (FrameGlove60 & $FFFF) }
  [97] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [98] = { offset = (FrameGlove62 & $FFFF) }
  [99] = { offset = (FrameGlove63 & $FFFF) }
  [100] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [101] = { offset = (FrameGlove65 & $FFFF) }
  [102] = { offset = (FrameGlove66 & $FFFF) }
  [103] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [104] = { offset = (FrameGlove68 & $FFFF) }
  [105] = { offset = (FrameGlove69 & $FFFF) }
  [106] = { offset = (FrameGlove6A & $FFFF) }
  [107] = { offset = (FrameGlove6B & $FFFF) }
  [108] = { offset = (FrameGlove6C & $FFFF) }
  [109] = { offset = (FrameGlove6D & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameGlove86 & $FFFF) }
  [135] = { offset = (FrameGlove87 & $FFFF) }
  [136] = { offset = (FrameGlove88 & $FFFF) }
  [137] = { offset = (FrameGlove89 & $FFFF) }
  [138] = { offset = (FrameGlove8A & $FFFF) }
  [139] = { offset = (FrameGlove8B & $FFFF) }
  [140] = { offset = (FrameGlove8C & $FFFF) }
  [141] = { offset = (FrameGlove8D & $FFFF) }
  [142] = { offset = (FrameGlove8E & $FFFF) }
  [143] = { offset = (FrameGlove8F & $FFFF) }
  [144] = { offset = (FrameGlove90 & $FFFF) }
  [145] = { offset = (FrameGlove91 & $FFFF) }
  [146] = { offset = (FrameGlove92 & $FFFF) }
  [147] = { offset = (FrameGlove93 & $FFFF) }
  [148] = { offset = (FrameGlove94 & $FFFF) }
  [149] = { offset = (FrameGlove95 & $FFFF) }
  [150] = { offset = (FrameGlove96 & $FFFF) }
  [151] = { offset = (FrameGlove96 & $FFFF) }
  [152] = { offset = (FrameGlove96 & $FFFF) }
  [153] = { offset = (FrameGlove96 & $FFFF) }
  [154] = { offset = (FrameGlove9A & $FFFF) }
  [155] = { offset = (FrameGlove9A & $FFFF) }
  [156] = { offset = (FrameGlove9C & $FFFF) }
  [157] = { offset = (FrameGlove9D & $FFFF) }
  [158] = { offset = (FrameGlove9D & $FFFF) }
  [159] = { offset = (FrameGlove9F & $FFFF) }
  [160] = { offset = (FrameGloveA0 & $FFFF) }
  [161] = { offset = (FrameGloveA0 & $FFFF) }
  [162] = { offset = (FrameGloveA2 & $FFFF) }
  [163] = { offset = (FrameGloveA3 & $FFFF) }
  [164] = { offset = (FrameGloveA4 & $FFFF) }
  [165] = { offset = (FrameGloveA5 & $FFFF) }
  [166] = { offset = (FrameGloveA6 & $FFFF) }
  [167] = { offset = (FrameGloveA7 & $FFFF) }
  [168] = { offset = (FrameGloveA8 & $FFFF) }
  [169] = { offset = (FrameGloveA9 & $FFFF) }
  [170] = { offset = (FrameGloveAA & $FFFF) }
  [171] = { offset = (FrameGloveAB & $FFFF) }
  [172] = { offset = (FrameGloveAC & $FFFF) }
  [173] = { offset = (FrameGloveAD & $FFFF) }
  [174] = { offset = (FrameGloveAE & $FFFF) }
  [175] = { offset = (FrameGloveAF & $FFFF) }
  [176] = { offset = (FrameGloveB0 & $FFFF) }
  [177] = { offset = (FrameGloveB1 & $FFFF) }
  [178] = { offset = (FrameGloveB2 & $FFFF) }
  [179] = { offset = (FrameGloveB3 & $FFFF) }
  [180] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [181] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [182] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [183] = { offset = (FrameGloveB7 & $FFFF) }
  [184] = { offset = (FrameGloveB8 & $FFFF) }
  [185] = { offset = (FrameGloveB7 & $FFFF) }
  [186] = { offset = (FrameGloveBA & $FFFF) }
  [187] = { offset = (FrameGloveBB & $FFFF) }
  [188] = { offset = (FrameGloveBC & $FFFF) }
  [189] = { offset = (FrameGloveBD & $FFFF) }
  [190] = { offset = (FrameGloveBC & $FFFF) }
  [191] = { offset = (FrameGloveBF & $FFFF) }
  [192] = { offset = (FrameGloveC0 & $FFFF) }
  [193] = { offset = (FrameGloveC1 & $FFFF) }
  [194] = { offset = (FrameGloveC0 & $FFFF) }
  [195] = { offset = (FrameGloveC3 & $FFFF) }
  [196] = { offset = (FrameGloveC4 & $FFFF) }
  [197] = { offset = (FrameGloveC5 & $FFFF) }
  [198] = { offset = (FrameGloveC6 & $FFFF) }
  [199] = { offset = (FrameGloveC7 & $FFFF) }
  [200] = { offset = (FrameGloveC8 & $FFFF) }
  [201] = { offset = (FrameGloveC9 & $FFFF) }
  [202] = { offset = (FrameGloveCA & $FFFF) }
  [203] = { offset = (FrameGloveCB & $FFFF) }
  [204] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [205] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [206] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [207] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [208] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [209] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [210] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [211] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [212] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [213] = { offset = (FrameGloveD5 & $FFFF) }
  [214] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameGloveDD & $FFFF) }
  [222] = { offset = (FrameGloveDE & $FFFF) }
  [223] = { offset = (FrameGloveDF & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [231] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [232] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [238] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [239] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [240] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $01 uses this bank-local frame directory.
dataStructs FrameDirectorySword: BankPointer count 256 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameSword0F & $FFFF) }
  [16] = { offset = (FrameSword10 & $FFFF) }
  [17] = { offset = (FrameSword11 & $FFFF) }
  [18] = { offset = (FrameSword12 & $FFFF) }
  [19] = { offset = (FrameSword13 & $FFFF) }
  [20] = { offset = (FrameSword14 & $FFFF) }
  [21] = { offset = (FrameSword15 & $FFFF) }
  [22] = { offset = (FrameSword16 & $FFFF) }
  [23] = { offset = (FrameSword17 & $FFFF) }
  [24] = { offset = (FrameSword18 & $FFFF) }
  [25] = { offset = (FrameSword19 & $FFFF) }
  [26] = { offset = (FrameSword1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameSword22 & $FFFF) }
  [35] = { offset = (FrameSword23 & $FFFF) }
  [36] = { offset = (FrameSword24 & $FFFF) }
  [37] = { offset = (FrameSword25 & $FFFF) }
  [38] = { offset = (FrameSword26 & $FFFF) }
  [39] = { offset = (FrameSword27 & $FFFF) }
  [40] = { offset = (FrameSword28 & $FFFF) }
  [41] = { offset = (FrameSword29 & $FFFF) }
  [42] = { offset = (FrameSword2A & $FFFF) }
  [43] = { offset = (FrameSword2B & $FFFF) }
  [44] = { offset = (FrameSword2C & $FFFF) }
  [45] = { offset = (FrameSword2D & $FFFF) }
  [46] = { offset = (FrameSword2E & $FFFF) }
  [47] = { offset = (FrameSword2F & $FFFF) }
  [48] = { offset = (FrameSword30 & $FFFF) }
  [49] = { offset = (FrameSword31 & $FFFF) }
  [50] = { offset = (FrameSword32 & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameSword46 & $FFFF) }
  [71] = { offset = (FrameSword47 & $FFFF) }
  [72] = { offset = (FrameSword48 & $FFFF) }
  [73] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [74] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [75] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [76] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [77] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [78] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [79] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [80] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [81] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [82] = { offset = (FrameSword52 & $FFFF) }
  [83] = { offset = (FrameSword53 & $FFFF) }
  [84] = { offset = (FrameSword52 & $FFFF) }
  [85] = { offset = (FrameSword53 & $FFFF) }
  [86] = { offset = (FrameSword56 & $FFFF) }
  [87] = { offset = (FrameSword57 & $FFFF) }
  [88] = { offset = (FrameSword56 & $FFFF) }
  [89] = { offset = (FrameSword57 & $FFFF) }
  [90] = { offset = (FrameSword5A & $FFFF) }
  [91] = { offset = (FrameSword5B & $FFFF) }
  [92] = { offset = (FrameSword5A & $FFFF) }
  [93] = { offset = (FrameSword5B & $FFFF) }
  [94] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [95] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [96] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [97] = { offset = (FrameSword61 & $FFFF) }
  [98] = { offset = (FrameSword62 & $FFFF) }
  [99] = { offset = (FrameSword63 & $FFFF) }
  [100] = { offset = (FrameSword64 & $FFFF) }
  [101] = { offset = (FrameSword65 & $FFFF) }
  [102] = { offset = (FrameSword66 & $FFFF) }
  [103] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [104] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [105] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [106] = { offset = (FrameGlove52 & $FFFF) }
  [107] = { offset = (FrameGlove53 & $FFFF) }
  [108] = { offset = (FrameGlove54 & $FFFF) }
  [109] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameSword86 & $FFFF) }
  [135] = { offset = (FrameSword87 & $FFFF) }
  [136] = { offset = (FrameSword88 & $FFFF) }
  [137] = { offset = (FrameSword89 & $FFFF) }
  [138] = { offset = (FrameSword8A & $FFFF) }
  [139] = { offset = (FrameSword8B & $FFFF) }
  [140] = { offset = (FrameSword8C & $FFFF) }
  [141] = { offset = (FrameSword8D & $FFFF) }
  [142] = { offset = (FrameSword8E & $FFFF) }
  [143] = { offset = (FrameSword8F & $FFFF) }
  [144] = { offset = (FrameSword90 & $FFFF) }
  [145] = { offset = (FrameSword91 & $FFFF) }
  [146] = { offset = (FrameGlove49 & $FFFF) }
  [147] = { offset = (FrameGlove4A & $FFFF) }
  [148] = { offset = (FrameGlove4B & $FFFF) }
  [149] = { offset = (FrameSword95 & $FFFF) }
  [150] = { offset = (FrameSword96 & $FFFF) }
  [151] = { offset = (FrameSword97 & $FFFF) }
  [152] = { offset = (FrameSword98 & $FFFF) }
  [153] = { offset = (FrameSword99 & $FFFF) }
  [154] = { offset = (FrameSword9A & $FFFF) }
  [155] = { offset = (FrameSword9B & $FFFF) }
  [156] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [157] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [158] = { offset = (FrameSword9E & $FFFF) }
  [159] = { offset = (FrameSword9F & $FFFF) }
  [160] = { offset = (FrameSwordA0 & $FFFF) }
  [161] = { offset = (FrameSwordA1 & $FFFF) }
  [162] = { offset = (FrameSwordA2 & $FFFF) }
  [163] = { offset = (FrameSwordA3 & $FFFF) }
  [164] = { offset = (FrameSwordA4 & $FFFF) }
  [165] = { offset = (FrameSwordA5 & $FFFF) }
  [166] = { offset = (FrameSwordA6 & $FFFF) }
  [167] = { offset = (FrameSwordA7 & $FFFF) }
  [168] = { offset = (FrameSwordA8 & $FFFF) }
  [169] = { offset = (FrameSwordA9 & $FFFF) }
  [170] = { offset = (FrameSwordAA & $FFFF) }
  [171] = { offset = (FrameSwordAB & $FFFF) }
  [172] = { offset = (FrameSwordAC & $FFFF) }
  [173] = { offset = (FrameSwordAD & $FFFF) }
  [174] = { offset = (FrameSwordAE & $FFFF) }
  [175] = { offset = (FrameSwordAF & $FFFF) }
  [176] = { offset = (FrameSwordB0 & $FFFF) }
  [177] = { offset = (FrameSwordB1 & $FFFF) }
  [178] = { offset = (FrameSwordB2 & $FFFF) }
  [179] = { offset = (FrameSwordB3 & $FFFF) }
  [180] = { offset = (FrameSword46 & $FFFF) }
  [181] = { offset = (FrameSword47 & $FFFF) }
  [182] = { offset = (FrameSword48 & $FFFF) }
  [183] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [184] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [185] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [186] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [187] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [188] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [189] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [190] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [191] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [192] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [193] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [194] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [195] = { offset = (FrameSwordC3 & $FFFF) }
  [196] = { offset = (FrameSwordC4 & $FFFF) }
  [197] = { offset = (FrameSwordC5 & $FFFF) }
  [198] = { offset = (FrameSwordC6 & $FFFF) }
  [199] = { offset = (FrameSwordC7 & $FFFF) }
  [200] = { offset = (FrameSwordC8 & $FFFF) }
  [201] = { offset = (FrameSwordC9 & $FFFF) }
  [202] = { offset = (FrameSwordCA & $FFFF) }
  [203] = { offset = (FrameSwordCB & $FFFF) }
  [204] = { offset = (FrameSwordCC & $FFFF) }
  [205] = { offset = (FrameSwordCD & $FFFF) }
  [206] = { offset = (FrameSwordCE & $FFFF) }
  [207] = { offset = (FrameSwordCF & $FFFF) }
  [208] = { offset = (FrameSwordD0 & $FFFF) }
  [209] = { offset = (FrameSwordD1 & $FFFF) }
  [210] = { offset = (FrameSwordD2 & $FFFF) }
  [211] = { offset = (FrameSwordD3 & $FFFF) }
  [212] = { offset = (FrameSwordD4 & $FFFF) }
  [213] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [214] = { offset = (FrameSwordD6 & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameSwordDD & $FFFF) }
  [222] = { offset = (FrameSwordDE & $FFFF) }
  [223] = { offset = (FrameSwordDF & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameSwordE6 & $FFFF) }
  [231] = { offset = (FrameSwordE7 & $FFFF) }
  [232] = { offset = (FrameSwordE8 & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameSwordED & $FFFF) }
  [238] = { offset = (FrameSwordEE & $FFFF) }
  [239] = { offset = (FrameSwordEF & $FFFF) }
  [240] = { offset = (FrameSwordED & $FFFF) }
  [241] = { offset = (FrameSwordEE & $FFFF) }
  [242] = { offset = (FrameSwordEF & $FFFF) }
  [243] = { offset = (FrameSwordF3 & $FFFF) }
  [244] = { offset = (FrameSwordF4 & $FFFF) }
  [245] = { offset = (FrameSwordF5 & $FFFF) }
  [246] = { offset = (FrameSwordF6 & $FFFF) }
  [247] = { offset = (FrameSwordF7 & $FFFF) }
  [248] = { offset = (FrameSwordF8 & $FFFF) }
  [249] = { offset = (FrameSwordF9 & $FFFF) }
  [250] = { offset = (FrameSwordFA & $FFFF) }
  [251] = { offset = (FrameSwordFB & $FFFF) }
  [252] = { offset = (FrameSwordFC & $FFFF) }
  [253] = { offset = (FrameSwordFD & $FFFF) }
  [254] = { offset = (FrameSwordFE & $FFFF) }
  [255] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $02 uses this bank-local frame directory.
dataStructs FrameDirectoryAxe: BankPointer count 256 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameAxe0F & $FFFF) }
  [16] = { offset = (FrameAxe10 & $FFFF) }
  [17] = { offset = (FrameAxe11 & $FFFF) }
  [18] = { offset = (FrameAxe12 & $FFFF) }
  [19] = { offset = (FrameAxe13 & $FFFF) }
  [20] = { offset = (FrameAxe14 & $FFFF) }
  [21] = { offset = (FrameAxe15 & $FFFF) }
  [22] = { offset = (FrameAxe16 & $FFFF) }
  [23] = { offset = (FrameAxe17 & $FFFF) }
  [24] = { offset = (FrameAxe18 & $FFFF) }
  [25] = { offset = (FrameAxe19 & $FFFF) }
  [26] = { offset = (FrameAxe1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameAxe22 & $FFFF) }
  [35] = { offset = (FrameAxe23 & $FFFF) }
  [36] = { offset = (FrameAxe24 & $FFFF) }
  [37] = { offset = (FrameAxe25 & $FFFF) }
  [38] = { offset = (FrameAxe26 & $FFFF) }
  [39] = { offset = (FrameAxe27 & $FFFF) }
  [40] = { offset = (FrameAxe28 & $FFFF) }
  [41] = { offset = (FrameAxe29 & $FFFF) }
  [42] = { offset = (FrameAxe2A & $FFFF) }
  [43] = { offset = (FrameAxe2B & $FFFF) }
  [44] = { offset = (FrameAxe2C & $FFFF) }
  [45] = { offset = (FrameAxe2D & $FFFF) }
  [46] = { offset = (FrameAxe2E & $FFFF) }
  [47] = { offset = (FrameAxe2F & $FFFF) }
  [48] = { offset = (FrameAxe30 & $FFFF) }
  [49] = { offset = (FrameAxe31 & $FFFF) }
  [50] = { offset = (FrameAxe32 & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameAxe46 & $FFFF) }
  [71] = { offset = (FrameAxe47 & $FFFF) }
  [72] = { offset = (FrameAxe48 & $FFFF) }
  [73] = { offset = (FrameAxe49 & $FFFF) }
  [74] = { offset = (FrameAxe4A & $FFFF) }
  [75] = { offset = (FrameAxe4B & $FFFF) }
  [76] = { offset = (FrameAxe4C & $FFFF) }
  [77] = { offset = (FrameAxe4D & $FFFF) }
  [78] = { offset = (FrameAxe4E & $FFFF) }
  [79] = { offset = (FrameAxe4F & $FFFF) }
  [80] = { offset = (FrameAxe50 & $FFFF) }
  [81] = { offset = (FrameAxe51 & $FFFF) }
  [82] = { offset = (FrameGlove52 & $FFFF) }
  [83] = { offset = (FrameGlove53 & $FFFF) }
  [84] = { offset = (FrameGlove54 & $FFFF) }
  [85] = { offset = (FrameAxe55 & $FFFF) }
  [86] = { offset = (FrameAxe56 & $FFFF) }
  [87] = { offset = (FrameAxe57 & $FFFF) }
  [88] = { offset = (FrameAxe58 & $FFFF) }
  [89] = { offset = (FrameAxe59 & $FFFF) }
  [90] = { offset = (FrameAxe5A & $FFFF) }
  [91] = { offset = (FrameAxe5B & $FFFF) }
  [92] = { offset = (FrameAxe5C & $FFFF) }
  [93] = { offset = (FrameAxe5D & $FFFF) }
  [94] = { offset = (FrameAxe5E & $FFFF) }
  [95] = { offset = (FrameAxe5F & $FFFF) }
  [96] = { offset = (FrameAxe60 & $FFFF) }
  [97] = { offset = (FrameAxe61 & $FFFF) }
  [98] = { offset = (FrameAxe62 & $FFFF) }
  [99] = { offset = (FrameAxe63 & $FFFF) }
  [100] = { offset = (FrameAxe64 & $FFFF) }
  [101] = { offset = (FrameAxe65 & $FFFF) }
  [102] = { offset = (FrameAxe66 & $FFFF) }
  [103] = { offset = (FrameAxe67 & $FFFF) }
  [104] = { offset = (FrameAxe68 & $FFFF) }
  [105] = { offset = (FrameAxe69 & $FFFF) }
  [106] = { offset = (FrameAxe6A & $FFFF) }
  [107] = { offset = (FrameAxe6B & $FFFF) }
  [108] = { offset = (FrameAxe6C & $FFFF) }
  [109] = { offset = (FrameAxe6D & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameAxe86 & $FFFF) }
  [135] = { offset = (FrameAxe87 & $FFFF) }
  [136] = { offset = (FrameAxe88 & $FFFF) }
  [137] = { offset = (FrameAxe89 & $FFFF) }
  [138] = { offset = (FrameAxe8A & $FFFF) }
  [139] = { offset = (FrameAxe8B & $FFFF) }
  [140] = { offset = (FrameAxe8C & $FFFF) }
  [141] = { offset = (FrameAxe8D & $FFFF) }
  [142] = { offset = (FrameAxe8E & $FFFF) }
  [143] = { offset = (FrameAxe8F & $FFFF) }
  [144] = { offset = (FrameAxe90 & $FFFF) }
  [145] = { offset = (FrameAxe91 & $FFFF) }
  [146] = { offset = (FrameAxe92 & $FFFF) }
  [147] = { offset = (FrameAxe93 & $FFFF) }
  [148] = { offset = (FrameAxe94 & $FFFF) }
  [149] = { offset = (FrameAxe95 & $FFFF) }
  [150] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [151] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [152] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [153] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [154] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [155] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [156] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [157] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [158] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [159] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [160] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [161] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [162] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [163] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [164] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [165] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [166] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [167] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [168] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [169] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [170] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [171] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [172] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [173] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [174] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [175] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [176] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [177] = { offset = (FrameAxeB1 & $FFFF) }
  [178] = { offset = (FrameAxeB2 & $FFFF) }
  [179] = { offset = (FrameAxeB3 & $FFFF) }
  [180] = { offset = (FrameAxe46 & $FFFF) }
  [181] = { offset = (FrameAxe47 & $FFFF) }
  [182] = { offset = (FrameAxe48 & $FFFF) }
  [183] = { offset = (FrameAxeB7 & $FFFF) }
  [184] = { offset = (FrameAxeB8 & $FFFF) }
  [185] = { offset = (FrameAxeB9 & $FFFF) }
  [186] = { offset = (FrameAxeBA & $FFFF) }
  [187] = { offset = (FrameAxeBB & $FFFF) }
  [188] = { offset = (FrameAxeBC & $FFFF) }
  [189] = { offset = (FrameAxeBD & $FFFF) }
  [190] = { offset = (FrameAxeBE & $FFFF) }
  [191] = { offset = (FrameAxeBF & $FFFF) }
  [192] = { offset = (FrameAxeC0 & $FFFF) }
  [193] = { offset = (FrameAxeC1 & $FFFF) }
  [194] = { offset = (FrameAxeC2 & $FFFF) }
  [195] = { offset = (FrameAxeC3 & $FFFF) }
  [196] = { offset = (FrameAxeC4 & $FFFF) }
  [197] = { offset = (FrameAxeC5 & $FFFF) }
  [198] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [199] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [200] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [201] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [202] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [203] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [204] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [205] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [206] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [207] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [208] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [209] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [210] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [211] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [212] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [213] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [214] = { offset = (FrameAxeD6 & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [222] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [223] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [231] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [232] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameAxeED & $FFFF) }
  [238] = { offset = (FrameAxeEE & $FFFF) }
  [239] = { offset = (FrameAxeEF & $FFFF) }
  [240] = { offset = (FrameAxeED & $FFFF) }
  [241] = { offset = (FrameAxeEE & $FFFF) }
  [242] = { offset = (FrameAxeEF & $FFFF) }
  [243] = { offset = (FrameAxeF3 & $FFFF) }
  [244] = { offset = (FrameAxeF4 & $FFFF) }
  [245] = { offset = (FrameAxeF5 & $FFFF) }
  [246] = { offset = (FrameAxeF6 & $FFFF) }
  [247] = { offset = (FrameAxeF7 & $FFFF) }
  [248] = { offset = (FrameAxeF8 & $FFFF) }
  [249] = { offset = (FrameAxeF9 & $FFFF) }
  [250] = { offset = (FrameAxeFA & $FFFF) }
  [251] = { offset = (FrameAxeFB & $FFFF) }
  [252] = { offset = (FrameAxeFC & $FFFF) }
  [253] = { offset = (FrameAxeFD & $FFFF) }
  [254] = { offset = (FrameAxeFE & $FFFF) }
  [255] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $03 uses this bank-local frame directory.
dataStructs FrameDirectorySpear: BankPointer count 256 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameSpear0F & $FFFF) }
  [16] = { offset = (FrameSpear10 & $FFFF) }
  [17] = { offset = (FrameSpear11 & $FFFF) }
  [18] = { offset = (FrameSpear12 & $FFFF) }
  [19] = { offset = (FrameSpear13 & $FFFF) }
  [20] = { offset = (FrameSpear14 & $FFFF) }
  [21] = { offset = (FrameSpear15 & $FFFF) }
  [22] = { offset = (FrameSpear16 & $FFFF) }
  [23] = { offset = (FrameSpear17 & $FFFF) }
  [24] = { offset = (FrameSpear18 & $FFFF) }
  [25] = { offset = (FrameSpear19 & $FFFF) }
  [26] = { offset = (FrameSpear1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameSpear22 & $FFFF) }
  [35] = { offset = (FrameSpear23 & $FFFF) }
  [36] = { offset = (FrameSpear24 & $FFFF) }
  [37] = { offset = (FrameSpear25 & $FFFF) }
  [38] = { offset = (FrameSpear26 & $FFFF) }
  [39] = { offset = (FrameSpear27 & $FFFF) }
  [40] = { offset = (FrameSpear28 & $FFFF) }
  [41] = { offset = (FrameSpear29 & $FFFF) }
  [42] = { offset = (FrameSpear2A & $FFFF) }
  [43] = { offset = (FrameSpear2B & $FFFF) }
  [44] = { offset = (FrameSpear2C & $FFFF) }
  [45] = { offset = (FrameSpear2D & $FFFF) }
  [46] = { offset = (FrameSpear2E & $FFFF) }
  [47] = { offset = (FrameSpear2F & $FFFF) }
  [48] = { offset = (FrameSpear30 & $FFFF) }
  [49] = { offset = (FrameSpear31 & $FFFF) }
  [50] = { offset = (FrameSpear32 & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameSpear46 & $FFFF) }
  [71] = { offset = (FrameSpear47 & $FFFF) }
  [72] = { offset = (FrameSpear48 & $FFFF) }
  [73] = { offset = (FrameSpear49 & $FFFF) }
  [74] = { offset = (FrameSpear4A & $FFFF) }
  [75] = { offset = (FrameSpear49 & $FFFF) }
  [76] = { offset = (FrameSpear4A & $FFFF) }
  [77] = { offset = (FrameSpear49 & $FFFF) }
  [78] = { offset = (FrameSpear4A & $FFFF) }
  [79] = { offset = (FrameSpear4F & $FFFF) }
  [80] = { offset = (FrameSpear50 & $FFFF) }
  [81] = { offset = (FrameSpear51 & $FFFF) }
  [82] = { offset = (FrameSpear52 & $FFFF) }
  [83] = { offset = (FrameSpear53 & $FFFF) }
  [84] = { offset = (FrameSpear54 & $FFFF) }
  [85] = { offset = (FrameSpear55 & $FFFF) }
  [86] = { offset = (FrameSpear56 & $FFFF) }
  [87] = { offset = (FrameSpear57 & $FFFF) }
  [88] = { offset = (FrameSpear58 & $FFFF) }
  [89] = { offset = (FrameSpear59 & $FFFF) }
  [90] = { offset = (FrameSpear5A & $FFFF) }
  [91] = { offset = (FrameSpear5B & $FFFF) }
  [92] = { offset = (FrameSpear5C & $FFFF) }
  [93] = { offset = (FrameSpear5D & $FFFF) }
  [94] = { offset = (FrameSpear5E & $FFFF) }
  [95] = { offset = (FrameSpear5F & $FFFF) }
  [96] = { offset = (FrameSpear60 & $FFFF) }
  [97] = { offset = (FrameSpear61 & $FFFF) }
  [98] = { offset = (FrameSpear62 & $FFFF) }
  [99] = { offset = (FrameSpear63 & $FFFF) }
  [100] = { offset = (FrameSpear64 & $FFFF) }
  [101] = { offset = (FrameSpear65 & $FFFF) }
  [102] = { offset = (FrameSpear66 & $FFFF) }
  [103] = { offset = (FrameSpear67 & $FFFF) }
  [104] = { offset = (FrameSpear68 & $FFFF) }
  [105] = { offset = (FrameSpear69 & $FFFF) }
  [106] = { offset = (FrameSpear6A & $FFFF) }
  [107] = { offset = (FrameSpear6B & $FFFF) }
  [108] = { offset = (FrameSpear6C & $FFFF) }
  [109] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameSpear86 & $FFFF) }
  [135] = { offset = (FrameSpear87 & $FFFF) }
  [136] = { offset = (FrameSpear88 & $FFFF) }
  [137] = { offset = (FrameSpear89 & $FFFF) }
  [138] = { offset = (FrameSpear8A & $FFFF) }
  [139] = { offset = (FrameSpear8B & $FFFF) }
  [140] = { offset = (FrameSpear8C & $FFFF) }
  [141] = { offset = (FrameSpear8D & $FFFF) }
  [142] = { offset = (FrameSpear8E & $FFFF) }
  [143] = { offset = (FrameSpear8F & $FFFF) }
  [144] = { offset = (FrameSpear90 & $FFFF) }
  [145] = { offset = (FrameSpear91 & $FFFF) }
  [146] = { offset = (FrameSpear92 & $FFFF) }
  [147] = { offset = (FrameSpear93 & $FFFF) }
  [148] = { offset = (FrameSpear94 & $FFFF) }
  [149] = { offset = (FrameSpear95 & $FFFF) }
  [150] = { offset = (FrameSpear96 & $FFFF) }
  [151] = { offset = (FrameSpear97 & $FFFF) }
  [152] = { offset = (FrameSpear98 & $FFFF) }
  [153] = { offset = (FrameSpear99 & $FFFF) }
  [154] = { offset = (FrameSpear9A & $FFFF) }
  [155] = { offset = (FrameSpear9B & $FFFF) }
  [156] = { offset = (FrameSpear9C & $FFFF) }
  [157] = { offset = (FrameSpear9D & $FFFF) }
  [158] = { offset = (FrameSpear9E & $FFFF) }
  [159] = { offset = (FrameSpear9F & $FFFF) }
  [160] = { offset = (FrameSpearA0 & $FFFF) }
  [161] = { offset = (FrameSpearA1 & $FFFF) }
  [162] = { offset = (FrameSpearA2 & $FFFF) }
  [163] = { offset = (FrameSpearA3 & $FFFF) }
  [164] = { offset = (FrameSpearA4 & $FFFF) }
  [165] = { offset = (FrameSpearA5 & $FFFF) }
  [166] = { offset = (FrameSpearA6 & $FFFF) }
  [167] = { offset = (FrameSpearA7 & $FFFF) }
  [168] = { offset = (FrameSpearA8 & $FFFF) }
  [169] = { offset = (FrameSpearA9 & $FFFF) }
  [170] = { offset = (FrameSpearAA & $FFFF) }
  [171] = { offset = (FrameSpearAB & $FFFF) }
  [172] = { offset = (FrameSpearAC & $FFFF) }
  [173] = { offset = (FrameSpearAD & $FFFF) }
  [174] = { offset = (FrameSpearAE & $FFFF) }
  [175] = { offset = (FrameSpearAF & $FFFF) }
  [176] = { offset = (FrameSpearB0 & $FFFF) }
  [177] = { offset = (FrameSpearB1 & $FFFF) }
  [178] = { offset = (FrameSpearB2 & $FFFF) }
  [179] = { offset = (FrameSpearB3 & $FFFF) }
  [180] = { offset = (FrameSpear46 & $FFFF) }
  [181] = { offset = (FrameSpear47 & $FFFF) }
  [182] = { offset = (FrameSpear48 & $FFFF) }
  [183] = { offset = (FrameSpearB7 & $FFFF) }
  [184] = { offset = (FrameSpearB8 & $FFFF) }
  [185] = { offset = (FrameSpearB9 & $FFFF) }
  [186] = { offset = (FrameSpearBA & $FFFF) }
  [187] = { offset = (FrameSpearBB & $FFFF) }
  [188] = { offset = (FrameSpearBC & $FFFF) }
  [189] = { offset = (FrameSpearBD & $FFFF) }
  [190] = { offset = (FrameSpearBE & $FFFF) }
  [191] = { offset = (FrameSpearBF & $FFFF) }
  [192] = { offset = (FrameSpearC0 & $FFFF) }
  [193] = { offset = (FrameSpearC1 & $FFFF) }
  [194] = { offset = (FrameSpearC2 & $FFFF) }
  [195] = { offset = (FrameSpearC3 & $FFFF) }
  [196] = { offset = (FrameSpearC4 & $FFFF) }
  [197] = { offset = (FrameSpearC5 & $FFFF) }
  [198] = { offset = (FrameSpearC6 & $FFFF) }
  [199] = { offset = (FrameSpearC7 & $FFFF) }
  [200] = { offset = (FrameSpearC8 & $FFFF) }
  [201] = { offset = (FrameSpearC9 & $FFFF) }
  [202] = { offset = (FrameSpearC9 & $FFFF) }
  [203] = { offset = (FrameSpearCB & $FFFF) }
  [204] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [205] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [206] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [207] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [208] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [209] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [210] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [211] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [212] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [213] = { offset = (FrameSpearD5 & $FFFF) }
  [214] = { offset = (FrameSpearD6 & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameSpearDD & $FFFF) }
  [222] = { offset = (FrameSpearDE & $FFFF) }
  [223] = { offset = (FrameSpearDF & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameSpearE6 & $FFFF) }
  [231] = { offset = (FrameSpearE6 & $FFFF) }
  [232] = { offset = (FrameSpearE8 & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameSpearED & $FFFF) }
  [238] = { offset = (FrameSpearEE & $FFFF) }
  [239] = { offset = (FrameSpearEF & $FFFF) }
  [240] = { offset = (FrameSpearED & $FFFF) }
  [241] = { offset = (FrameSpearEE & $FFFF) }
  [242] = { offset = (FrameSpearEF & $FFFF) }
  [243] = { offset = (FrameSpearF3 & $FFFF) }
  [244] = { offset = (FrameSpearF4 & $FFFF) }
  [245] = { offset = (FrameSpearF5 & $FFFF) }
  [246] = { offset = (FrameSpearF6 & $FFFF) }
  [247] = { offset = (FrameSpearF7 & $FFFF) }
  [248] = { offset = (FrameSpearF8 & $FFFF) }
  [249] = { offset = (FrameSpearF9 & $FFFF) }
  [250] = { offset = (FrameSpearFA & $FFFF) }
  [251] = { offset = (FrameSpearFB & $FFFF) }
  [252] = { offset = (FrameSpearFC & $FFFF) }
  [253] = { offset = (FrameSpearFD & $FFFF) }
  [254] = { offset = (FrameSpearFE & $FFFF) }
  [255] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $04 uses this bank-local frame directory.
dataStructs FrameDirectoryWhip: BankPointer count 256 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWhip0F & $FFFF) }
  [16] = { offset = (FrameWhip10 & $FFFF) }
  [17] = { offset = (FrameWhip11 & $FFFF) }
  [18] = { offset = (FrameWhip12 & $FFFF) }
  [19] = { offset = (FrameWhip13 & $FFFF) }
  [20] = { offset = (FrameWhip14 & $FFFF) }
  [21] = { offset = (FrameWhip15 & $FFFF) }
  [22] = { offset = (FrameWhip16 & $FFFF) }
  [23] = { offset = (FrameWhip17 & $FFFF) }
  [24] = { offset = (FrameWhip18 & $FFFF) }
  [25] = { offset = (FrameWhip19 & $FFFF) }
  [26] = { offset = (FrameWhip1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameWhip22 & $FFFF) }
  [35] = { offset = (FrameWhip23 & $FFFF) }
  [36] = { offset = (FrameWhip24 & $FFFF) }
  [37] = { offset = (FrameWhip25 & $FFFF) }
  [38] = { offset = (FrameWhip26 & $FFFF) }
  [39] = { offset = (FrameWhip27 & $FFFF) }
  [40] = { offset = (FrameWhip28 & $FFFF) }
  [41] = { offset = (FrameWhip29 & $FFFF) }
  [42] = { offset = (FrameWhip2A & $FFFF) }
  [43] = { offset = (FrameWhip2B & $FFFF) }
  [44] = { offset = (FrameWhip2C & $FFFF) }
  [45] = { offset = (FrameWhip2D & $FFFF) }
  [46] = { offset = (FrameWhip2E & $FFFF) }
  [47] = { offset = (FrameWhip2F & $FFFF) }
  [48] = { offset = (FrameWhip30 & $FFFF) }
  [49] = { offset = (FrameWhip31 & $FFFF) }
  [50] = { offset = (FrameWhip32 & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameWhip46 & $FFFF) }
  [71] = { offset = (FrameWhip47 & $FFFF) }
  [72] = { offset = (FrameWhip48 & $FFFF) }
  [73] = { offset = (FrameWhip49 & $FFFF) }
  [74] = { offset = (FrameWhip4A & $FFFF) }
  [75] = { offset = (FrameWhip4B & $FFFF) }
  [76] = { offset = (FrameWhip4C & $FFFF) }
  [77] = { offset = (FrameWhip4D & $FFFF) }
  [78] = { offset = (FrameWhip4E & $FFFF) }
  [79] = { offset = (FrameWhip4F & $FFFF) }
  [80] = { offset = (FrameWhip50 & $FFFF) }
  [81] = { offset = (FrameWhip51 & $FFFF) }
  [82] = { offset = (FrameWhip52 & $FFFF) }
  [83] = { offset = (FrameWhip53 & $FFFF) }
  [84] = { offset = (FrameWhip54 & $FFFF) }
  [85] = { offset = (FrameWhip55 & $FFFF) }
  [86] = { offset = (FrameWhip56 & $FFFF) }
  [87] = { offset = (FrameWhip57 & $FFFF) }
  [88] = { offset = (FrameWhip58 & $FFFF) }
  [89] = { offset = (FrameWhip59 & $FFFF) }
  [90] = { offset = (FrameWhip5A & $FFFF) }
  [91] = { offset = (FrameWhip5B & $FFFF) }
  [92] = { offset = (FrameWhip5C & $FFFF) }
  [93] = { offset = (FrameWhip5D & $FFFF) }
  [94] = { offset = (FrameWhip5E & $FFFF) }
  [95] = { offset = (FrameWhip5F & $FFFF) }
  [96] = { offset = (FrameWhip60 & $FFFF) }
  [97] = { offset = (FrameWhip61 & $FFFF) }
  [98] = { offset = (FrameWhip62 & $FFFF) }
  [99] = { offset = (FrameWhip63 & $FFFF) }
  [100] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [101] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [102] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [103] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [104] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [105] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [106] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [107] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [108] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [109] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [135] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [136] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [137] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [138] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [139] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [140] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [141] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [142] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [143] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [144] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [145] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [146] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [147] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [148] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [149] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [150] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [151] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [152] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [153] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [154] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [155] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [156] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [157] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [158] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [159] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [160] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [161] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [162] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [163] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [164] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [165] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [166] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [167] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [168] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [169] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [170] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [171] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [172] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [173] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [174] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [175] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [176] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [177] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [178] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [179] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [180] = { offset = (FrameWhip46 & $FFFF) }
  [181] = { offset = (FrameWhip47 & $FFFF) }
  [182] = { offset = (FrameWhip48 & $FFFF) }
  [183] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [184] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [185] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [186] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [187] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [188] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [189] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [190] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [191] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [192] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [193] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [194] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [195] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [196] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [197] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [198] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [199] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [200] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [201] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [202] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [203] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [204] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [205] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [206] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [207] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [208] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [209] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [210] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [211] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [212] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [213] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [214] = { offset = (FrameWhipD6 & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [222] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [223] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [231] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [232] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameWhipED & $FFFF) }
  [238] = { offset = (FrameWhipEE & $FFFF) }
  [239] = { offset = (FrameWhipEF & $FFFF) }
  [240] = { offset = (FrameWhipED & $FFFF) }
  [241] = { offset = (FrameWhipEE & $FFFF) }
  [242] = { offset = (FrameWhipEF & $FFFF) }
  [243] = { offset = (FrameWhipF3 & $FFFF) }
  [244] = { offset = (FrameWhipF4 & $FFFF) }
  [245] = { offset = (FrameWhipF5 & $FFFF) }
  [246] = { offset = (FrameWhipF6 & $FFFF) }
  [247] = { offset = (FrameWhipF7 & $FFFF) }
  [248] = { offset = (FrameWhipF8 & $FFFF) }
  [249] = { offset = (FrameWhipF9 & $FFFF) }
  [250] = { offset = (FrameWhipFA & $FFFF) }
  [251] = { offset = (FrameWhipFB & $FFFF) }
  [252] = { offset = (FrameWhipFC & $FFFF) }
  [253] = { offset = (FrameWhipFD & $FFFF) }
  [254] = { offset = (FrameWhipFE & $FFFF) }
  [255] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $05 uses this bank-local frame directory.
dataStructs FrameDirectoryBow: BankPointer count 256 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameBow0F & $FFFF) }
  [16] = { offset = (FrameBow10 & $FFFF) }
  [17] = { offset = (FrameBow11 & $FFFF) }
  [18] = { offset = (FrameBow12 & $FFFF) }
  [19] = { offset = (FrameBow13 & $FFFF) }
  [20] = { offset = (FrameBow14 & $FFFF) }
  [21] = { offset = (FrameBow15 & $FFFF) }
  [22] = { offset = (FrameBow16 & $FFFF) }
  [23] = { offset = (FrameBow17 & $FFFF) }
  [24] = { offset = (FrameBow18 & $FFFF) }
  [25] = { offset = (FrameBow19 & $FFFF) }
  [26] = { offset = (FrameBow1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameBow22 & $FFFF) }
  [35] = { offset = (FrameBow23 & $FFFF) }
  [36] = { offset = (FrameBow24 & $FFFF) }
  [37] = { offset = (FrameBow25 & $FFFF) }
  [38] = { offset = (FrameBow26 & $FFFF) }
  [39] = { offset = (FrameBow27 & $FFFF) }
  [40] = { offset = (FrameBow28 & $FFFF) }
  [41] = { offset = (FrameBow29 & $FFFF) }
  [42] = { offset = (FrameBow2A & $FFFF) }
  [43] = { offset = (FrameBow2B & $FFFF) }
  [44] = { offset = (FrameBow2C & $FFFF) }
  [45] = { offset = (FrameBow2D & $FFFF) }
  [46] = { offset = (FrameBow2E & $FFFF) }
  [47] = { offset = (FrameBow2F & $FFFF) }
  [48] = { offset = (FrameBow30 & $FFFF) }
  [49] = { offset = (FrameBow31 & $FFFF) }
  [50] = { offset = (FrameBow32 & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameBow46 & $FFFF) }
  [71] = { offset = (FrameBow47 & $FFFF) }
  [72] = { offset = (FrameBow48 & $FFFF) }
  [73] = { offset = (FrameBow49 & $FFFF) }
  [74] = { offset = (FrameBow4A & $FFFF) }
  [75] = { offset = (FrameBow4B & $FFFF) }
  [76] = { offset = (FrameBow4C & $FFFF) }
  [77] = { offset = (FrameBow4D & $FFFF) }
  [78] = { offset = (FrameBow4E & $FFFF) }
  [79] = { offset = (FrameBow4F & $FFFF) }
  [80] = { offset = (FrameBow50 & $FFFF) }
  [81] = { offset = (FrameBow51 & $FFFF) }
  [82] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [83] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [84] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [85] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [86] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [87] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [88] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [89] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [90] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [91] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [92] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [93] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [94] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [95] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [96] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [97] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [98] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [99] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [100] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [101] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [102] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [103] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [104] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [105] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [106] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [107] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [108] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [109] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [135] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [136] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [137] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [138] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [139] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [140] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [141] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [142] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [143] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [144] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [145] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [146] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [147] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [148] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [149] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [150] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [151] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [152] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [153] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [154] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [155] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [156] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [157] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [158] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [159] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [160] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [161] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [162] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [163] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [164] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [165] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [166] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [167] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [168] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [169] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [170] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [171] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [172] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [173] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [174] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [175] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [176] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [177] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [178] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [179] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [180] = { offset = (FrameBow46 & $FFFF) }
  [181] = { offset = (FrameBow47 & $FFFF) }
  [182] = { offset = (FrameBow48 & $FFFF) }
  [183] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [184] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [185] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [186] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [187] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [188] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [189] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [190] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [191] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [192] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [193] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [194] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [195] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [196] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [197] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [198] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [199] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [200] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [201] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [202] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [203] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [204] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [205] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [206] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [207] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [208] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [209] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [210] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [211] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [212] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [213] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [214] = { offset = (FrameBowD6 & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [222] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [223] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [231] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [232] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameBowED & $FFFF) }
  [238] = { offset = (FrameBowEE & $FFFF) }
  [239] = { offset = (FrameBowEF & $FFFF) }
  [240] = { offset = (FrameBowED & $FFFF) }
  [241] = { offset = (FrameBowEE & $FFFF) }
  [242] = { offset = (FrameBowEF & $FFFF) }
  [243] = { offset = (FrameBowF3 & $FFFF) }
  [244] = { offset = (FrameBowF4 & $FFFF) }
  [245] = { offset = (FrameBowF5 & $FFFF) }
  [246] = { offset = (FrameBowF6 & $FFFF) }
  [247] = { offset = (FrameBowF7 & $FFFF) }
  [248] = { offset = (FrameBowF8 & $FFFF) }
  [249] = { offset = (FrameBowF9 & $FFFF) }
  [250] = { offset = (FrameBowFA & $FFFF) }
  [251] = { offset = (FrameBowFB & $FFFF) }
  [252] = { offset = (FrameBowFC & $FFFF) }
  [253] = { offset = (FrameBowFD & $FFFF) }
  [254] = { offset = (FrameBowFE & $FFFF) }
  [255] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selectors $06, $16, $17 index this bank-local frame directory.
; Shared by Dark Ninja, Dark Stalker, Master Ninja, Shadow X3.
dataStructs FrameDirectoryBoomerang: BankPointer count 256 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameBoomerang0F & $FFFF) }
  [16] = { offset = (FrameBoomerang10 & $FFFF) }
  [17] = { offset = (FrameBoomerang11 & $FFFF) }
  [18] = { offset = (FrameBoomerang12 & $FFFF) }
  [19] = { offset = (FrameBoomerang13 & $FFFF) }
  [20] = { offset = (FrameBoomerang14 & $FFFF) }
  [21] = { offset = (FrameBoomerang15 & $FFFF) }
  [22] = { offset = (FrameBoomerang16 & $FFFF) }
  [23] = { offset = (FrameBoomerang17 & $FFFF) }
  [24] = { offset = (FrameBoomerang18 & $FFFF) }
  [25] = { offset = (FrameBoomerang19 & $FFFF) }
  [26] = { offset = (FrameBoomerang1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameBoomerang22 & $FFFF) }
  [35] = { offset = (FrameBoomerang23 & $FFFF) }
  [36] = { offset = (FrameBoomerang24 & $FFFF) }
  [37] = { offset = (FrameBoomerang25 & $FFFF) }
  [38] = { offset = (FrameBoomerang26 & $FFFF) }
  [39] = { offset = (FrameBoomerang27 & $FFFF) }
  [40] = { offset = (FrameBoomerang28 & $FFFF) }
  [41] = { offset = (FrameBoomerang29 & $FFFF) }
  [42] = { offset = (FrameBoomerang2A & $FFFF) }
  [43] = { offset = (FrameBoomerang2B & $FFFF) }
  [44] = { offset = (FrameBoomerang2C & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [46] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [47] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [48] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [49] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [50] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [53] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [54] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameBoomerang46 & $FFFF) }
  [71] = { offset = (FrameBoomerang47 & $FFFF) }
  [72] = { offset = (FrameBoomerang48 & $FFFF) }
  [73] = { offset = (FrameBoomerang49 & $FFFF) }
  [74] = { offset = (FrameBoomerang4A & $FFFF) }
  [75] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [76] = { offset = (FrameBoomerang4C & $FFFF) }
  [77] = { offset = (FrameBoomerang4D & $FFFF) }
  [78] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [79] = { offset = (FrameBoomerang4F & $FFFF) }
  [80] = { offset = (FrameBoomerang50 & $FFFF) }
  [81] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [82] = { offset = (FrameBoomerang52 & $FFFF) }
  [83] = { offset = (FrameBoomerang53 & $FFFF) }
  [84] = { offset = (FrameBoomerang54 & $FFFF) }
  [85] = { offset = (FrameBoomerang55 & $FFFF) }
  [86] = { offset = (FrameBoomerang56 & $FFFF) }
  [87] = { offset = (FrameBoomerang57 & $FFFF) }
  [88] = { offset = (FrameBoomerang58 & $FFFF) }
  [89] = { offset = (FrameBoomerang59 & $FFFF) }
  [90] = { offset = (FrameBoomerang5A & $FFFF) }
  [91] = { offset = (FrameBoomerang5B & $FFFF) }
  [92] = { offset = (FrameBoomerang5C & $FFFF) }
  [93] = { offset = (FrameBoomerang5D & $FFFF) }
  [94] = { offset = (FrameBoomerang5E & $FFFF) }
  [95] = { offset = (FrameBoomerang5F & $FFFF) }
  [96] = { offset = (FrameBoomerang60 & $FFFF) }
  [97] = { offset = (FrameBoomerang61 & $FFFF) }
  [98] = { offset = (FrameBoomerang62 & $FFFF) }
  [99] = { offset = (FrameBoomerang63 & $FFFF) }
  [100] = { offset = (FrameBoomerang64 & $FFFF) }
  [101] = { offset = (FrameBoomerang65 & $FFFF) }
  [102] = { offset = (FrameBoomerang66 & $FFFF) }
  [103] = { offset = (FrameBoomerang67 & $FFFF) }
  [104] = { offset = (FrameBoomerang68 & $FFFF) }
  [105] = { offset = (FrameBoomerang69 & $FFFF) }
  [106] = { offset = (FrameBoomerang6A & $FFFF) }
  [107] = { offset = (FrameBoomerang6B & $FFFF) }
  [108] = { offset = (FrameBoomerang6C & $FFFF) }
  [109] = { offset = (FrameBoomerang6D & $FFFF) }
  [110] = { offset = (FrameGlove6E & $FFFF) }
  [111] = { offset = (FrameGlove6F & $FFFF) }
  [112] = { offset = (FrameGlove70 & $FFFF) }
  [113] = { offset = (FrameGlove71 & $FFFF) }
  [114] = { offset = (FrameGlove72 & $FFFF) }
  [115] = { offset = (FrameGlove73 & $FFFF) }
  [116] = { offset = (FrameGlove74 & $FFFF) }
  [117] = { offset = (FrameGlove75 & $FFFF) }
  [118] = { offset = (FrameGlove76 & $FFFF) }
  [119] = { offset = (FrameGlove77 & $FFFF) }
  [120] = { offset = (FrameGlove78 & $FFFF) }
  [121] = { offset = (FrameGlove79 & $FFFF) }
  [122] = { offset = (FrameGlove7A & $FFFF) }
  [123] = { offset = (FrameGlove7B & $FFFF) }
  [124] = { offset = (FrameGlove7C & $FFFF) }
  [125] = { offset = (FrameGlove7D & $FFFF) }
  [126] = { offset = (FrameGlove7E & $FFFF) }
  [127] = { offset = (FrameGlove7F & $FFFF) }
  [128] = { offset = (FrameGlove80 & $FFFF) }
  [129] = { offset = (FrameGlove81 & $FFFF) }
  [130] = { offset = (FrameGlove82 & $FFFF) }
  [131] = { offset = (FrameGlove83 & $FFFF) }
  [132] = { offset = (FrameGlove84 & $FFFF) }
  [133] = { offset = (FrameGlove85 & $FFFF) }
  [134] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [135] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [136] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [137] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [138] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [139] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [140] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [141] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [142] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [143] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [144] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [145] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [146] = { offset = (FrameBoomerang92 & $FFFF) }
  [147] = { offset = (FrameBoomerang93 & $FFFF) }
  [148] = { offset = (FrameBoomerang94 & $FFFF) }
  [149] = { offset = (FrameBoomerang95 & $FFFF) }
  [150] = { offset = (FrameBoomerang96 & $FFFF) }
  [151] = { offset = (FrameBoomerang97 & $FFFF) }
  [152] = { offset = (FrameBoomerang98 & $FFFF) }
  [153] = { offset = (FrameBoomerang99 & $FFFF) }
  [154] = { offset = (FrameBoomerang9A & $FFFF) }
  [155] = { offset = (FrameBoomerang9B & $FFFF) }
  [156] = { offset = (FrameBoomerang9C & $FFFF) }
  [157] = { offset = (FrameBoomerang9D & $FFFF) }
  [158] = { offset = (FrameBoomerang9E & $FFFF) }
  [159] = { offset = (FrameBoomerang9F & $FFFF) }
  [160] = { offset = (FrameBoomerangA0 & $FFFF) }
  [161] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [162] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [163] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [164] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [165] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [166] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [167] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [168] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [169] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [170] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [171] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [172] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [173] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [174] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [175] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [176] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [177] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [178] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [179] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [180] = { offset = (FrameBoomerang46 & $FFFF) }
  [181] = { offset = (FrameBoomerang47 & $FFFF) }
  [182] = { offset = (FrameBoomerang48 & $FFFF) }
  [183] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [184] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [185] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [186] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [187] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [188] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [189] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [190] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [191] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [192] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [193] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [194] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [195] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [196] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [197] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [198] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [199] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [200] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [201] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [202] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [203] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [204] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [205] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [206] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [207] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [208] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [209] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [210] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [211] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [212] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [213] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [214] = { offset = (FrameBoomerangD6 & $FFFF) }
  [215] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [216] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [217] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [218] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [219] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [220] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [221] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [222] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [223] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [224] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [225] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [226] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [227] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [228] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [229] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [230] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [231] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [232] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [233] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [234] = { offset = (FrameGloveEA & $FFFF) }
  [235] = { offset = (FrameGloveEB & $FFFF) }
  [236] = { offset = (FrameGloveEC & $FFFF) }
  [237] = { offset = (FrameBoomerangED & $FFFF) }
  [238] = { offset = (FrameBoomerangEE & $FFFF) }
  [239] = { offset = (FrameBoomerangEF & $FFFF) }
  [240] = { offset = (FrameBoomerangED & $FFFF) }
  [241] = { offset = (FrameBoomerangEE & $FFFF) }
  [242] = { offset = (FrameBoomerangEF & $FFFF) }
  [243] = { offset = (FrameBoomerangF3 & $FFFF) }
  [244] = { offset = (FrameBoomerangF4 & $FFFF) }
  [245] = { offset = (FrameBoomerangF5 & $FFFF) }
  [246] = { offset = (FrameBoomerangF6 & $FFFF) }
  [247] = { offset = (FrameBoomerangF7 & $FFFF) }
  [248] = { offset = (FrameBoomerangF8 & $FFFF) }
  [249] = { offset = (FrameBoomerangF9 & $FFFF) }
  [250] = { offset = (FrameBoomerangFA & $FFFF) }
  [251] = { offset = (FrameBoomerangFB & $FFFF) }
  [252] = { offset = (FrameBoomerangFC & $FFFF) }
  [253] = { offset = (FrameBoomerangFD & $FFFF) }
  [254] = { offset = (FrameBoomerangFE & $FFFF) }
  [255] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $07 uses this bank-local frame directory.
dataStructs FrameDirectoryJavelin: BankPointer count 19 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameJavelin0F & $FFFF) }
  [16] = { offset = (FrameJavelin10 & $FFFF) }
  [17] = { offset = (FrameJavelin11 & $FFFF) }
  [18] = { offset = (FrameJavelin12 & $FFFF) }
endDataStructs

; Graphics selector $08 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet08: BankPointer count 49 firstindex 0
  [0] = { offset = (FrameWeaponSet08Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet08Pose01 & $FFFF) }
  [2] = { offset = (FrameWeaponSet08Pose02 & $FFFF) }
  [3] = { offset = (FrameWeaponSet08Pose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet08Pose04 & $FFFF) }
  [5] = { offset = (FrameWeaponSet08Pose05 & $FFFF) }
  [6] = { offset = (FrameWeaponSet08Pose06 & $FFFF) }
  [7] = { offset = (FrameWeaponSet08Pose07 & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSet08Pose0F & $FFFF) }
  [16] = { offset = (FrameWeaponSet08Pose10 & $FFFF) }
  [17] = { offset = (FrameWeaponSet08Pose11 & $FFFF) }
  [18] = { offset = (FrameWeaponSet08Pose12 & $FFFF) }
  [19] = { offset = (FrameWeaponSet08Pose13 & $FFFF) }
  [20] = { offset = (FrameWeaponSet08Pose14 & $FFFF) }
  [21] = { offset = (FrameWeaponSet08Pose15 & $FFFF) }
  [22] = { offset = (FrameWeaponSet08Pose16 & $FFFF) }
  [23] = { offset = (FrameWeaponSet08Pose17 & $FFFF) }
  [24] = { offset = (FrameWeaponSet08Pose18 & $FFFF) }
  [25] = { offset = (FrameWeaponSet08Pose19 & $FFFF) }
  [26] = { offset = (FrameWeaponSet08Pose1A & $FFFF) }
  [27] = { offset = (FrameWeaponSet08Pose1B & $FFFF) }
  [28] = { offset = (FrameWeaponSet08Pose1C & $FFFF) }
  [29] = { offset = (FrameWeaponSet08Pose1D & $FFFF) }
  [30] = { offset = (FrameWeaponSet08Pose1E & $FFFF) }
  [31] = { offset = (FrameWeaponSet08Pose1F & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [35] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [36] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [41] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [42] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [43] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [44] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [46] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [47] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [48] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $0A uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet0A: BankPointer count 24 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSet0APose02 & $FFFF) }
  [3] = { offset = (FrameWeaponSet0APose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet0APose04 & $FFFF) }
  [5] = { offset = (FrameWeaponSet0APose05 & $FFFF) }
  [6] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [7] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [8] = { offset = (FrameWeaponSet0APose08 & $FFFF) }
  [9] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [10] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [11] = { offset = (FrameWeaponSet0APose0B & $FFFF) }
  [12] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [13] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [14] = { offset = (FrameWeaponSet0APose0E & $FFFF) }
  [15] = { offset = (FrameWeaponSet0APose0F & $FFFF) }
  [16] = { offset = (FrameWeaponSet0APose10 & $FFFF) }
  [17] = { offset = (FrameWeaponSet0APose11 & $FFFF) }
  [18] = { offset = (FrameWeaponSet0APose12 & $FFFF) }
  [19] = { offset = (FrameWeaponSet0APose13 & $FFFF) }
  [20] = { offset = (FrameWeaponSet0APose14 & $FFFF) }
  [21] = { offset = (FrameWeaponSet0APose15 & $FFFF) }
  [22] = { offset = (FrameWeaponSet0APose16 & $FFFF) }
  [23] = { offset = (FrameWeaponSet0APose17 & $FFFF) }
endDataStructs

; Graphics selector $10 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet10: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSet10Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet10Pose01 & $FFFF) }
  [2] = { offset = (FrameWeaponSet10Pose02 & $FFFF) }
  [3] = { offset = (FrameWeaponSet10Pose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet10Pose04 & $FFFF) }
  [5] = { offset = (FrameWeaponSet10Pose05 & $FFFF) }
  [6] = { offset = (FrameWeaponSet10Pose06 & $FFFF) }
  [7] = { offset = (FrameWeaponSet10Pose07 & $FFFF) }
  [8] = { offset = (FrameWeaponSet10Pose08 & $FFFF) }
  [9] = { offset = (FrameWeaponSet10Pose09 & $FFFF) }
  [10] = { offset = (FrameWeaponSet10Pose0A & $FFFF) }
  [11] = { offset = (FrameWeaponSet10Pose0B & $FFFF) }
  [12] = { offset = (FrameWeaponSet10Pose0C & $FFFF) }
  [13] = { offset = (FrameWeaponSet10Pose0D & $FFFF) }
  [14] = { offset = (FrameWeaponSet10Pose0E & $FFFF) }
  [15] = { offset = (FrameWeaponSet10Pose0F & $FFFF) }
  [16] = { offset = (FrameWeaponSet10Pose10 & $FFFF) }
  [17] = { offset = (FrameWeaponSet10Pose11 & $FFFF) }
endDataStructs

; Graphics selector $0F uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet0F: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameGlove6E & $FFFF) }
  [1] = { offset = (FrameGlove6F & $FFFF) }
  [2] = { offset = (FrameGlove70 & $FFFF) }
  [3] = { offset = (FrameGlove71 & $FFFF) }
  [4] = { offset = (FrameGlove72 & $FFFF) }
  [5] = { offset = (FrameGlove73 & $FFFF) }
  [6] = { offset = (FrameGlove74 & $FFFF) }
  [7] = { offset = (FrameGlove75 & $FFFF) }
  [8] = { offset = (FrameGlove76 & $FFFF) }
  [9] = { offset = (FrameGlove77 & $FFFF) }
  [10] = { offset = (FrameGlove78 & $FFFF) }
  [11] = { offset = (FrameGlove79 & $FFFF) }
  [12] = { offset = (FrameGlove7A & $FFFF) }
  [13] = { offset = (FrameGlove7B & $FFFF) }
  [14] = { offset = (FrameGlove7C & $FFFF) }
  [15] = { offset = (FrameGlove7D & $FFFF) }
  [16] = { offset = (FrameGlove7E & $FFFF) }
  [17] = { offset = (FrameGlove7F & $FFFF) }
endDataStructs

; Graphics selector $0E uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet0E: BankPointer count 125 firstindex 0
  [0] = { offset = (FrameGlove80 & $FFFF) }
  [1] = { offset = (FrameGlove81 & $FFFF) }
  [2] = { offset = (FrameGlove82 & $FFFF) }
  [3] = { offset = (FrameGlove83 & $FFFF) }
  [4] = { offset = (FrameGlove84 & $FFFF) }
  [5] = { offset = (FrameGlove85 & $FFFF) }
  [6] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [7] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [8] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [9] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [10] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [11] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [12] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [13] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [14] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [15] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [16] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [17] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [18] = { offset = (FrameWeaponSet0EPose12 & $FFFF) }
  [19] = { offset = (FrameWeaponSet0EPose13 & $FFFF) }
  [20] = { offset = (FrameWeaponSet0EPose14 & $FFFF) }
  [21] = { offset = (FrameWeaponSet0EPose15 & $FFFF) }
  [22] = { offset = (FrameWeaponSet0EPose16 & $FFFF) }
  [23] = { offset = (FrameWeaponSet0EPose17 & $FFFF) }
  [24] = { offset = (FrameWeaponSet0EPose18 & $FFFF) }
  [25] = { offset = (FrameWeaponSet0EPose19 & $FFFF) }
  [26] = { offset = (FrameWeaponSet0EPose1A & $FFFF) }
  [27] = { offset = (FrameWeaponSet0EPose1B & $FFFF) }
  [28] = { offset = (FrameWeaponSet0EPose1C & $FFFF) }
  [29] = { offset = (FrameWeaponSet0EPose1D & $FFFF) }
  [30] = { offset = (FrameWeaponSet0EPose1E & $FFFF) }
  [31] = { offset = (FrameWeaponSet0EPose1F & $FFFF) }
  [32] = { offset = (FrameWeaponSet0EPose20 & $FFFF) }
  [33] = { offset = (FrameWeaponSet0EPose21 & $FFFF) }
  [34] = { offset = (FrameWeaponSet0EPose22 & $FFFF) }
  [35] = { offset = (FrameWeaponSet0EPose23 & $FFFF) }
  [36] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [41] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [42] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [43] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [44] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [46] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [47] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [48] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [49] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [50] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [51] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [52] = { offset = (FrameWeaponSet0APose02 & $FFFF) }
  [53] = { offset = (FrameWeaponSet0APose03 & $FFFF) }
  [54] = { offset = (FrameWeaponSet0APose04 & $FFFF) }
  [55] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [56] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [57] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [58] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [59] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [60] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [61] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [62] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [63] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [64] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [65] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [66] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [67] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [68] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [69] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [70] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [71] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [72] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [73] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [74] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [75] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [76] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [77] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [78] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [79] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [80] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [81] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [82] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [83] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [84] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [85] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [86] = { offset = (FrameWeaponSet0EPose56 & $FFFF) }
  [87] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [88] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [89] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [90] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [91] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [92] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [93] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [94] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [95] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [96] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [97] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [98] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [99] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [100] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [101] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [102] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [103] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [104] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [105] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [106] = { offset = (FrameGloveEA & $FFFF) }
  [107] = { offset = (FrameGloveEB & $FFFF) }
  [108] = { offset = (FrameGloveEC & $FFFF) }
  [109] = { offset = (FrameWeaponSet0EPose6D & $FFFF) }
  [110] = { offset = (FrameWeaponSet0EPose6E & $FFFF) }
  [111] = { offset = (FrameWeaponSet0EPose6F & $FFFF) }
  [112] = { offset = (FrameWeaponSet0EPose6D & $FFFF) }
  [113] = { offset = (FrameWeaponSet0EPose6E & $FFFF) }
  [114] = { offset = (FrameWeaponSet0EPose6F & $FFFF) }
  [115] = { offset = (FrameWeaponSet0EPose73 & $FFFF) }
  [116] = { offset = (FrameWeaponSet0EPose74 & $FFFF) }
  [117] = { offset = (FrameWeaponSet0EPose75 & $FFFF) }
  [118] = { offset = (FrameWeaponSet0EPose76 & $FFFF) }
  [119] = { offset = (FrameWeaponSet0EPose77 & $FFFF) }
  [120] = { offset = (FrameWeaponSet0EPose78 & $FFFF) }
  [121] = { offset = (FrameWeaponSet0EPose79 & $FFFF) }
  [122] = { offset = (FrameWeaponSet0EPose7A & $FFFF) }
  [123] = { offset = (FrameWeaponSet0EPose7B & $FFFF) }
  [124] = { offset = (FrameWeaponSet0EPose7C & $FFFF) }
endDataStructs

; Graphics selector $0C uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet0C: BankPointer count 21 firstindex 0
  [0] = { offset = (FrameWeaponSet0CPose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet0CPose01 & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [5] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [6] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [7] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [8] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [9] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [10] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [11] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [12] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [13] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [14] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [15] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [16] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [17] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [18] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
  [19] = { offset = (FrameWeaponSet0CPose03 & $FFFF) }
  [20] = { offset = (FrameWeaponSet0CPose06 & $FFFF) }
endDataStructs

; Graphics selector $0D uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet0D: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSet0DPose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet0DPose00 & $FFFF) }
  [2] = { offset = (FrameWeaponSet0DPose00 & $FFFF) }
  [3] = { offset = (FrameWeaponSet0DPose00 & $FFFF) }
  [4] = { offset = (FrameWeaponSet0DPose00 & $FFFF) }
  [5] = { offset = (FrameWeaponSet0DPose00 & $FFFF) }
  [6] = { offset = (FrameWeaponSet0DPose06 & $FFFF) }
  [7] = { offset = (FrameWeaponSet0DPose07 & $FFFF) }
  [8] = { offset = (FrameWeaponSet0DPose08 & $FFFF) }
  [9] = { offset = (FrameWeaponSet0DPose09 & $FFFF) }
  [10] = { offset = (FrameWeaponSet0DPose0A & $FFFF) }
  [11] = { offset = (FrameWeaponSet0DPose0B & $FFFF) }
  [12] = { offset = (FrameWeaponSet0DPose0C & $FFFF) }
  [13] = { offset = (FrameWeaponSet0DPose0D & $FFFF) }
  [14] = { offset = (FrameWeaponSet0DPose0E & $FFFF) }
  [15] = { offset = (FrameWeaponSet0DPose0F & $FFFF) }
  [16] = { offset = (FrameWeaponSet0DPose10 & $FFFF) }
  [17] = { offset = (FrameWeaponSet0DPose11 & $FFFF) }
endDataStructs

; Graphics selector $12 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet12: BankPointer count 6 firstindex 0
  [0] = { offset = (FrameWeaponSet12Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet12Pose01 & $FFFF) }
  [2] = { offset = (FrameWeaponSet12Pose02 & $FFFF) }
  [3] = { offset = (FrameWeaponSet12Pose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet12Pose04 & $FFFF) }
  [5] = { offset = (FrameWeaponSet12Pose05 & $FFFF) }
endDataStructs

; Graphics selector $0B uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet0B: BankPointer count 7 firstindex 0
  [0] = { offset = (FrameWeaponSet0BPose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet0BPose00 & $FFFF) }
  [2] = { offset = (FrameWeaponSet0BPose02 & $FFFF) }
  [3] = { offset = (FrameWeaponSet0BPose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet0BPose03 & $FFFF) }
  [5] = { offset = (FrameWeaponSet0BPose05 & $FFFF) }
  [6] = { offset = (FrameWeaponSet0BPose06 & $FFFF) }
endDataStructs

; Graphics selector $11 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet11: BankPointer count 6 firstindex 0
  [0] = { offset = (FrameWeaponSet11Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet11Pose01 & $FFFF) }
  [2] = { offset = (FrameWeaponSet11Pose00 & $FFFF) }
  [3] = { offset = (FrameWeaponSet11Pose01 & $FFFF) }
  [4] = { offset = (FrameWeaponSet11Pose00 & $FFFF) }
  [5] = { offset = (FrameWeaponSet11Pose01 & $FFFF) }
endDataStructs

; Graphics selector $09 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet09: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [2] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [3] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [4] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [5] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [6] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [7] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [8] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [9] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [10] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [11] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [12] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [13] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [14] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [15] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
  [16] = { offset = (FrameWeaponSet09Pose00 & $FFFF) }
  [17] = { offset = (FrameWeaponSet09Pose01 & $FFFF) }
endDataStructs

; Graphics selector $15 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet15: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [2] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [3] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [5] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [6] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [7] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [8] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [9] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [10] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [11] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [12] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [13] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [14] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [15] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
  [16] = { offset = (FrameWeaponSet15Pose00 & $FFFF) }
  [17] = { offset = (FrameWeaponSet15Pose03 & $FFFF) }
endDataStructs

; Graphics selector $14 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet14: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [2] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [3] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [5] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [6] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [7] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [8] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [9] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [10] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [11] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [12] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [13] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [14] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [15] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
  [16] = { offset = (FrameWeaponSet14Pose00 & $FFFF) }
  [17] = { offset = (FrameWeaponSet14Pose03 & $FFFF) }
endDataStructs

; Graphics selector $13 uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet13: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [1] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [2] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [3] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [4] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [5] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [6] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [7] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [8] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [9] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [10] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [11] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [12] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [13] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [14] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [15] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
  [16] = { offset = (FrameWeaponSet13Pose00 & $FFFF) }
  [17] = { offset = (FrameWeaponSet13Pose03 & $FFFF) }
endDataStructs

; Graphics selector $48 uses this bank-local frame directory.
dataStructs FrameDirectoryShapeShifterWeapon: BankPointer count 48 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [24] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [25] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [26] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [35] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [36] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [41] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [42] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [43] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [44] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [46] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [47] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $36 uses this bank-local frame directory.
dataStructs FrameDirectoryNemesisOwlWeapon: BankPointer count 14 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameNemesisOwlWeapon0A & $FFFF) }
  [11] = { offset = (FrameNemesisOwlWeapon0B & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $19 uses this bank-local frame directory.
; Shared by Lullabud, Trap Flower.
dataStructs FrameDirectoryLullabudWeapon: BankPointer count 25 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameLullabudWeapon11 & $FFFF) }
  [18] = { offset = (FrameLullabudWeapon12 & $FFFF) }
  [19] = { offset = (FrameLullabudWeapon13 & $FFFF) }
  [20] = { offset = (FrameLullabudWeapon13 & $FFFF) }
  [21] = { offset = (FrameLullabudWeapon12 & $FFFF) }
  [22] = { offset = (FrameLullabudWeapon12 & $FFFF) }
  [23] = { offset = (FrameLullabudWeapon13 & $FFFF) }
  [24] = { offset = (FrameLullabudWeapon13 & $FFFF) }
endDataStructs

; Graphics selector $1A uses this bank-local frame directory.
; Shared by Weepy Eye, Whimper.
dataStructs FrameDirectoryWeepyEyeWeapon: BankPointer count 51 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FrameWeepyEyeWeapon17 & $FFFF) }
  [24] = { offset = (FrameWeepyEyeWeapon18 & $FFFF) }
  [25] = { offset = (FrameWeepyEyeWeapon19 & $FFFF) }
  [26] = { offset = (FrameWeepyEyeWeapon1A & $FFFF) }
  [27] = { offset = (FrameWeepyEyeWeapon1B & $FFFF) }
  [28] = { offset = (FrameWeepyEyeWeapon1C & $FFFF) }
  [29] = { offset = (FrameWeepyEyeWeapon1D & $FFFF) }
  [30] = { offset = (FrameWeepyEyeWeapon1E & $FFFF) }
  [31] = { offset = (FrameWeepyEyeWeapon1F & $FFFF) }
  [32] = { offset = (FrameWeepyEyeWeapon20 & $FFFF) }
  [33] = { offset = (FrameWeepyEyeWeapon21 & $FFFF) }
  [34] = { offset = (FrameWeepyEyeWeapon22 & $FFFF) }
  [35] = { offset = (FrameWeepyEyeWeapon23 & $FFFF) }
  [36] = { offset = (FrameWeepyEyeWeapon24 & $FFFF) }
  [37] = { offset = (FrameWeepyEyeWeapon25 & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [41] = { offset = (FrameWeepyEyeWeapon29 & $FFFF) }
  [42] = { offset = (FrameWeepyEyeWeapon2A & $FFFF) }
  [43] = { offset = (FrameWeepyEyeWeapon2B & $FFFF) }
  [44] = { offset = (FrameWeepyEyeWeapon2C & $FFFF) }
  [45] = { offset = (FrameWeepyEyeWeapon2D & $FFFF) }
  [46] = { offset = (FrameWeepyEyeWeapon2E & $FFFF) }
  [47] = { offset = (FrameWeepyEyeWeapon2F & $FFFF) }
  [48] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [49] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [50] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $1B uses this bank-local frame directory.
dataStructs FrameDirectoryBasiliskWeapon: BankPointer count 17 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameBasiliskWeapon08 & $FFFF) }
  [9] = { offset = (FrameBasiliskWeapon09 & $FFFF) }
  [10] = { offset = (FrameBasiliskWeapon0A & $FFFF) }
  [11] = { offset = (FrameBasiliskWeapon0A & $FFFF) }
  [12] = { offset = (FrameBasiliskWeapon0C & $FFFF) }
  [13] = { offset = (FrameBasiliskWeapon0D & $FFFF) }
  [14] = { offset = (FrameBasiliskWeapon0E & $FFFF) }
  [15] = { offset = (FrameBasiliskWeapon0F & $FFFF) }
  [16] = { offset = (FrameBasiliskWeapon10 & $FFFF) }
endDataStructs

; Graphics selector $1C uses this bank-local frame directory.
; Shared by Blat, Grave Bat.
dataStructs FrameDirectoryBlatWeapon: BankPointer count 13 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameBlatWeapon0A & $FFFF) }
  [11] = { offset = (FrameBlatWeapon0B & $FFFF) }
  [12] = { offset = (FrameBlatWeapon0B & $FFFF) }
endDataStructs

; Graphics selector $1D uses this bank-local frame directory.
; Shared by Bomb Bee, Buzz Bee.
dataStructs FrameDirectoryBuzzBeeWeapon: BankPointer count 26 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameBuzzBeeWeapon07 & $FFFF) }
  [8] = { offset = (FrameBuzzBeeWeapon07 & $FFFF) }
  [9] = { offset = (FrameBuzzBeeWeapon07 & $FFFF) }
  [10] = { offset = (FrameBuzzBeeWeapon0A & $FFFF) }
  [11] = { offset = (FrameBuzzBeeWeapon0B & $FFFF) }
  [12] = { offset = (FrameBuzzBeeWeapon0C & $FFFF) }
  [13] = { offset = (FrameBuzzBeeWeapon0D & $FFFF) }
  [14] = { offset = (FrameBuzzBeeWeapon07 & $FFFF) }
  [15] = { offset = (FrameBuzzBeeWeapon0F & $FFFF) }
  [16] = { offset = (FrameBuzzBeeWeapon10 & $FFFF) }
  [17] = { offset = (FrameBuzzBeeWeapon11 & $FFFF) }
  [18] = { offset = (FrameBuzzBeeWeapon12 & $FFFF) }
  [19] = { offset = (FrameBuzzBeeWeapon13 & $FFFF) }
  [20] = { offset = (FrameBuzzBeeWeapon14 & $FFFF) }
  [21] = { offset = (FrameBuzzBeeWeapon15 & $FFFF) }
  [22] = { offset = (FrameBuzzBeeWeapon16 & $FFFF) }
  [23] = { offset = (FrameBuzzBeeWeapon17 & $FFFF) }
  [24] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [25] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $1E uses this bank-local frame directory.
dataStructs FrameDirectoryEggatriceWeapon: BankPointer count 17 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameEggatriceWeapon07 & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameEggatriceWeapon0F & $FFFF) }
  [16] = { offset = (FrameEggatriceWeapon10 & $FFFF) }
endDataStructs

; Graphics selector $1F uses this bank-local frame directory.
dataStructs FrameDirectoryWeaponSet1F: BankPointer count 22 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSet1FPose05 & $FFFF) }
  [6] = { offset = (FrameWeaponSet1FPose05 & $FFFF) }
  [7] = { offset = (FrameWeaponSet1FPose07 & $FFFF) }
  [8] = { offset = (FrameWeaponSet1FPose08 & $FFFF) }
  [9] = { offset = (FrameWeaponSet1FPose09 & $FFFF) }
  [10] = { offset = (FrameWeaponSet1FPose0A & $FFFF) }
  [11] = { offset = (FrameWeaponSet1FPose0B & $FFFF) }
  [12] = { offset = (FrameWeaponSet1FPose0C & $FFFF) }
  [13] = { offset = (FrameWeaponSet1FPose0D & $FFFF) }
  [14] = { offset = (FrameWeaponSet1FPose05 & $FFFF) }
  [15] = { offset = (FrameWeaponSet1FPose05 & $FFFF) }
  [16] = { offset = (FrameWeaponSet1FPose07 & $FFFF) }
  [17] = { offset = (FrameWeaponSet1FPose08 & $FFFF) }
  [18] = { offset = (FrameWeaponSet1FPose0C & $FFFF) }
  [19] = { offset = (FrameWeaponSet1FPose0D & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $20 uses this bank-local frame directory.
; Shared by Captain Duck, Mad Mallard.
dataStructs FrameDirectoryMadMallardWeapon: BankPointer count 59 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [24] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [25] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [26] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameMadMallardWeapon1C & $FFFF) }
  [29] = { offset = (FrameMadMallardWeapon1D & $FFFF) }
  [30] = { offset = (FrameMadMallardWeapon1E & $FFFF) }
  [31] = { offset = (FrameMadMallardWeapon1F & $FFFF) }
  [32] = { offset = (FrameMadMallardWeapon20 & $FFFF) }
  [33] = { offset = (FrameMadMallardWeapon21 & $FFFF) }
  [34] = { offset = (FrameMadMallardWeapon22 & $FFFF) }
  [35] = { offset = (FrameMadMallardWeapon23 & $FFFF) }
  [36] = { offset = (FrameMadMallardWeapon24 & $FFFF) }
  [37] = { offset = (FrameMadMallardWeapon25 & $FFFF) }
  [38] = { offset = (FrameMadMallardWeapon26 & $FFFF) }
  [39] = { offset = (FrameMadMallardWeapon27 & $FFFF) }
  [40] = { offset = (FrameMadMallardWeapon28 & $FFFF) }
  [41] = { offset = (FrameMadMallardWeapon29 & $FFFF) }
  [42] = { offset = (FrameMadMallardWeapon2A & $FFFF) }
  [43] = { offset = (FrameMadMallardWeapon2B & $FFFF) }
  [44] = { offset = (FrameMadMallardWeapon2C & $FFFF) }
  [45] = { offset = (FrameMadMallardWeapon2D & $FFFF) }
  [46] = { offset = (FrameMadMallardWeapon2E & $FFFF) }
  [47] = { offset = (FrameMadMallardWeapon2F & $FFFF) }
  [48] = { offset = (FrameMadMallardWeapon30 & $FFFF) }
  [49] = { offset = (FrameMadMallardWeapon31 & $FFFF) }
  [50] = { offset = (FrameMadMallardWeapon32 & $FFFF) }
  [51] = { offset = (FrameMadMallardWeapon33 & $FFFF) }
  [52] = { offset = (FrameMadMallardWeapon34 & $FFFF) }
  [53] = { offset = (FrameMadMallardWeapon35 & $FFFF) }
  [54] = { offset = (FrameMadMallardWeapon36 & $FFFF) }
  [55] = { offset = (FrameMadMallardWeapon37 & $FFFF) }
  [56] = { offset = (FrameMadMallardWeapon38 & $FFFF) }
  [57] = { offset = (FrameMadMallardWeapon39 & $FFFF) }
  [58] = { offset = (FrameMadMallardWeapon3A & $FFFF) }
endDataStructs

; Graphics selector $21 uses this bank-local frame directory.
; Shared by Metal Crab, Steamed Crab.
dataStructs FrameDirectorySteamedCrabWeapon: BankPointer count 44 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameSteamedCrabWeapon04 & $FFFF) }
  [5] = { offset = (FrameSteamedCrabWeapon05 & $FFFF) }
  [6] = { offset = (FrameSteamedCrabWeapon06 & $FFFF) }
  [7] = { offset = (FrameSteamedCrabWeapon07 & $FFFF) }
  [8] = { offset = (FrameSteamedCrabWeapon08 & $FFFF) }
  [9] = { offset = (FrameSteamedCrabWeapon09 & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameSteamedCrabWeapon0B & $FFFF) }
  [12] = { offset = (FrameSteamedCrabWeapon0C & $FFFF) }
  [13] = { offset = (FrameSteamedCrabWeapon0D & $FFFF) }
  [14] = { offset = (FrameSteamedCrabWeapon0E & $FFFF) }
  [15] = { offset = (FrameSteamedCrabWeapon0F & $FFFF) }
  [16] = { offset = (FrameSteamedCrabWeapon10 & $FFFF) }
  [17] = { offset = (FrameSteamedCrabWeapon11 & $FFFF) }
  [18] = { offset = (FrameSteamedCrabWeapon12 & $FFFF) }
  [19] = { offset = (FrameSteamedCrabWeapon13 & $FFFF) }
  [20] = { offset = (FrameSteamedCrabWeapon14 & $FFFF) }
  [21] = { offset = (FrameSteamedCrabWeapon15 & $FFFF) }
  [22] = { offset = (FrameSteamedCrabWeapon16 & $FFFF) }
  [23] = { offset = (FrameSteamedCrabWeapon17 & $FFFF) }
  [24] = { offset = (FrameSteamedCrabWeapon18 & $FFFF) }
  [25] = { offset = (FrameSteamedCrabWeapon19 & $FFFF) }
  [26] = { offset = (FrameSteamedCrabWeapon1A & $FFFF) }
  [27] = { offset = (FrameSteamedCrabWeapon1B & $FFFF) }
  [28] = { offset = (FrameSteamedCrabWeapon1C & $FFFF) }
  [29] = { offset = (FrameSteamedCrabWeapon1D & $FFFF) }
  [30] = { offset = (FrameSteamedCrabWeapon1E & $FFFF) }
  [31] = { offset = (FrameSteamedCrabWeapon1F & $FFFF) }
  [32] = { offset = (FrameSteamedCrabWeapon20 & $FFFF) }
  [33] = { offset = (FrameSteamedCrabWeapon21 & $FFFF) }
  [34] = { offset = (FrameSteamedCrabWeapon22 & $FFFF) }
  [35] = { offset = (FrameSteamedCrabWeapon23 & $FFFF) }
  [36] = { offset = (FrameSteamedCrabWeapon24 & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [41] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [42] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [43] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selectors $22, $43 index this bank-local frame directory.
; Shared by Fiend Head, Fierce Head.
dataStructs FrameDirectoryFierceHeadWeapon: BankPointer count 35 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameFierceHeadWeapon05 & $FFFF) }
  [6] = { offset = (FrameFierceHeadWeapon06 & $FFFF) }
  [7] = { offset = (FrameFierceHeadWeapon07 & $FFFF) }
  [8] = { offset = (FrameFierceHeadWeapon08 & $FFFF) }
  [9] = { offset = (FrameFierceHeadWeapon09 & $FFFF) }
  [10] = { offset = (FrameFierceHeadWeapon0A & $FFFF) }
  [11] = { offset = (FrameFierceHeadWeapon0B & $FFFF) }
  [12] = { offset = (FrameFierceHeadWeapon0C & $FFFF) }
  [13] = { offset = (FrameFierceHeadWeapon0D & $FFFF) }
  [14] = { offset = (FrameFierceHeadWeapon0E & $FFFF) }
  [15] = { offset = (FrameFierceHeadWeapon0F & $FFFF) }
  [16] = { offset = (FrameFierceHeadWeapon10 & $FFFF) }
  [17] = { offset = (FrameFierceHeadWeapon11 & $FFFF) }
  [18] = { offset = (FrameFierceHeadWeapon12 & $FFFF) }
  [19] = { offset = (FrameFierceHeadWeapon13 & $FFFF) }
  [20] = { offset = (FrameFierceHeadWeapon14 & $FFFF) }
  [21] = { offset = (FrameFierceHeadWeapon15 & $FFFF) }
  [22] = { offset = (FrameFierceHeadWeapon16 & $FFFF) }
  [23] = { offset = (FrameFierceHeadWeapon17 & $FFFF) }
  [24] = { offset = (FrameFierceHeadWeapon18 & $FFFF) }
  [25] = { offset = (FrameFierceHeadWeapon19 & $FFFF) }
  [26] = { offset = (FrameFierceHeadWeapon1A & $FFFF) }
  [27] = { offset = (FrameFierceHeadWeapon1B & $FFFF) }
  [28] = { offset = (FrameFierceHeadWeapon1C & $FFFF) }
  [29] = { offset = (FrameFierceHeadWeapon1D & $FFFF) }
  [30] = { offset = (FrameFierceHeadWeapon1E & $FFFF) }
  [31] = { offset = (FrameFierceHeadWeapon1F & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $23 uses this bank-local frame directory.
; Shared by Eggplant Man, Tomato Man.
dataStructs FrameDirectoryTomatoManWeapon: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $24 uses this bank-local frame directory.
; Shared by Doom Sword, Evil Sword.
dataStructs FrameDirectoryEvilSwordWeapon: BankPointer count 14 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameEvilSwordWeapon06 & $FFFF) }
  [7] = { offset = (FrameEvilSwordWeapon07 & $FFFF) }
  [8] = { offset = (FrameEvilSwordWeapon08 & $FFFF) }
  [9] = { offset = (FrameEvilSwordWeapon06 & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameEvilSwordWeapon06 & $FFFF) }
endDataStructs

; Graphics selector $25 uses this bank-local frame directory.
; Shared by Eye Spy, Wizard Eye.
dataStructs FrameDirectoryEyeSpyWeapon: BankPointer count 44 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [12] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [13] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [14] = { offset = (FrameEyeSpyWeapon0E & $FFFF) }
  [15] = { offset = (FrameEyeSpyWeapon0E & $FFFF) }
  [16] = { offset = (FrameEyeSpyWeapon0E & $FFFF) }
  [17] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [18] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [19] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [20] = { offset = (FrameWeepyEyeWeapon17 & $FFFF) }
  [21] = { offset = (FrameWeepyEyeWeapon18 & $FFFF) }
  [22] = { offset = (FrameWeepyEyeWeapon19 & $FFFF) }
  [23] = { offset = (FrameWeepyEyeWeapon1A & $FFFF) }
  [24] = { offset = (FrameWeepyEyeWeapon1B & $FFFF) }
  [25] = { offset = (FrameWeepyEyeWeapon1C & $FFFF) }
  [26] = { offset = (FrameWeepyEyeWeapon1D & $FFFF) }
  [27] = { offset = (FrameWeepyEyeWeapon1E & $FFFF) }
  [28] = { offset = (FrameWeepyEyeWeapon29 & $FFFF) }
  [29] = { offset = (FrameWeepyEyeWeapon2A & $FFFF) }
  [30] = { offset = (FrameWeepyEyeWeapon2B & $FFFF) }
  [31] = { offset = (FrameWeepyEyeWeapon2C & $FFFF) }
  [32] = { offset = (FrameWeepyEyeWeapon2D & $FFFF) }
  [33] = { offset = (FrameWeepyEyeWeapon2E & $FFFF) }
  [34] = { offset = (FrameWeepyEyeWeapon2F & $FFFF) }
  [35] = { offset = (FrameWeepyEyeWeapon1F & $FFFF) }
  [36] = { offset = (FrameWeepyEyeWeapon20 & $FFFF) }
  [37] = { offset = (FrameWeepyEyeWeapon21 & $FFFF) }
  [38] = { offset = (FrameWeepyEyeWeapon22 & $FFFF) }
  [39] = { offset = (FrameWeepyEyeWeapon23 & $FFFF) }
  [40] = { offset = (FrameWeepyEyeWeapon24 & $FFFF) }
  [41] = { offset = (FrameWeepyEyeWeapon25 & $FFFF) }
  [42] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
  [43] = { offset = (FrameEyeSpyWeapon0B & $FFFF) }
endDataStructs

; Graphics selector $26 uses this bank-local frame directory.
; Shared by Kimono Bird, Kimono Wizard.
dataStructs FrameDirectoryKimonoBirdWeapon: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $27 uses this bank-local frame directory.
; Shared by Dark Funk, La Funk.
dataStructs FrameDirectoryDarkFunkWeapon: BankPointer count 31 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameDarkFunkWeapon13 & $FFFF) }
  [20] = { offset = (FrameDarkFunkWeapon14 & $FFFF) }
  [21] = { offset = (FrameDarkFunkWeapon15 & $FFFF) }
  [22] = { offset = (FrameDarkFunkWeapon16 & $FFFF) }
  [23] = { offset = (FrameDarkFunkWeapon17 & $FFFF) }
  [24] = { offset = (FrameDarkFunkWeapon18 & $FFFF) }
  [25] = { offset = (FrameDarkFunkWeapon13 & $FFFF) }
  [26] = { offset = (FrameDarkFunkWeapon14 & $FFFF) }
  [27] = { offset = (FrameDarkFunkWeapon15 & $FFFF) }
  [28] = { offset = (FrameDarkFunkWeapon16 & $FFFF) }
  [29] = { offset = (FrameDarkFunkWeapon17 & $FFFF) }
  [30] = { offset = (FrameDarkFunkWeapon18 & $FFFF) }
endDataStructs

; Graphics selectors $28, $44 index this bank-local frame directory.
; Shared by Dinofish, Iffish.
dataStructs FrameDirectoryIffishWeapon: BankPointer count 78 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [18] = { offset = (FrameIffishWeapon12 & $FFFF) }
  [19] = { offset = (FrameIffishWeapon12 & $FFFF) }
  [20] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [21] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [22] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [23] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [24] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [25] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [26] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [27] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [28] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [29] = { offset = (FrameIffishWeapon1D & $FFFF) }
  [30] = { offset = (FrameIffishWeapon1E & $FFFF) }
  [31] = { offset = (FrameIffishWeapon1F & $FFFF) }
  [32] = { offset = (FrameIffishWeapon20 & $FFFF) }
  [33] = { offset = (FrameIffishWeapon21 & $FFFF) }
  [34] = { offset = (FrameIffishWeapon22 & $FFFF) }
  [35] = { offset = (FrameIffishWeapon23 & $FFFF) }
  [36] = { offset = (FrameIffishWeapon24 & $FFFF) }
  [37] = { offset = (FrameIffishWeapon25 & $FFFF) }
  [38] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [39] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [40] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [41] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [42] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [43] = { offset = (FrameIffishWeapon11 & $FFFF) }
  [44] = { offset = (FrameIffishWeapon2C & $FFFF) }
  [45] = { offset = (FrameIffishWeapon2D & $FFFF) }
  [46] = { offset = (FrameIffishWeapon2E & $FFFF) }
  [47] = { offset = (FrameIffishWeapon2F & $FFFF) }
  [48] = { offset = (FrameIffishWeapon30 & $FFFF) }
  [49] = { offset = (FrameIffishWeapon31 & $FFFF) }
  [50] = { offset = (FrameIffishWeapon32 & $FFFF) }
  [51] = { offset = (FrameIffishWeapon33 & $FFFF) }
  [52] = { offset = (FrameIffishWeapon34 & $FFFF) }
  [53] = { offset = (FrameIffishWeapon35 & $FFFF) }
  [54] = { offset = (FrameIffishWeapon36 & $FFFF) }
  [55] = { offset = (FrameIffishWeapon37 & $FFFF) }
  [56] = { offset = (FrameIffishWeapon38 & $FFFF) }
  [57] = { offset = (FrameIffishWeapon39 & $FFFF) }
  [58] = { offset = (FrameIffishWeapon3A & $FFFF) }
  [59] = { offset = (FrameIffishWeapon3B & $FFFF) }
  [60] = { offset = (FrameIffishWeapon3C & $FFFF) }
  [61] = { offset = (FrameIffishWeapon3D & $FFFF) }
  [62] = { offset = (FrameIffishWeapon3E & $FFFF) }
  [63] = { offset = (FrameIffishWeapon3F & $FFFF) }
  [64] = { offset = (FrameIffishWeapon40 & $FFFF) }
  [65] = { offset = (FrameIffishWeapon41 & $FFFF) }
  [66] = { offset = (FrameIffishWeapon42 & $FFFF) }
  [67] = { offset = (FrameIffishWeapon43 & $FFFF) }
  [68] = { offset = (FrameIffishWeapon44 & $FFFF) }
  [69] = { offset = (FrameIffishWeapon45 & $FFFF) }
  [70] = { offset = (FrameIffishWeapon46 & $FFFF) }
  [71] = { offset = (FrameIffishWeapon47 & $FFFF) }
  [72] = { offset = (FrameIffishWeapon48 & $FFFF) }
  [73] = { offset = (FrameIffishWeapon49 & $FFFF) }
  [74] = { offset = (FrameIffishWeapon4A & $FFFF) }
  [75] = { offset = (FrameIffishWeapon4B & $FFFF) }
  [76] = { offset = (FrameIffishWeapon4C & $FFFF) }
  [77] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $29 uses this bank-local frame directory.
; Shared by Ghost, Specter.
dataStructs FrameDirectorySpecterWeapon: BankPointer count 14 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selectors $2A, $46 index this bank-local frame directory.
; Shared by Goblin, Kid Goblin, Ma Goblin.
dataStructs FrameDirectoryKidGoblinWeapon: BankPointer count 46 firstindex 0
  [0] = { offset = (FrameKidGoblinWeapon00 & $FFFF) }
  [1] = { offset = (FrameKidGoblinWeapon01 & $FFFF) }
  [2] = { offset = (FrameKidGoblinWeapon02 & $FFFF) }
  [3] = { offset = (FrameKidGoblinWeapon03 & $FFFF) }
  [4] = { offset = (FrameKidGoblinWeapon04 & $FFFF) }
  [5] = { offset = (FrameKidGoblinWeapon05 & $FFFF) }
  [6] = { offset = (FrameKidGoblinWeapon06 & $FFFF) }
  [7] = { offset = (FrameKidGoblinWeapon07 & $FFFF) }
  [8] = { offset = (FrameKidGoblinWeapon08 & $FFFF) }
  [9] = { offset = (FrameKidGoblinWeapon00 & $FFFF) }
  [10] = { offset = (FrameKidGoblinWeapon01 & $FFFF) }
  [11] = { offset = (FrameKidGoblinWeapon02 & $FFFF) }
  [12] = { offset = (FrameKidGoblinWeapon03 & $FFFF) }
  [13] = { offset = (FrameKidGoblinWeapon04 & $FFFF) }
  [14] = { offset = (FrameKidGoblinWeapon05 & $FFFF) }
  [15] = { offset = (FrameKidGoblinWeapon06 & $FFFF) }
  [16] = { offset = (FrameKidGoblinWeapon07 & $FFFF) }
  [17] = { offset = (FrameKidGoblinWeapon08 & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameKidGoblinWeapon13 & $FFFF) }
  [20] = { offset = (FrameKidGoblinWeapon14 & $FFFF) }
  [21] = { offset = (FrameKidGoblinWeapon15 & $FFFF) }
  [22] = { offset = (FrameKidGoblinWeapon16 & $FFFF) }
  [23] = { offset = (FrameKidGoblinWeapon17 & $FFFF) }
  [24] = { offset = (FrameKidGoblinWeapon18 & $FFFF) }
  [25] = { offset = (FrameKidGoblinWeapon19 & $FFFF) }
  [26] = { offset = (FrameKidGoblinWeapon1A & $FFFF) }
  [27] = { offset = (FrameKidGoblinWeapon1A & $FFFF) }
  [28] = { offset = (FrameKidGoblinWeapon1A & $FFFF) }
  [29] = { offset = (FrameKidGoblinWeapon1D & $FFFF) }
  [30] = { offset = (FrameKidGoblinWeapon1E & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameKidGoblinWeapon21 & $FFFF) }
  [34] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [35] = { offset = (FrameKidGoblinWeapon23 & $FFFF) }
  [36] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [37] = { offset = (FrameKidGoblinWeapon25 & $FFFF) }
  [38] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [39] = { offset = (FrameKidGoblinWeapon27 & $FFFF) }
  [40] = { offset = (FrameKidGoblinWeapon28 & $FFFF) }
  [41] = { offset = (FrameKidGoblinWeapon29 & $FFFF) }
  [42] = { offset = (FrameKidGoblinWeapon1E & $FFFF) }
  [43] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [44] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $2B uses this bank-local frame directory.
dataStructs FrameDirectoryMarmablueWeapon: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameMarmablueWeapon0A & $FFFF) }
  [11] = { offset = (FrameMarmablueWeapon0A & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $2C uses this bank-local frame directory.
dataStructs FrameDirectoryGriffinHandWeapon: BankPointer count 15 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameGriffinHandWeapon07 & $FFFF) }
  [8] = { offset = (FrameGriffinHandWeapon07 & $FFFF) }
  [9] = { offset = (FrameGriffinHandWeapon09 & $FFFF) }
  [10] = { offset = (FrameGriffinHandWeapon0A & $FFFF) }
  [11] = { offset = (FrameGriffinHandWeapon07 & $FFFF) }
  [12] = { offset = (FrameGriffinHandWeapon07 & $FFFF) }
  [13] = { offset = (FrameGriffinHandWeapon07 & $FFFF) }
  [14] = { offset = (FrameGriffinHandWeapon07 & $FFFF) }
endDataStructs

; Graphics selector $2D uses this bank-local frame directory.
; Shared by Blue Drop, Green Drop, Red Drop.
dataStructs FrameDirectoryGreenDropWeapon: BankPointer count 32 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameGreenDropWeapon11 & $FFFF) }
  [18] = { offset = (FrameGreenDropWeapon12 & $FFFF) }
  [19] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [20] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [21] = { offset = (FrameGreenDropWeapon15 & $FFFF) }
  [22] = { offset = (FrameGreenDropWeapon12 & $FFFF) }
  [23] = { offset = (FrameGreenDropWeapon17 & $FFFF) }
  [24] = { offset = (FrameGreenDropWeapon12 & $FFFF) }
  [25] = { offset = (FrameGreenDropWeapon17 & $FFFF) }
  [26] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [27] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [28] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [29] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [30] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
  [31] = { offset = (FrameGreenDropWeapon13 & $FFFF) }
endDataStructs

; Graphics selector $2E uses this bank-local frame directory.
; Shared by Emberman, Tsunami.
dataStructs FrameDirectoryEmbermanWeapon: BankPointer count 23 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameEmbermanWeapon09 & $FFFF) }
  [10] = { offset = (FrameEmbermanWeapon0A & $FFFF) }
  [11] = { offset = (FrameEmbermanWeapon09 & $FFFF) }
  [12] = { offset = (FrameEmbermanWeapon0A & $FFFF) }
  [13] = { offset = (FrameEmbermanWeapon09 & $FFFF) }
  [14] = { offset = (FrameEmbermanWeapon0A & $FFFF) }
  [15] = { offset = (FrameEmbermanWeapon0F & $FFFF) }
  [16] = { offset = (FrameEmbermanWeapon10 & $FFFF) }
  [17] = { offset = (FrameEmbermanWeapon0F & $FFFF) }
  [18] = { offset = (FrameEmbermanWeapon10 & $FFFF) }
  [19] = { offset = (FrameEmbermanWeapon0F & $FFFF) }
  [20] = { offset = (FrameEmbermanWeapon10 & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $45 uses this bank-local frame directory.
; Shared by Armored Man, Dark Knight, Terminator.
dataStructs FrameDirectoryArmoredManWeapon: BankPointer count 43 firstindex 0
  [0] = { offset = (FrameArmoredManWeapon00 & $FFFF) }
  [1] = { offset = (FrameArmoredManWeapon00 & $FFFF) }
  [2] = { offset = (FrameArmoredManWeapon02 & $FFFF) }
  [3] = { offset = (FrameArmoredManWeapon02 & $FFFF) }
  [4] = { offset = (FrameArmoredManWeapon04 & $FFFF) }
  [5] = { offset = (FrameArmoredManWeapon04 & $FFFF) }
  [6] = { offset = (FrameArmoredManWeapon00 & $FFFF) }
  [7] = { offset = (FrameArmoredManWeapon07 & $FFFF) }
  [8] = { offset = (FrameArmoredManWeapon08 & $FFFF) }
  [9] = { offset = (FrameArmoredManWeapon02 & $FFFF) }
  [10] = { offset = (FrameArmoredManWeapon0A & $FFFF) }
  [11] = { offset = (FrameArmoredManWeapon0B & $FFFF) }
  [12] = { offset = (FrameArmoredManWeapon04 & $FFFF) }
  [13] = { offset = (FrameArmoredManWeapon0D & $FFFF) }
  [14] = { offset = (FrameArmoredManWeapon0E & $FFFF) }
  [15] = { offset = (FrameArmoredManWeapon0F & $FFFF) }
  [16] = { offset = (FrameArmoredManWeapon10 & $FFFF) }
  [17] = { offset = (FrameArmoredManWeapon11 & $FFFF) }
  [18] = { offset = (FrameArmoredManWeapon12 & $FFFF) }
  [19] = { offset = (FrameArmoredManWeapon13 & $FFFF) }
  [20] = { offset = (FrameArmoredManWeapon14 & $FFFF) }
  [21] = { offset = (FrameArmoredManWeapon15 & $FFFF) }
  [22] = { offset = (FrameArmoredManWeapon16 & $FFFF) }
  [23] = { offset = (FrameArmoredManWeapon17 & $FFFF) }
  [24] = { offset = (FrameArmoredManWeapon18 & $FFFF) }
  [25] = { offset = (FrameArmoredManWeapon19 & $FFFF) }
  [26] = { offset = (FrameArmoredManWeapon1A & $FFFF) }
  [27] = { offset = (FrameArmoredManWeapon1B & $FFFF) }
  [28] = { offset = (FrameArmoredManWeapon1C & $FFFF) }
  [29] = { offset = (FrameArmoredManWeapon1D & $FFFF) }
  [30] = { offset = (FrameArmoredManWeapon1E & $FFFF) }
  [31] = { offset = (FrameArmoredManWeapon1F & $FFFF) }
  [32] = { offset = (FrameArmoredManWeapon20 & $FFFF) }
  [33] = { offset = (FrameArmoredManWeapon21 & $FFFF) }
  [34] = { offset = (FrameArmoredManWeapon22 & $FFFF) }
  [35] = { offset = (FrameArmoredManWeapon23 & $FFFF) }
  [36] = { offset = (FrameArmoredManWeapon24 & $FFFF) }
  [37] = { offset = (FrameArmoredManWeapon25 & $FFFF) }
  [38] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [39] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [40] = { offset = (FrameArmoredManWeapon28 & $FFFF) }
  [41] = { offset = (FrameArmoredManWeapon29 & $FFFF) }
  [42] = { offset = (FrameArmoredManWeapon2A & $FFFF) }
endDataStructs

; Graphics selector $2F uses this bank-local frame directory.
; Shared by Crawler, Metal Crawler.
dataStructs FrameDirectoryCrawlerWeapon: BankPointer count 46 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameCrawlerWeapon0C & $FFFF) }
  [13] = { offset = (FrameCrawlerWeapon0D & $FFFF) }
  [14] = { offset = (FrameCrawlerWeapon0E & $FFFF) }
  [15] = { offset = (FrameCrawlerWeapon0F & $FFFF) }
  [16] = { offset = (FrameCrawlerWeapon10 & $FFFF) }
  [17] = { offset = (FrameCrawlerWeapon11 & $FFFF) }
  [18] = { offset = (FrameCrawlerWeapon12 & $FFFF) }
  [19] = { offset = (FrameCrawlerWeapon13 & $FFFF) }
  [20] = { offset = (FrameCrawlerWeapon13 & $FFFF) }
  [21] = { offset = (FrameCrawlerWeapon15 & $FFFF) }
  [22] = { offset = (FrameCrawlerWeapon16 & $FFFF) }
  [23] = { offset = (FrameCrawlerWeapon17 & $FFFF) }
  [24] = { offset = (FrameCrawlerWeapon18 & $FFFF) }
  [25] = { offset = (FrameCrawlerWeapon19 & $FFFF) }
  [26] = { offset = (FrameCrawlerWeapon1A & $FFFF) }
  [27] = { offset = (FrameCrawlerWeapon1B & $FFFF) }
  [28] = { offset = (FrameCrawlerWeapon1C & $FFFF) }
  [29] = { offset = (FrameCrawlerWeapon1D & $FFFF) }
  [30] = { offset = (FrameCrawlerWeapon1E & $FFFF) }
  [31] = { offset = (FrameCrawlerWeapon1F & $FFFF) }
  [32] = { offset = (FrameCrawlerWeapon20 & $FFFF) }
  [33] = { offset = (FrameCrawlerWeapon21 & $FFFF) }
  [34] = { offset = (FrameCrawlerWeapon22 & $FFFF) }
  [35] = { offset = (FrameCrawlerWeapon23 & $FFFF) }
  [36] = { offset = (FrameCrawlerWeapon24 & $FFFF) }
  [37] = { offset = (FrameCrawlerWeapon25 & $FFFF) }
  [38] = { offset = (FrameCrawlerWeapon26 & $FFFF) }
  [39] = { offset = (FrameCrawlerWeapon27 & $FFFF) }
  [40] = { offset = (FrameCrawlerWeapon28 & $FFFF) }
  [41] = { offset = (FrameCrawlerWeapon29 & $FFFF) }
  [42] = { offset = (FrameCrawlerWeapon2A & $FFFF) }
  [43] = { offset = (FrameCrawlerWeapon2B & $FFFF) }
  [44] = { offset = (FrameCrawlerWeapon2C & $FFFF) }
  [45] = { offset = (FrameCrawlerWeapon2D & $FFFF) }
endDataStructs

; Graphics selector $30 uses this bank-local frame directory.
; Shared by Mystic Book, National Scar.
dataStructs FrameDirectoryMysticBookWeapon: BankPointer count 24 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameMysticBookWeapon0A & $FFFF) }
  [11] = { offset = (FrameMysticBookWeapon0B & $FFFF) }
  [12] = { offset = (FrameMysticBookWeapon0B & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $31 uses this bank-local frame directory.
dataStructs FrameDirectoryPolterChairWeapon: BankPointer count 19 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FramePolterChairWeapon0C & $FFFF) }
  [13] = { offset = (FramePolterChairWeapon0D & $FFFF) }
  [14] = { offset = (FramePolterChairWeapon0D & $FFFF) }
  [15] = { offset = (FramePolterChairWeapon0C & $FFFF) }
  [16] = { offset = (FramePolterChairWeapon0C & $FFFF) }
  [17] = { offset = (FramePolterChairWeapon0C & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $32 uses this bank-local frame directory.
; Shared by Mushboom, Mushgloom.
dataStructs FrameDirectoryMushboomWeapon: BankPointer count 37 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameMushboomWeapon15 & $FFFF) }
  [22] = { offset = (FrameMushboomWeapon15 & $FFFF) }
  [23] = { offset = (FrameMushboomWeapon15 & $FFFF) }
  [24] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [25] = { offset = (FrameMushboomWeapon19 & $FFFF) }
  [26] = { offset = (FrameMushboomWeapon1A & $FFFF) }
  [27] = { offset = (FrameMushboomWeapon1B & $FFFF) }
  [28] = { offset = (FrameMushboomWeapon1C & $FFFF) }
  [29] = { offset = (FrameMushboomWeapon1D & $FFFF) }
  [30] = { offset = (FrameMushboomWeapon1E & $FFFF) }
  [31] = { offset = (FrameMushboomWeapon1E & $FFFF) }
  [32] = { offset = (FrameMushboomWeapon1E & $FFFF) }
  [33] = { offset = (FrameMushboomWeapon1E & $FFFF) }
  [34] = { offset = (FrameMushboomWeapon1E & $FFFF) }
  [35] = { offset = (FrameMushboomWeapon1E & $FFFF) }
  [36] = { offset = (FrameMushboomWeapon1E & $FFFF) }
endDataStructs

; Graphics selector $33 uses this bank-local frame directory.
dataStructs FrameDirectoryMimicBoxWeapon: BankPointer count 19 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameMimicBoxWeapon0C & $FFFF) }
  [13] = { offset = (FrameMimicBoxWeapon0D & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameMimicBoxWeapon0D & $FFFF) }
  [16] = { offset = (FrameMimicBoxWeapon0D & $FFFF) }
  [17] = { offset = (FrameMimicBoxWeapon0D & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $34 uses this bank-local frame directory.
; Shared by Needlion, Pebbler.
dataStructs FrameDirectoryPebblerWeapon: BankPointer count 56 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [24] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [25] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [26] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [27] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [28] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [29] = { offset = (FramePebblerWeapon17 & $FFFF) }
  [30] = { offset = (FramePebblerWeapon1E & $FFFF) }
  [31] = { offset = (FramePebblerWeapon1F & $FFFF) }
  [32] = { offset = (FramePebblerWeapon20 & $FFFF) }
  [33] = { offset = (FramePebblerWeapon21 & $FFFF) }
  [34] = { offset = (FramePebblerWeapon22 & $FFFF) }
  [35] = { offset = (FramePebblerWeapon23 & $FFFF) }
  [36] = { offset = (FramePebblerWeapon24 & $FFFF) }
  [37] = { offset = (FramePebblerWeapon25 & $FFFF) }
  [38] = { offset = (FramePebblerWeapon26 & $FFFF) }
  [39] = { offset = (FramePebblerWeapon27 & $FFFF) }
  [40] = { offset = (FramePebblerWeapon27 & $FFFF) }
  [41] = { offset = (FramePebblerWeapon27 & $FFFF) }
  [42] = { offset = (FramePebblerWeapon27 & $FFFF) }
  [43] = { offset = (FramePebblerWeapon2B & $FFFF) }
  [44] = { offset = (FramePebblerWeapon2C & $FFFF) }
  [45] = { offset = (FramePebblerWeapon2D & $FFFF) }
  [46] = { offset = (FramePebblerWeapon2E & $FFFF) }
  [47] = { offset = (FramePebblerWeapon2F & $FFFF) }
  [48] = { offset = (FramePebblerWeapon30 & $FFFF) }
  [49] = { offset = (FramePebblerWeapon31 & $FFFF) }
  [50] = { offset = (FramePebblerWeapon32 & $FFFF) }
  [51] = { offset = (FramePebblerWeapon33 & $FFFF) }
  [52] = { offset = (FramePebblerWeapon34 & $FFFF) }
  [53] = { offset = (FramePebblerWeapon35 & $FFFF) }
  [54] = { offset = (FramePebblerWeapon36 & $FFFF) }
  [55] = { offset = (FramePebblerWeapon37 & $FFFF) }
endDataStructs

; Graphics selectors $35, $47 index this bank-local frame directory.
; Shared by Dark Ninja, Dark Stalker, Master Ninja.
dataStructs FrameDirectoryDarkNinjaWeapon: BankPointer count 46 firstindex 0
  [0] = { offset = (FrameDarkNinjaWeapon00 & $FFFF) }
  [1] = { offset = (FrameDarkNinjaWeapon01 & $FFFF) }
  [2] = { offset = (FrameDarkNinjaWeapon02 & $FFFF) }
  [3] = { offset = (FrameDarkNinjaWeapon03 & $FFFF) }
  [4] = { offset = (FrameDarkNinjaWeapon04 & $FFFF) }
  [5] = { offset = (FrameDarkNinjaWeapon05 & $FFFF) }
  [6] = { offset = (FrameDarkNinjaWeapon06 & $FFFF) }
  [7] = { offset = (FrameDarkNinjaWeapon07 & $FFFF) }
  [8] = { offset = (FrameDarkNinjaWeapon08 & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameDarkNinjaWeapon0A & $FFFF) }
  [11] = { offset = (FrameDarkNinjaWeapon0B & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameDarkNinjaWeapon0E & $FFFF) }
  [15] = { offset = (FrameDarkNinjaWeapon0F & $FFFF) }
  [16] = { offset = (FrameDarkNinjaWeapon10 & $FFFF) }
  [17] = { offset = (FrameDarkNinjaWeapon11 & $FFFF) }
  [18] = { offset = (FrameDarkNinjaWeapon12 & $FFFF) }
  [19] = { offset = (FrameDarkNinjaWeapon13 & $FFFF) }
  [20] = { offset = (FrameDarkNinjaWeapon14 & $FFFF) }
  [21] = { offset = (FrameDarkNinjaWeapon15 & $FFFF) }
  [22] = { offset = (FrameDarkNinjaWeapon16 & $FFFF) }
  [23] = { offset = (FrameDarkNinjaWeapon17 & $FFFF) }
  [24] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [25] = { offset = (FrameDarkNinjaWeapon19 & $FFFF) }
  [26] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [27] = { offset = (FrameDarkNinjaWeapon1B & $FFFF) }
  [28] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [29] = { offset = (FrameDarkNinjaWeapon1D & $FFFF) }
  [30] = { offset = (FrameDarkNinjaWeapon1E & $FFFF) }
  [31] = { offset = (FrameDarkNinjaWeapon1F & $FFFF) }
  [32] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [33] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [34] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [35] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [36] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [38] = { offset = (FrameDarkNinjaWeapon26 & $FFFF) }
  [39] = { offset = (FrameDarkNinjaWeapon27 & $FFFF) }
  [40] = { offset = (FrameDarkNinjaWeapon28 & $FFFF) }
  [41] = { offset = (FrameDarkNinjaWeapon0E & $FFFF) }
  [42] = { offset = (FrameDarkNinjaWeapon2A & $FFFF) }
  [43] = { offset = (FrameDarkNinjaWeapon2B & $FFFF) }
  [44] = { offset = (FrameDarkNinjaWeapon2C & $FFFF) }
  [45] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $18 uses this bank-local frame directory.
; Shared by Chobin Hood, Robin Foot.
dataStructs FrameDirectoryChobinHoodWeapon: BankPointer count 29 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [21] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [22] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [23] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [24] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [25] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [26] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [27] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [28] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
endDataStructs

; Graphics selector $37 uses this bank-local frame directory.
; Shared by Nitro Pumpkin, Pumpkin Bomb.
dataStructs FrameDirectoryPumpkinBombWeapon: BankPointer count 15 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $38 uses this bank-local frame directory.
; Shared by Rabite, Silktail.
dataStructs FrameDirectoryRabiteWeapon: BankPointer count 18 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameRabiteWeapon07 & $FFFF) }
  [8] = { offset = (FrameRabiteWeapon07 & $FFFF) }
  [9] = { offset = (FrameRabiteWeapon07 & $FFFF) }
  [10] = { offset = (FrameRabiteWeapon07 & $FFFF) }
  [11] = { offset = (FrameRabiteWeapon0B & $FFFF) }
  [12] = { offset = (FrameRabiteWeapon0C & $FFFF) }
  [13] = { offset = (FrameRabiteWeapon0D & $FFFF) }
  [14] = { offset = (FrameRabiteWeapon0E & $FFFF) }
  [15] = { offset = (FrameRabiteWeapon0F & $FFFF) }
  [16] = { offset = (FrameRabiteWeapon10 & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $39 uses this bank-local frame directory.
; Shared by Ice Thug, Water Thug.
dataStructs FrameDirectoryWaterThugWeapon: BankPointer count 38 firstindex 0
  [0] = { offset = (FrameWaterThugWeapon00 & $FFFF) }
  [1] = { offset = (FrameWaterThugWeapon01 & $FFFF) }
  [2] = { offset = (FrameWaterThugWeapon02 & $FFFF) }
  [3] = { offset = (FrameWaterThugWeapon03 & $FFFF) }
  [4] = { offset = (FrameWaterThugWeapon04 & $FFFF) }
  [5] = { offset = (FrameWaterThugWeapon05 & $FFFF) }
  [6] = { offset = (FrameWaterThugWeapon06 & $FFFF) }
  [7] = { offset = (FrameWaterThugWeapon07 & $FFFF) }
  [8] = { offset = (FrameWaterThugWeapon08 & $FFFF) }
  [9] = { offset = (FrameWaterThugWeapon00 & $FFFF) }
  [10] = { offset = (FrameWaterThugWeapon01 & $FFFF) }
  [11] = { offset = (FrameWaterThugWeapon02 & $FFFF) }
  [12] = { offset = (FrameWaterThugWeapon03 & $FFFF) }
  [13] = { offset = (FrameWaterThugWeapon04 & $FFFF) }
  [14] = { offset = (FrameWaterThugWeapon05 & $FFFF) }
  [15] = { offset = (FrameWaterThugWeapon06 & $FFFF) }
  [16] = { offset = (FrameWaterThugWeapon07 & $FFFF) }
  [17] = { offset = (FrameWaterThugWeapon08 & $FFFF) }
  [18] = { offset = (FrameWaterThugWeapon12 & $FFFF) }
  [19] = { offset = (FrameWaterThugWeapon13 & $FFFF) }
  [20] = { offset = (FrameWaterThugWeapon14 & $FFFF) }
  [21] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [22] = { offset = (FrameWaterThugWeapon16 & $FFFF) }
  [23] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [24] = { offset = (FrameWaterThugWeapon18 & $FFFF) }
  [25] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [26] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [29] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [30] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [31] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [32] = { offset = (FrameWaterThugWeapon20 & $FFFF) }
  [33] = { offset = (FrameWaterThugWeapon21 & $FFFF) }
  [34] = { offset = (FrameWaterThugWeapon22 & $FFFF) }
  [35] = { offset = (FrameWaterThugWeapon23 & $FFFF) }
  [36] = { offset = (FrameWaterThugWeapon24 & $FFFF) }
  [37] = { offset = (FrameWaterThugWeapon25 & $FFFF) }
endDataStructs

; Graphics selector $3A uses this bank-local frame directory.
; Shared by Sand Stinger, Steelpion.
dataStructs FrameDirectorySandStingerWeapon: BankPointer count 35 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameSandStingerWeapon07 & $FFFF) }
  [8] = { offset = (FrameSandStingerWeapon08 & $FFFF) }
  [9] = { offset = (FrameSandStingerWeapon09 & $FFFF) }
  [10] = { offset = (FrameSandStingerWeapon0A & $FFFF) }
  [11] = { offset = (FrameSandStingerWeapon0B & $FFFF) }
  [12] = { offset = (FrameSandStingerWeapon0C & $FFFF) }
  [13] = { offset = (FrameSandStingerWeapon0D & $FFFF) }
  [14] = { offset = (FrameSandStingerWeapon0E & $FFFF) }
  [15] = { offset = (FrameSandStingerWeapon0F & $FFFF) }
  [16] = { offset = (FrameSandStingerWeapon10 & $FFFF) }
  [17] = { offset = (FrameSandStingerWeapon11 & $FFFF) }
  [18] = { offset = (FrameSandStingerWeapon12 & $FFFF) }
  [19] = { offset = (FrameSandStingerWeapon13 & $FFFF) }
  [20] = { offset = (FrameSandStingerWeapon14 & $FFFF) }
  [21] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [22] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [23] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [24] = { offset = (FrameSandStingerWeapon07 & $FFFF) }
  [25] = { offset = (FrameSandStingerWeapon08 & $FFFF) }
  [26] = { offset = (FrameSandStingerWeapon1A & $FFFF) }
  [27] = { offset = (FrameSandStingerWeapon1B & $FFFF) }
  [28] = { offset = (FrameSandStingerWeapon1C & $FFFF) }
  [29] = { offset = (FrameSandStingerWeapon1D & $FFFF) }
  [30] = { offset = (FrameSandStingerWeapon1E & $FFFF) }
  [31] = { offset = (FrameSandStingerWeapon1F & $FFFF) }
  [32] = { offset = (FrameSandStingerWeapon20 & $FFFF) }
  [33] = { offset = (FrameSandStingerWeapon21 & $FFFF) }
  [34] = { offset = (FrameSandStingerWeapon22 & $FFFF) }
endDataStructs

; Graphics selector $3B uses this bank-local frame directory.
dataStructs FrameDirectorySpiderLegsWeapon: BankPointer count 15 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameSpiderLegsWeapon07 & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selectors $3C, $42 index this bank-local frame directory.
; Shared by Gremlin, Imp.
dataStructs FrameDirectoryImpWeapon: BankPointer count 32 firstindex 0
  [0] = { offset = (FrameImpWeapon00 & $FFFF) }
  [1] = { offset = (FrameImpWeapon01 & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameImpWeapon0A & $FFFF) }
  [11] = { offset = (FrameWeaponSharedBlankTiles & $FFFF) }
  [12] = { offset = (FrameImpWeapon0C & $FFFF) }
  [13] = { offset = (FrameImpWeapon0D & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameDarkFunkWeapon13 & $FFFF) }
  [16] = { offset = (FrameDarkFunkWeapon14 & $FFFF) }
  [17] = { offset = (FrameDarkFunkWeapon15 & $FFFF) }
  [18] = { offset = (FrameDarkFunkWeapon16 & $FFFF) }
  [19] = { offset = (FrameDarkFunkWeapon17 & $FFFF) }
  [20] = { offset = (FrameDarkFunkWeapon18 & $FFFF) }
  [21] = { offset = (FrameDarkFunkWeapon13 & $FFFF) }
  [22] = { offset = (FrameDarkFunkWeapon14 & $FFFF) }
  [23] = { offset = (FrameDarkFunkWeapon15 & $FFFF) }
  [24] = { offset = (FrameDarkFunkWeapon16 & $FFFF) }
  [25] = { offset = (FrameDarkFunkWeapon17 & $FFFF) }
  [26] = { offset = (FrameDarkFunkWeapon18 & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameImpWeapon1C & $FFFF) }
  [29] = { offset = (FrameImpWeapon1D & $FFFF) }
  [30] = { offset = (FrameImpWeapon00 & $FFFF) }
  [31] = { offset = (FrameImpWeapon01 & $FFFF) }
endDataStructs

; Graphics selector $3D uses this bank-local frame directory.
; Shared by Shellblast, Turtlance.
dataStructs FrameDirectoryShellblastWeapon: BankPointer count 38 firstindex 0
  [0] = { offset = (FrameShellblastWeapon00 & $FFFF) }
  [1] = { offset = (FrameShellblastWeapon01 & $FFFF) }
  [2] = { offset = (FrameShellblastWeapon02 & $FFFF) }
  [3] = { offset = (FrameShellblastWeapon03 & $FFFF) }
  [4] = { offset = (FrameShellblastWeapon04 & $FFFF) }
  [5] = { offset = (FrameShellblastWeapon05 & $FFFF) }
  [6] = { offset = (FrameShellblastWeapon06 & $FFFF) }
  [7] = { offset = (FrameShellblastWeapon07 & $FFFF) }
  [8] = { offset = (FrameShellblastWeapon08 & $FFFF) }
  [9] = { offset = (FrameShellblastWeapon00 & $FFFF) }
  [10] = { offset = (FrameShellblastWeapon01 & $FFFF) }
  [11] = { offset = (FrameShellblastWeapon02 & $FFFF) }
  [12] = { offset = (FrameShellblastWeapon03 & $FFFF) }
  [13] = { offset = (FrameShellblastWeapon04 & $FFFF) }
  [14] = { offset = (FrameShellblastWeapon05 & $FFFF) }
  [15] = { offset = (FrameShellblastWeapon06 & $FFFF) }
  [16] = { offset = (FrameShellblastWeapon07 & $FFFF) }
  [17] = { offset = (FrameShellblastWeapon08 & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameShellblastWeapon14 & $FFFF) }
  [21] = { offset = (FrameShellblastWeapon14 & $FFFF) }
  [22] = { offset = (FrameShellblastWeapon16 & $FFFF) }
  [23] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [24] = { offset = (FrameShellblastWeapon16 & $FFFF) }
  [25] = { offset = (FrameShellblastWeapon16 & $FFFF) }
  [26] = { offset = (FrameShellblastWeapon16 & $FFFF) }
  [27] = { offset = (FrameShellblastWeapon16 & $FFFF) }
  [28] = { offset = (FrameShellblastWeapon1C & $FFFF) }
  [29] = { offset = (FrameShellblastWeapon1D & $FFFF) }
  [30] = { offset = (FrameShellblastWeapon1E & $FFFF) }
  [31] = { offset = (FrameShellblastWeapon1F & $FFFF) }
  [32] = { offset = (FrameShellblastWeapon20 & $FFFF) }
  [33] = { offset = (FrameShellblastWeapon21 & $FFFF) }
  [34] = { offset = (FrameShellblastWeapon14 & $FFFF) }
  [35] = { offset = (FrameShellblastWeapon14 & $FFFF) }
  [36] = { offset = (FrameShellblastWeapon24 & $FFFF) }
  [37] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
endDataStructs

; Graphics selector $3E uses this bank-local frame directory.
dataStructs FrameDirectoryChessKnightWeapon: BankPointer count 20 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameChessKnightWeapon0F & $FFFF) }
  [16] = { offset = (FrameChessKnightWeapon0F & $FFFF) }
  [17] = { offset = (FrameChessKnightWeapon0F & $FFFF) }
  [18] = { offset = (FrameChessKnightWeapon0F & $FFFF) }
  [19] = { offset = (FrameChessKnightWeapon0F & $FFFF) }
endDataStructs

; Graphics selector $3F uses this bank-local frame directory.
; Shared by Werewolf, Wolf Lord.
dataStructs FrameDirectoryWerewolfWeapon: BankPointer count 47 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [18] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [19] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [20] = { offset = (FrameWerewolfWeapon14 & $FFFF) }
  [21] = { offset = (FrameWerewolfWeapon15 & $FFFF) }
  [22] = { offset = (FrameWerewolfWeapon16 & $FFFF) }
  [23] = { offset = (FrameWerewolfWeapon17 & $FFFF) }
  [24] = { offset = (FrameWerewolfWeapon18 & $FFFF) }
  [25] = { offset = (FrameWerewolfWeapon19 & $FFFF) }
  [26] = { offset = (FrameWerewolfWeapon1A & $FFFF) }
  [27] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [28] = { offset = (FrameWerewolfWeapon1C & $FFFF) }
  [29] = { offset = (FrameWerewolfWeapon1D & $FFFF) }
  [30] = { offset = (FrameWerewolfWeapon1D & $FFFF) }
  [31] = { offset = (FrameWerewolfWeapon1F & $FFFF) }
  [32] = { offset = (FrameWerewolfWeapon20 & $FFFF) }
  [33] = { offset = (FrameWerewolfWeapon21 & $FFFF) }
  [34] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [35] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [36] = { offset = (FrameWerewolfWeapon24 & $FFFF) }
  [37] = { offset = (FrameWerewolfWeapon25 & $FFFF) }
  [38] = { offset = (FrameWerewolfWeapon24 & $FFFF) }
  [39] = { offset = (FrameWerewolfWeapon14 & $FFFF) }
  [40] = { offset = (FrameWerewolfWeapon28 & $FFFF) }
  [41] = { offset = (FrameWerewolfWeapon29 & $FFFF) }
  [42] = { offset = (FrameWerewolfWeapon2A & $FFFF) }
  [43] = { offset = (FrameWerewolfWeapon2B & $FFFF) }
  [44] = { offset = (FrameWerewolfWeapon2C & $FFFF) }
  [45] = { offset = (FrameWerewolfWeapon2B & $FFFF) }
  [46] = { offset = (FrameWerewolfWeapon2E & $FFFF) }
endDataStructs

; Graphics selector $40 uses this bank-local frame directory.
; Shared by Beast Zombie, Heck Hound, Howler.
dataStructs FrameDirectoryHowlerWeapon: BankPointer count 26 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameHowlerWeapon0E & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameHowlerWeapon11 & $FFFF) }
  [18] = { offset = (FrameHowlerWeapon12 & $FFFF) }
  [19] = { offset = (FrameHowlerWeapon11 & $FFFF) }
  [20] = { offset = (FrameHowlerWeapon14 & $FFFF) }
  [21] = { offset = (FrameHowlerWeapon15 & $FFFF) }
  [22] = { offset = (FrameHowlerWeapon16 & $FFFF) }
  [23] = { offset = (FrameHowlerWeapon11 & $FFFF) }
  [24] = { offset = (FrameHowlerWeapon18 & $FFFF) }
  [25] = { offset = (FrameHowlerWeapon11 & $FFFF) }
endDataStructs

; Graphics selector $41 uses this bank-local frame directory.
; Shared by Ghoul, Zombie.
dataStructs FrameDirectoryZombieWeapon: BankPointer count 44 firstindex 0
  [0] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [1] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [2] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [3] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [4] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [5] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [6] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [7] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [8] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [9] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [10] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [11] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [12] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [13] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [14] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [15] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [16] = { offset = (FrameWeaponSharedEmpty & $FFFF) }
  [17] = { offset = (FrameZombieWeapon11 & $FFFF) }
  [18] = { offset = (FrameZombieWeapon12 & $FFFF) }
  [19] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [20] = { offset = (FrameZombieWeapon14 & $FFFF) }
  [21] = { offset = (FrameZombieWeapon15 & $FFFF) }
  [22] = { offset = (FrameZombieWeapon16 & $FFFF) }
  [23] = { offset = (FrameZombieWeapon17 & $FFFF) }
  [24] = { offset = (FrameZombieWeapon14 & $FFFF) }
  [25] = { offset = (FrameZombieWeapon19 & $FFFF) }
  [26] = { offset = (FrameFierceHeadWeapon09 & $FFFF) }
  [27] = { offset = (FrameFierceHeadWeapon0A & $FFFF) }
  [28] = { offset = (FrameFierceHeadWeapon0B & $FFFF) }
  [29] = { offset = (FrameFierceHeadWeapon0C & $FFFF) }
  [30] = { offset = (FrameFierceHeadWeapon0D & $FFFF) }
  [31] = { offset = (FrameFierceHeadWeapon0E & $FFFF) }
  [32] = { offset = (FrameFierceHeadWeapon0F & $FFFF) }
  [33] = { offset = (FrameFierceHeadWeapon10 & $FFFF) }
  [34] = { offset = (FrameFierceHeadWeapon11 & $FFFF) }
  [35] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [36] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [37] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [38] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [39] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [40] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [41] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [42] = { offset = (FrameZombieWeapon13 & $FFFF) }
  [43] = { offset = (FrameZombieWeapon13 & $FFFF) }
endDataStructs

WeaponFrameAllocationTrailingFF:
  fillWith($FF, $017E)
  includeAsset("../assets/images/packed-d4/weapon-d44d10.png", "som.tile.packed3bpp", tiles: 40, symbols: {
    WeaponTilesBuzzBee: { region: "WeaponTilesBuzzBee", offset: 0, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/effect-d450d0.png", "som.tile.packed3bpp", tiles: 179)

  includeAsset("../assets/images/packed-d4/effect-d46198.png", "som.tile.packed3bpp", tiles: 64, symbols: {
    WeaponTilesSet0E: { region: "WeaponTilesSet0E", offset: 576, size: 0 }
  })

  includeAsset("../assets/images/packed-d4/effect-d46798.png", "som.tile.packed3bpp", tiles: 63)

; One eight-row tile with three interleaved plane bytes per row. Spell and item loaders share it.
PackedEffectTile0490:
  includeAsset("../assets/images/packed-d4/effect-d46d80.png", "som.tile.packed3bpp", tiles: 1)
  includeAsset("../assets/images/packed-d4/effect-d46d98.png", "som.tile.packed3bpp", tiles: 48)

StoredPackedEffectTile4C1:
  includeAsset("../assets/images/packed-d4/effect-d47218.png", "som.tile.packed3bpp", tiles: 1)

StoredPackedEffectTile4C2:
  includeAsset("../assets/images/packed-d4/effect-d47230.png", "som.tile.packed3bpp", tiles: 1)
  includeAsset("../assets/images/packed-d4/effect-d47248.png", "som.tile.packed3bpp", tiles: 144, symbols: {
    EffectTilesFireball: { region: "EffectTilesFireball", offset: 0, size: 0 }
  })

; The three Fire Bouquet graphics selectors share these 127 packed actor tiles.
  includeAsset("../assets/images/packed-d4/effect-d47fc8.png", "som.tile.packed3bpp", tiles: 127, symbols: {
    EffectTilesFireBouquet: { region: "EffectTilesFireBouquet", offset: 0, size: 0 }
  })

  includeAsset("../assets/images/packed-d4/effect-d48bb0.png", "som.tile.packed3bpp", tiles: 134)

; Each extended spell reads 64 tiles. The first window shares its final 50 tiles with spell $02.
  includeAsset("../assets/images/packed-d4/effect-d49840.png", "som.tile.packed3bpp", tiles: 14, symbols: {
    EffectTilesSilence: { region: "EffectTilesSilence", offset: 0, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/effect-d49990.png", "som.tile.packed3bpp", tiles: 64, symbols: {
    EffectTilesSpeedDown: { region: "EffectTilesSpeedDown", offset: 0, size: 0 },
    EffectTilesLucentBeam: { region: "EffectTilesLucentBeam", offset: 480, size: 0 }
  })
  includeAsset("../assets/images/packed-d4/effect-d49f90.png", "som.tile.packed3bpp", tiles: 184, symbols: { DarkForcePackedGraphics: { region: "DarkForcePackedGraphics", offset: $07C8, size: 0 } })

  includeAsset("../assets/images/packed-d4/effect-d4b0d0.png", "som.tile.packed3bpp", tiles: 64)

  includeAsset("../assets/images/packed-d4/effect-d4b6d0.png", "som.tile.packed3bpp", tiles: 34)

CommonEffectGlyphTiles:
  includeAsset("../assets/images/packed-d4/effect-d4ba00.png", "som.tile.packed3bpp", tiles: 64)

; Each selector supplies a 24-byte packed-tile index and a near frame-directory address in bank $D4.
dataStructs WeaponGraphicsDirectory: WeaponGraphicsDirectoryRecord count 73 firstindex 0
  [0] = { packed_tile_index = ((WeaponTilesGlove & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryGlove & $FFFF) }
  [1] = { packed_tile_index = ((WeaponTilesSword & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectorySword & $FFFF) }
  [2] = { packed_tile_index = ((WeaponTilesAxe & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryAxe & $FFFF) }
  [3] = { packed_tile_index = ((WeaponTilesSpear & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectorySpear & $FFFF) }
  [4] = { packed_tile_index = ((WeaponTilesWhip & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWhip & $FFFF) }
  [5] = { packed_tile_index = ((WeaponTilesBow & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBow & $FFFF) }
  [6] = { packed_tile_index = ((WeaponTilesBoomerang & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBoomerang & $FFFF) }
  [7] = { packed_tile_index = ((WeaponTilesJavelin & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryJavelin & $FFFF) }
  [8] = { packed_tile_index = ((WeaponTilesSet08 & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet08 & $FFFF) }
  [9] = { packed_tile_index = ((EffectTilesFireBouquet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet09 & $FFFF) }
  [10] = { packed_tile_index = ((EffectTilesFireBouquet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet0A & $FFFF) }
  [11] = { packed_tile_index = ((WeaponTilesSet0B & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet0B & $FFFF) }
  [12] = { packed_tile_index = ((WeaponTilesSet0B & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet0C & $FFFF) }
  [13] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet0D & $FFFF) }
  [14] = { packed_tile_index = ((WeaponTilesSet0E & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet0E & $FFFF) }
  [15] = { packed_tile_index = ((WeaponTilesSet0E & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet0F & $FFFF) }
  [16] = { packed_tile_index = ((WeaponTilesSet0E & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet10 & $FFFF) }
  [17] = { packed_tile_index = ((EffectTilesFireBouquet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet11 & $FFFF) }
  [18] = { packed_tile_index = ((WeaponTilesSet0B & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet12 & $FFFF) }
  [19] = { packed_tile_index = ((WeaponTilesSet0E & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet13 & $FFFF) }
  [20] = { packed_tile_index = ((WeaponTilesSet0E & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet14 & $FFFF) }
  [21] = { packed_tile_index = ((WeaponTilesSet0E & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet15 & $FFFF) }
  [22] = { packed_tile_index = ((WeaponTilesBoomerangAlternate & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBoomerang & $FFFF) }
  [23] = { packed_tile_index = ((WeaponTilesBoomerangAlternate & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBoomerang & $FFFF) }
  [24] = { packed_tile_index = ((WeaponTilesBow & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryChobinHoodWeapon & $FFFF) }
  [25] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryLullabudWeapon & $FFFF) }
  [26] = { packed_tile_index = ((WeaponTilesWeepyEye & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeepyEyeWeapon & $FFFF) }
  [27] = { packed_tile_index = ((WeaponTilesBasilisk & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBasiliskWeapon & $FFFF) }
  [28] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBlatWeapon & $FFFF) }
  [29] = { packed_tile_index = ((WeaponTilesBuzzBee & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryBuzzBeeWeapon & $FFFF) }
  [30] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryEggatriceWeapon & $FFFF) }
  [31] = { packed_tile_index = ((EffectTilesFireball & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWeaponSet1F & $FFFF) }
  [32] = { packed_tile_index = ((WeaponTilesBuzzBee & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryMadMallardWeapon & $FFFF) }
  [33] = { packed_tile_index = ((WeaponTilesSet21 & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectorySteamedCrabWeapon & $FFFF) }
  [34] = { packed_tile_index = ((WeaponTilesBasilisk & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryFierceHeadWeapon & $FFFF) }
  [35] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryTomatoManWeapon & $FFFF) }
  [36] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryEvilSwordWeapon & $FFFF) }
  [37] = { packed_tile_index = ((WeaponTilesWeepyEye & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryEyeSpyWeapon & $FFFF) }
  [38] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryKimonoBirdWeapon & $FFFF) }
  [39] = { packed_tile_index = ((EffectTilesFireball & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryDarkFunkWeapon & $FFFF) }
  [40] = { packed_tile_index = ((WeaponTilesIffish & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryIffishWeapon & $FFFF) }
  [41] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectorySpecterWeapon & $FFFF) }
  [42] = { packed_tile_index = ((WeaponTilesAxe & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryKidGoblinWeapon & $FFFF) }
  [43] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryMarmablueWeapon & $FFFF) }
  [44] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryGriffinHandWeapon & $FFFF) }
  [45] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryGreenDropWeapon & $FFFF) }
  [46] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryEmbermanWeapon & $FFFF) }
  [47] = { packed_tile_index = ((EffectTilesFireBouquet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryCrawlerWeapon & $FFFF) }
  [48] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryMysticBookWeapon & $FFFF) }
  [49] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryPolterChairWeapon & $FFFF) }
  [50] = { packed_tile_index = ((WeaponTilesBasilisk & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryMushboomWeapon & $FFFF) }
  [51] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryMimicBoxWeapon & $FFFF) }
  [52] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryPebblerWeapon & $FFFF) }
  [53] = { packed_tile_index = ((WeaponTilesSword & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryDarkNinjaWeapon & $FFFF) }
  [54] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryNemesisOwlWeapon & $FFFF) }
  [55] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryPumpkinBombWeapon & $FFFF) }
  [56] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryRabiteWeapon & $FFFF) }
  [57] = { packed_tile_index = ((WeaponTilesSet39 & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWaterThugWeapon & $FFFF) }
  [58] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectorySandStingerWeapon & $FFFF) }
  [59] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectorySpiderLegsWeapon & $FFFF) }
  [60] = { packed_tile_index = ((WeaponTilesSet39 & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryImpWeapon & $FFFF) }
  [61] = { packed_tile_index = ((WeaponTilesSpear & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryShellblastWeapon & $FFFF) }
  [62] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryChessKnightWeapon & $FFFF) }
  [63] = { packed_tile_index = ((WeaponTilesGlove & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryWerewolfWeapon & $FFFF) }
  [64] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryHowlerWeapon & $FFFF) }
  [65] = { packed_tile_index = ((WeaponTilesBasilisk & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryZombieWeapon & $FFFF) }
  [66] = { packed_tile_index = ((EffectTilesFireball & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryImpWeapon & $FFFF) }
  [67] = { packed_tile_index = ((EffectTilesLucentBeam & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryFierceHeadWeapon & $FFFF) }
  [68] = { packed_tile_index = ((WeaponTilesBuzzBee & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryIffishWeapon & $FFFF) }
  [69] = { packed_tile_index = ((WeaponTilesWhip & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryArmoredManWeapon & $FFFF) }
  [70] = { packed_tile_index = ((WeaponTilesBoomerang & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryKidGoblinWeapon & $FFFF) }
  [71] = { packed_tile_index = ((WeaponTilesBoomerangAlternate & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryDarkNinjaWeapon & $FFFF) }
  [72] = { packed_tile_index = ((WeaponTileAllPlanesSet & $FFFF) / ACTOR_PACKED_3BPP_TILE_BYTES), secondary_frame_pointer = (FrameDirectoryShapeShifterWeapon & $FFFF) }
endDataStructs

; The group budget ends the byte-token stream. The header selects a two- or three-byte rectangle.
; Each group has a Y,X pair. Compact rectangle origins use signed four-pixel units.
dataType WeaponSecondaryFrame
  .header: db
  .tile_commands: db[] max 80
  .block_offsets: db[] max 20
  .rectangle: db[] max 3 optional
  ; Three spear poses store an extra coordinate word beyond the groups consumed by the renderer.
  .stored_coordinate: dw optional
endDataType

dataStruct FrameGlove55: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$03, $66]
}

dataStruct FrameGlove56: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $66]
}

dataStruct FrameGlove57: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $66]
}

dataStruct FrameGloveA5: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$82, $7F, $05, $81, $7F, $C1, $06],
  block_offsets = [$78, $6E, $78, $7E],
  rectangle = [$12, $44]
}

dataStruct FrameGloveA6: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$82, $7F, $05, $81, $7F, $C1, $06],
  block_offsets = [$76, $00, $76, $10],
  rectangle = [$16, $44]
}

dataStruct FrameGloveA7: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $07, $7F, $C1, $05, $81, $7F, $07, $82, $7F],
  block_offsets = [$70, $06, $70, $16, $00, $00, $00, $10],
  rectangle = [$05, $45]
}

dataStruct FrameGloveA8: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$82, $7F, $05, $81, $7F, $C1, $06, $7F, $81, $05, $81, $06, $81, $07, $7F],
  block_offsets = [$71, $7D, $71, $0D, $7E, $02, $7E, $12],
  rectangle = [$16, $64]
}

dataStruct FrameGloveA9: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $05, $7F, $05, $07, $7F, $C1, $06, $C1, $05, $7F, $05, $07, $7F, $C1, $06],
  block_offsets = [$74, $04, $74, $14, $00, $00, $00, $10],
  rectangle = [$06, $76]
}

dataStruct FrameGloveAA: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$08, $7F, $09, $7F, $0A, $82, $7F],
  block_offsets = [$6E, $76, $7E, $76],
  rectangle = [$0F, $44]
}

dataStruct FrameGloveAB: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$08, $7F, $09, $7F, $0A, $82, $7F],
  block_offsets = [$02, $7B, $12, $7B],
  rectangle = [$50, $44]
}

dataStruct FrameGloveAC: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$81, $7F, $08, $81, $7F, $08, $7F, $81, $09, $7F, $0A, $81, $7F, $0A, $81, $7F],
  block_offsets = [$02, $02, $05, $70, $12, $02, $15, $70],
  rectangle = [$60, $55]
}

dataStruct FrameGloveAD: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$08, $7F, $09, $81, $08, $7F, $09, $7F, $0A, $09, $7F, $81, $0A, $82, $7F],
  block_offsets = [$02, $72, $02, $02, $12, $72, $12, $02],
  rectangle = [$60, $56]
}

dataStruct FrameGloveAE: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$08, $7F, $09, $08, $7F, $81, $08, $C1, $09, $09, $7F, $0A, $C1, $09, $0A, $7F],
  block_offsets = [$7E, $7D, $04, $70, $0E, $7D, $14, $70],
  rectangle = [$60, $68]
}

dataStruct FrameGloveAF: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$09, $7F, $0A, $82, $7F, $08, $7F],
  block_offsets = [$F8, $00, $88, $00],
  rectangle = [$F0, $44]
}

dataStruct FrameGloveB0: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$09, $7F, $0A, $82, $7F, $08, $7F],
  block_offsets = [$E0, $00, $F0, $00],
  rectangle = [$B0, $54]
}

dataStruct FrameGloveB1: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$7F, $0A, $81, $7F, $09, $7F, $0A, $81, $7F, $08, $7F, $09, $81, $7F, $08, $7F],
  block_offsets = [$DB, $70, $DE, $02, $EB, $70, $EE, $02],
  rectangle = [$B0, $54]
}

dataStruct FrameGloveB2: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$0A, $82, $7F, $0A, $09, $7F, $0A, $08, $7F, $09, $7F, $08, $7F, $09, $08],
  block_offsets = [$DD, $04, $DE, $72, $ED, $04, $EE, $72],
  rectangle = [$B0, $57]
}

dataStruct FrameGloveB3: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$0A, $09, $7F, $81, $0A, $09, $7F, $0A, $08, $7F, $09, $81, $08, $7F, $09, $08],
  block_offsets = [$DB, $72, $DE, $7E, $EB, $72, $EE, $7E],
  rectangle = [$A0, $68]
}

dataStruct FrameGloveC4: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $0C, $C1, $0C, $81, $7F],
  block_offsets = [$6E, $7A, $03, $7B]
}

dataStruct FrameGloveC5: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $0E, $7F, $0F, $7F, $0E, $7F, $0F],
  block_offsets = [$F3, $F3, $7D, $7F]
}

dataStruct FrameGloveC6: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $15, $C3, $15],
  block_offsets = [$F0, $04, $00, $04],
  rectangle = [$03, $86]
}

dataStruct FrameGloveC7: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $15, $C3, $15],
  block_offsets = [$F0, $0C, $00, $0C],
  rectangle = [$05, $88]
}

dataStruct FrameGloveC8: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $0C, $81, $7F, $C1, $0C, $81, $7F],
  block_offsets = [$73, $76, $02, $75]
}

dataStruct FrameGloveC9: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $0E, $7F, $0F, $0E, $7F, $0F, $7F],
  block_offsets = [$F3, $F0, $77, $03]
}

dataStruct FrameGloveCA: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $1F, $C1, $2A, $C1, $1F, $C1, $2A],
  block_offsets = [$7C, $70, $7C, $80],
  rectangle = [$10, $68]
}

dataStruct FrameGloveCB: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $1F, $C1, $2A, $C1, $1F, $C1, $2A],
  block_offsets = [$04, $70, $04, $80],
  rectangle = [$40, $88]
}

dataStruct FrameGloveD5: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $0C, $81, $7F, $C1, $0C, $81, $7F],
  block_offsets = [$6F, $7C, $7E, $72]
}

dataStruct FrameGloveDD: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $0E, $7F, $0F, $7F, $0E, $7F, $0F],
  block_offsets = [$F2, $7E, $74, $F0]
}

dataStruct FrameGloveDE: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $1F, $C1, $2A, $C1, $1F, $C1, $2A],
  block_offsets = [$EC, $70, $EC, $80],
  rectangle = [$D0, $68]
}

dataStruct FrameGloveDF: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $1F, $C1, $2A, $C1, $1F, $C1, $2A],
  block_offsets = [$E4, $70, $E4, $80],
  rectangle = [$B0, $88]
}

dataStruct FrameGlove68: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $19, $C1, $1D, $C1, $19, $C1, $1D],
  block_offsets = [$6C, $08, $84, $08]
}

dataStruct FrameGlove69: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $2C, $C3, $2C],
  block_offsets = [$02, $6C, $02, $84]
}

dataStruct FrameGlove6A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $2C, $C3, $2C],
  block_offsets = [$E8, $6C, $E8, $84]
}

dataStruct FrameGlove4C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$03, $46]
}

dataStruct FrameGlove4D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$04, $46]
}

dataStruct FrameWeaponStoredRectangle01: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$23, $44]
}

dataStruct FrameGlove4E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $64]
}

dataStruct FrameGlove4F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $64]
}

dataStruct FrameWeaponStoredRectangle02: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$2F, $44]
}

dataStruct FrameGlove50: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $64]
}

dataStruct FrameGlove51: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $64]
}

dataStruct FrameWeaponStoredRectangle03: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E2, $44]
}

dataStruct FrameGlove92: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $23, $83, $7F, $25, $7F],
  block_offsets = [$6D, $00, $6D, $10],
  rectangle = [$00, $CC]
}

dataStruct FrameGlove93: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$27, $83, $7F, $26, $C1, $28],
  block_offsets = [$F0, $E0, $F0, $F0],
  rectangle = [$00, $CC]
}

dataStruct FrameGlove94: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $25, $7F, $C1, $23, $81, $7F],
  block_offsets = [$83, $E0, $83, $F0],
  rectangle = [$00, $CC]
}

dataStruct FrameGlove95: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $26, $C1, $28, $27, $82, $7F],
  block_offsets = [$00, $00, $00, $10],
  rectangle = [$00, $CC]
}

dataStruct FrameGlove53: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $66]
}

dataStruct FrameGlove52: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$03, $66]
}

dataStruct FrameGlove54: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponStoredRectangle04: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$0D, $66]
}

dataStruct FrameGlove96: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $68]
}

dataStruct FrameGlove9D: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameGlove9F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $58]
}

dataStruct FrameGloveA0: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameGloveA2: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$36, $68]
}

dataStruct FrameGloveA3: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameGloveA4: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$33, $77]
}

dataStruct FrameGloveC3: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $96]
}

dataStruct FrameGlove49: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$03, $66]
}

dataStruct FrameGlove4A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $66]
}

dataStruct FrameGlove4B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E1, $66]
}

dataStruct FrameGloveB7: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameGloveB8: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameGloveBA: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameGloveBB: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $77]
}

dataStruct FrameGloveBC: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $77]
}

dataStruct FrameGloveBD: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $77]
}

dataStruct FrameGloveBF: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGloveC0: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGloveC1: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameGlove9A: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameGlove9C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$29, $66]
}

dataStruct FrameGlove6B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$03, $46]
}

dataStruct FrameGlove6C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$31, $64]
}

dataStruct FrameGlove6D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $64]
}

dataStruct FrameGlove58: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$22, $44]
}

dataStruct FrameGlove59: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$02, $57]
}

dataStruct FrameGlove5A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$2F, $44]
}

dataStruct FrameGlove5B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $75]
}

dataStruct FrameGlove5C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E2, $44]
}

dataStruct FrameGlove5D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $85]
}

dataStruct FrameGlove86: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGlove87: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGlove88: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $77]
}

dataStruct FrameGlove89: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $77]
}

dataStruct FrameGlove8A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGlove8B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGlove8C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGlove8D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameGlove8E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $77]
}

dataStruct FrameGlove8F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $77]
}

dataStruct FrameGlove90: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $77]
}

dataStruct FrameGlove91: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $77]
}

dataStruct FrameGlove5F: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$82, $7F, $00, $7F, $01, $7F, $02],
  block_offsets = [$6C, $06, $7C, $06],
  rectangle = [$14, $88]
}

dataStruct FrameGlove60: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $03, $81, $7F, $04, $82, $7F],
  block_offsets = [$6E, $7C, $6F, $0C],
  rectangle = [$F4, $88]
}

dataStruct FrameGlove62: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$82, $7F, $00, $7F, $01, $7F, $02],
  block_offsets = [$6A, $F2, $7A, $F2],
  rectangle = [$40, $A8]
}

dataStruct FrameGlove63: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $03, $81, $7F, $04, $82, $7F],
  block_offsets = [$6A, $FD, $6B, $ED],
  rectangle = [$10, $B8]
}

dataStruct FrameGlove65: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$82, $7F, $00, $7F, $01, $7F, $02],
  block_offsets = [$66, $7C, $76, $7C],
  rectangle = [$E1, $98]
}

dataStruct FrameGlove66: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $03, $81, $7F, $04, $82, $7F],
  block_offsets = [$68, $73, $69, $03],
  rectangle = [$C0, $88]
}

dataStruct FrameSwordED: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $71]
}

dataStruct FrameSwordEE: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $FF]
}

dataStruct FrameSwordEF: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$7A, $7B]
}

dataStruct FrameSwordF3: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$6E, $74]
}

dataStruct FrameSwordF4: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $0E, $7F, $0F],
  block_offsets = [$F0, $6E]
}

dataStruct FrameSwordF5: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$77, $F7]
}

dataStruct FrameSwordF6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$7A, $FE]
}

dataStruct FrameSwordF7: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$76, $FD]
}

dataStruct FrameSwordF8: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$71, $7C]
}

dataStruct FrameSwordF9: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$72, $7F]
}

dataStruct FrameSwordFA: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$83, $7F],
  block_offsets = [$70, $00]
}

dataStruct FrameSwordFB: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$75, $82]
}

dataStruct FrameSwordFC: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$77, $83]
}

dataStruct FrameSwordFD: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $03, $81, $7F],
  block_offsets = [$01, $FF]
}

dataStruct FrameSwordFE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$80, $F7]
}

dataStruct FrameSword0F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$FD, $73]
}

dataStruct FrameSword10: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$FF, $F2]
}

dataStruct FrameSword11: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$81, $78]
}

dataStruct FrameSword12: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $03, $81, $7F],
  block_offsets = [$02, $FC]
}

dataStruct FrameSword13: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$6E, $FD]
}

dataStruct FrameSword14: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$76, $81]
}

dataStruct FrameSword15: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$70, $03]
}

dataStruct FrameSword16: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$83, $7F],
  block_offsets = [$70, $00]
}

dataStruct FrameSword17: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$83, $7F],
  block_offsets = [$78, $00]
}

dataStruct FrameSword18: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$7B, $82]
}

dataStruct FrameSword19: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $03, $81, $7F],
  block_offsets = [$02, $FA]
}

dataStruct FrameSword1A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$F7, $77]
}

dataStruct FrameSword22: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$77, $83]
}

dataStruct FrameSword23: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $03, $81, $7F],
  block_offsets = [$01, $FF]
}

dataStruct FrameSword27: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$72, $74]
}

dataStruct FrameSword28: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$76, $F3]
}

dataStruct FrameSword29: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$73, $FB]
}

dataStruct FrameSword2A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$75, $FF]
}

dataStruct FrameSword2B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$75, $F8]
}

dataStruct FrameSword2C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$79, $00]
}

dataStruct FrameSword2D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $03, $81, $7F],
  block_offsets = [$03, $FE]
}

dataStruct FrameSword2E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$6C, $7B]
}

dataStruct FrameSword2F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$76, $80]
}

dataStruct FrameSword30: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $11, $7F, $13],
  block_offsets = [$6F, $00]
}

dataStruct FrameSword31: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$00, $65]
}

dataStruct FrameSword32: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$F5, $66]
}

dataStruct FrameSword46: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$7D, $70]
}

dataStruct FrameSword47: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$76, $7F]
}

dataStruct FrameSword48: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$6A, $77]
}

dataStruct FrameSwordDD: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $03, $81, $7F],
  block_offsets = [$00, $92],
  rectangle = [$15, $49]
}

dataStruct FrameSwordDE: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$91, $74],
  rectangle = [$50, $94]
}

dataStruct FrameSwordDF: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$60, $7C],
  rectangle = [$E0, $B4]
}

dataStruct FrameSword52: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$74, $90],
  rectangle = [$04, $68]
}

dataStruct FrameSword53: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $C1, $0A],
  block_offsets = [$73, $90],
  rectangle = [$04, $68]
}

dataStruct FrameSword56: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$68, $74],
  rectangle = [$E0, $86]
}

dataStruct FrameSword57: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$7F, $02, $7F, $05],
  block_offsets = [$68, $74],
  rectangle = [$E0, $86]
}

dataStruct FrameSword5A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $0E, $7F, $0F],
  block_offsets = [$10, $75],
  rectangle = [$40, $86]
}

dataStruct FrameSword5B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $0C, $7F, $0D],
  block_offsets = [$10, $75],
  rectangle = [$40, $86]
}

dataStruct FrameSword61: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$6F, $7A]
}

dataStruct FrameSword62: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$70, $F9],
  rectangle = [$03, $22]
}

dataStruct FrameSword63: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$F9, $F7]
}

dataStruct FrameSword64: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$EC, $70],
  rectangle = [$50, $22]
}

dataStruct FrameSword65: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$6D, $FC]
}

dataStruct FrameSword66: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$73, $FE],
  rectangle = [$CF, $22]
}

dataStruct FrameSword24: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$FA, $82]
}

dataStruct FrameSword25: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$73, $72]
}

dataStruct FrameSword26: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$6B, $7C]
}

dataStruct FrameSword86: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$75, $83],
  rectangle = [$10, $88]
}

dataStruct FrameSword87: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$86, $81],
  rectangle = [$10, $88]
}

dataStruct FrameSword88: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$85, $6D],
  rectangle = [$10, $88]
}

dataStruct FrameSword89: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$75, $6F],
  rectangle = [$10, $88]
}

dataStruct FrameSword8A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$74, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword8B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $0E, $7F, $0F],
  block_offsets = [$FD, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword8C: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$82, $7F, $02],
  block_offsets = [$90, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword8D: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$6E, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword8E: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$82, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword8F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $0E, $7F, $0F],
  block_offsets = [$7C, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword90: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$70, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword91: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$8A, $74],
  rectangle = [$10, $88]
}

dataStruct FrameSword9E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$69, $7C]
}

dataStruct FrameSword9F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$8D, $05],
  rectangle = [$52, $74]
}

dataStruct FrameSwordA0: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$0E, $7F, $0F, $7F],
  block_offsets = [$71, $7D]
}

dataStruct FrameSwordA1: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$8E, $75],
  rectangle = [$60, $64]
}

dataStruct FrameSwordA2: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$14, $7F, $08, $10, $C1, $1E, $81, $7F],
  block_offsets = [$65, $03, $65, $74],
  rectangle = [$D4, $88]
}

dataStruct FrameSwordA3: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $03, $81, $7F, $7F, $20, $7F, $21],
  block_offsets = [$02, $94, $75, $14],
  rectangle = [$05, $88]
}

dataStruct FrameSwordA4: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$14, $7F, $08, $10, $32, $84, $7F, $33, $1F],
  block_offsets = [$8C, $82, $83, $98, $93, $90],
  rectangle = [$44, $88]
}

dataStruct FrameSwordA5: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$14, $7F, $08, $10, $2A, $7F, $2B, $7F],
  block_offsets = [$62, $FD, $63, $0B],
  rectangle = [$D1, $88]
}

dataStruct FrameSwordA6: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $06, $7F, $09, $82, $7F, $C1, $27, $7F, $29, $7F],
  block_offsets = [$7B, $6E, $5C, $6F, $6C, $6F],
  rectangle = [$1F, $88]
}

dataStruct FrameSwordA7: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$14, $7F, $08, $10, $2B, $83, $7F, $22, $7F, $23],
  block_offsets = [$8C, $70, $FB, $E2, $0B, $62],
  rectangle = [$40, $88]
}

dataStruct FrameSwordA8: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$14, $7F, $08, $10, $2A, $7F, $2B, $7F],
  block_offsets = [$63, $72, $64, $E3],
  rectangle = [$C0, $88]
}

dataStruct FrameSwordA9: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$11, $7F, $13, $7F, $82, $7F, $C1, $27, $7F, $29, $7F],
  block_offsets = [$75, $0E, $5B, $86, $6B, $86],
  rectangle = [$D1, $88]
}

dataStruct FrameSwordAA: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $06, $7F, $09, $2A, $7F, $2B, $7F],
  block_offsets = [$89, $89, $89, $16],
  rectangle = [$23, $88]
}

dataStruct FrameSwordAB: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $C1, $03, $7F, $2B, $81, $7F, $22, $7F, $23, $7F],
  block_offsets = [$7D, $6D, $EA, $E7, $7A, $67],
  rectangle = [$3F, $77]
}

dataStruct FrameSwordAC: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $03, $81, $7F, $C1, $2C, $81, $7F, $C1, $30, $81, $7F],
  block_offsets = [$03, $97, $07, $06, $07, $16],
  rectangle = [$25, $88]
}

dataStruct FrameSwordAD: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $06, $7F, $09, $7F, $2A, $7F, $2B],
  block_offsets = [$70, $90, $6F, $16],
  rectangle = [$03, $77]
}

dataStruct FrameSwordAE: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $C2, $11, $7F, $2A, $7F, $2B],
  block_offsets = [$89, $E9, $83, $E5],
  rectangle = [$3E, $77]
}

dataStruct FrameSwordAF: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $C2, $11, $81, $7F, $C1, $2C, $81, $7F, $C1, $30],
  block_offsets = [$85, $7F, $06, $6E, $06, $7E],
  rectangle = [$40, $88]
}

dataStruct FrameSwordB0: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $C2, $11, $24, $7F, $25, $7F, $26, $82, $7F],
  block_offsets = [$6E, $0A, $74, $11, $04, $11],
  rectangle = [$03, $77]
}

dataStruct FrameSwordB1: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $C1, $03, $7F, $2D, $81, $7F, $C1, $30, $81, $7F],
  block_offsets = [$76, $8E, $02, $7D, $02, $0D],
  rectangle = [$F3, $77]
}

dataStruct FrameSwordB2: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$14, $7F, $08, $10, $33, $1F, $84, $7F, $32],
  block_offsets = [$60, $F5, $61, $83, $61, $93],
  rectangle = [$C0, $88]
}

dataStruct FrameSwordB3: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $C2, $11, $C1, $30, $82, $7F, $2C, $81, $7F],
  block_offsets = [$69, $E3, $DF, $E5, $DF, $F5],
  rectangle = [$DD, $77]
}

dataStruct FrameSwordC6: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$81, $7F, $C1, $03, $C1, $03, $81, $7F, $C1, $18, $1B, $83, $7F, $1A, $82, $7F, $1A, $C1, $18, $1B, $7F],
  block_offsets = [$EC, $81, $6F, $6F, $E1, $EA, $E1, $FA, $71, $76, $71, $06]
}

dataStruct FrameSwordC7: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$7F, $0E, $7F, $0F, $0E, $7F, $0F, $7F, $C1, $15, $83, $7F, $17, $82, $7F, $17, $7F, $C1, $15, $81, $7F],
  block_offsets = [$E0, $FB, $72, $7D, $61, $7F, $61, $0F, $F1, $E1, $F1, $F1]
}

dataStruct FrameSwordC8: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$81, $7F, $C1, $03, $C1, $03, $81, $7F, $C1, $18, $1B, $83, $7F, $1A, $82, $7F, $1A, $C1, $18, $1B, $7F],
  block_offsets = [$EC, $81, $6F, $6F, $E1, $EA, $E1, $FA, $71, $76, $71, $06]
}

dataStruct FrameSwordC9: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$7F, $0E, $7F, $0F, $0E, $7F, $0F, $7F, $C1, $15, $83, $7F, $17, $82, $7F, $17, $7F, $C1, $15, $81, $7F],
  block_offsets = [$E0, $FB, $72, $7D, $61, $7F, $61, $0F, $F1, $E1, $F1, $F1]
}

dataStruct FrameSwordCA: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$81, $7F, $C1, $03, $C1, $03, $81, $7F, $C1, $18, $1B, $83, $7F, $1A, $82, $7F, $1A, $C1, $18, $1B, $7F],
  block_offsets = [$EC, $81, $6F, $6F, $E1, $EA, $E1, $FA, $71, $76, $71, $06]
}

dataStruct FrameSwordCB: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$7F, $0E, $7F, $0F, $0E, $7F, $0F, $7F, $C1, $15, $83, $7F, $17, $82, $7F, $17, $7F, $C1, $15, $81, $7F],
  block_offsets = [$E0, $FB, $72, $7D, $61, $7F, $61, $0F, $F1, $E1, $F1, $F1]
}

dataStruct FrameSwordD6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$74, $6E]
}

dataStruct FrameSwordE6: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$8A, $7D],
  rectangle = [$40, $54]
}

dataStruct FrameSwordE7: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$8A, $7D],
  rectangle = [$40, $54]
}

dataStruct FrameSwordE8: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$02, $7F, $05, $7F],
  block_offsets = [$8A, $7D],
  rectangle = [$40, $54]
}

dataStruct FrameSwordC3: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$74, $F4],
  rectangle = [$10, $54]
}

dataStruct FrameSwordC4: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$72, $01],
  rectangle = [$E1, $55]
}

dataStruct FrameSwordC5: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $01, $7F],
  block_offsets = [$73, $10],
  rectangle = [$15, $53]
}

dataStruct FrameSword95: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$00, $7F, $01, $7F, $C1, $15, $83, $7F, $17, $7F],
  block_offsets = [$60, $7C, $64, $01, $64, $11],
  rectangle = [$00, $EE]
}

dataStruct FrameSword96: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $03, $81, $7F, $C1, $18, $1B, $83, $7F, $1A],
  block_offsets = [$00, $5E, $F2, $DB, $F2, $EB],
  rectangle = [$00, $EE]
}

dataStruct FrameSword97: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $00, $7F, $01, $81, $7F, $17, $7F, $C1, $15, $81, $7F],
  block_offsets = [$91, $74, $8D, $DE, $8D, $EE],
  rectangle = [$00, $EE]
}

dataStruct FrameSword98: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $03, $81, $7F, $82, $7F, $1A, $C1, $18, $1B, $7F],
  block_offsets = [$00, $92, $04, $05, $04, $15],
  rectangle = [$00, $EE]
}

dataStruct FrameSword99: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$62, $FD]
}

dataStruct FrameSword9A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$63, $72]
}

dataStruct FrameSword9B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$65, $03]
}

dataStruct FrameSwordD2: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $71]
}

dataStruct FrameSwordD3: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $FF]
}

dataStruct FrameSwordD4: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$7A, $7B]
}

dataStruct FrameSwordCC: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $71]
}

dataStruct FrameSwordCD: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $71]
}

dataStruct FrameSwordCE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $FF]
}

dataStruct FrameSwordCF: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$77, $FF]
}

dataStruct FrameSwordD0: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$7A, $7B]
}

dataStruct FrameSwordD1: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$7A, $7B]
}

dataStruct FrameAxeED: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$78, $EC]
}

dataStruct FrameAxeEE: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $22],
  block_offsets = [$78, $03]
}

dataStruct FrameAxeEF: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$7C, $7C]
}

dataStruct FrameAxeF3: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$FD, $EB]
}

dataStruct FrameAxeF4: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$FD, $ED]
}

dataStruct FrameAxeF5: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$81, $74]
}

dataStruct FrameAxeF6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$03, $7D]
}

dataStruct FrameAxeF7: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$79, $01]
}

dataStruct FrameAxeF8: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$73, $04]
}

dataStruct FrameAxeF9: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $16],
  block_offsets = [$70, $00]
}

dataStruct FrameAxeFA: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $2A],
  block_offsets = [$70, $FE]
}

dataStruct FrameAxeFB: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$77, $05]
}

dataStruct FrameAxeFC: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$7B, $03]
}

dataStruct FrameAxeFD: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$03, $7D]
}

dataStruct FrameAxeFE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$83, $73]
}

dataStruct FrameAxe0F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$F9, $EA]
}

dataStruct FrameAxe10: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$FD, $ED]
}

dataStruct FrameAxe11: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$81, $72]
}

dataStruct FrameAxe12: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$02, $7A]
}

dataStruct FrameAxe13: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$74, $02]
}

dataStruct FrameAxe14: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$75, $04]
}

dataStruct FrameAxe15: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $16],
  block_offsets = [$73, $03]
}

dataStruct FrameAxe16: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$83, $7F],
  block_offsets = [$70, $00]
}

dataStruct FrameAxe17: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $16],
  block_offsets = [$77, $0E]
}

dataStruct FrameAxe18: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$00, $03]
}

dataStruct FrameAxe19: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$02, $79]
}

dataStruct FrameAxe1A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$F9, $72]
}

dataStruct FrameAxe22: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$7B, $03]
}

dataStruct FrameAxe23: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$03, $7D]
}

dataStruct FrameAxe27: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $22],
  block_offsets = [$74, $EE]
}

dataStruct FrameAxe28: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $1E],
  block_offsets = [$79, $EF]
}

dataStruct FrameAxe29: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$77, $7E]
}

dataStruct FrameAxe2A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$79, $00]
}

dataStruct FrameAxe2B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$77, $7C]
}

dataStruct FrameAxe2C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$7D, $7E]
}

dataStruct FrameAxe2D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$03, $7C]
}

dataStruct FrameAxe2E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$71, $7B]
}

dataStruct FrameAxe2F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$7C, $05]
}

dataStruct FrameAxe30: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$6D, $03]
}

dataStruct FrameAxe31: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$01, $E7]
}

dataStruct FrameAxe32: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$F4, $E5]
}

dataStruct FrameAxe46: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $1A],
  block_offsets = [$00, $EF]
}

dataStruct FrameAxe47: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$7B, $7E]
}

dataStruct FrameAxe48: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$66, $FA]
}

dataStruct FrameAxe24: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$F7, $06]
}

dataStruct FrameAxe25: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $2E, $7F, $2F],
  block_offsets = [$77, $74]
}

dataStruct FrameAxe26: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $2A],
  block_offsets = [$6D, $FE]
}

dataStruct FrameAxe86: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $1E],
  block_offsets = [$73, $03],
  rectangle = [$10, $88]
}

dataStruct FrameAxe87: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $2A],
  block_offsets = [$89, $00],
  rectangle = [$10, $88]
}

dataStruct FrameAxe88: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $1E],
  block_offsets = [$87, $EE],
  rectangle = [$10, $88]
}

dataStruct FrameAxe89: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $2A],
  block_offsets = [$71, $F0],
  rectangle = [$10, $88]
}

dataStruct FrameAxe8A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$75, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe8B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$04, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe8C: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$7D, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe8D: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$81, $7F, $2E, $7F],
  block_offsets = [$6E, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe8E: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$80, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe8F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$76, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe90: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$2E, $82, $7F],
  block_offsets = [$72, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxe91: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$81, $7F, $2F, $7F],
  block_offsets = [$04, $7D],
  rectangle = [$00, $88]
}

dataStruct FrameAxeB1: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $2A, $0C, $7F, $0D, $7F],
  block_offsets = [$63, $F0, $64, $E6],
  rectangle = [$C0, $58]
}

dataStruct FrameAxeB2: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $1A, $82, $7F, $C1, $09, $7F, $0B, $7F],
  block_offsets = [$04, $15, $6A, $97, $7A, $97],
  rectangle = [$F4, $88]
}

dataStruct FrameAxeB3: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $16, $81, $7F, $C1, $35, $81, $7F, $37, $7F],
  block_offsets = [$8C, $ED, $0B, $7B, $0B, $0B],
  rectangle = [$30, $88]
}

dataStruct FrameAxeB7: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$2E, $7F, $2F, $7F, $0C, $7F, $0D, $7F],
  block_offsets = [$61, $7D, $61, $00],
  rectangle = [$B0, $55]
}

dataStruct FrameAxeB8: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $2E, $7F, $2F, $82, $7F, $38, $7F, $39, $7F, $3A],
  block_offsets = [$7A, $6F, $63, $6F, $73, $6F],
  rectangle = [$10, $85]
}

dataStruct FrameAxeB9: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $2E, $7F, $2F, $7F, $38, $7F, $39, $7F, $3A, $81, $7F],
  block_offsets = [$09, $6C, $7B, $6D, $0B, $6D],
  rectangle = [$40, $95]
}

dataStruct FrameAxeBA: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $2A, $0C, $7F, $0D, $7F],
  block_offsets = [$5F, $F2, $60, $E7],
  rectangle = [$BF, $55]
}

dataStruct FrameAxeBB: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $26, $C1, $32, $7F, $34],
  block_offsets = [$75, $03, $6A, $02],
  rectangle = [$B0, $85]
}

dataStruct FrameAxeBC: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $2A, $3C, $7F, $3D, $82, $7F, $3B, $7F],
  block_offsets = [$89, $05, $FF, $0F, $8F, $0F],
  rectangle = [$F3, $95]
}

dataStruct FrameAxeBD: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $C1, $09, $7F, $C3, $26],
  block_offsets = [$6F, $69, $7B, $EB],
  rectangle = [$1E, $55]
}

dataStruct FrameAxeBE: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$37, $82, $7F, $C1, $35, $81, $7F, $81, $7F, $C1, $30],
  block_offsets = [$05, $F0, $05, $80, $7F, $09],
  rectangle = [$31, $69]
}

dataStruct FrameAxeBF: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $0C, $7F, $0D, $C3, $2A],
  block_offsets = [$70, $0F, $6F, $0C],
  rectangle = [$04, $77]
}

dataStruct FrameAxeC0: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $32, $7F, $34, $C3, $1A],
  block_offsets = [$7C, $E8, $06, $E7],
  rectangle = [$3D, $55]
}

dataStruct FrameAxeC1: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$82, $7F, $0E, $81, $7F, $C1, $12, $C3, $1E],
  block_offsets = [$0B, $71, $0B, $01, $86, $04],
  rectangle = [$50, $6A]
}

dataStruct FrameAxeC2: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $06, $7F, $07, $7F, $08, $81, $7F, $C3, $2A],
  block_offsets = [$73, $0D, $03, $0D, $70, $0D],
  rectangle = [$04, $88]
}

dataStruct FrameAxeC3: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $0E, $81, $7F, $C1, $12, $81, $7F, $C3, $1E],
  block_offsets = [$11, $72, $11, $02, $83, $06],
  rectangle = [$23, $55]
}

dataStruct FrameAxeC4: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$3B, $7F, $3C, $7F, $3D, $82, $7F, $C3, $2A],
  block_offsets = [$6D, $10, $7D, $10, $69, $03],
  rectangle = [$D1, $69]
}

dataStruct FrameAxeC5: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$13, $82, $7F, $0F, $12, $81, $7F, $C3, $1E],
  block_offsets = [$E1, $DF, $E1, $EF, $6E, $E3],
  rectangle = [$CF, $77]
}

dataStruct FrameAxeD6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$77, $77]
}

dataStruct FrameAxe49: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$63, $F0]
}

dataStruct FrameAxe4A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $16],
  block_offsets = [$78, $13],
  rectangle = [$16, $22]
}

dataStruct FrameAxe4B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$61, $7D]
}

dataStruct FrameAxe4C: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $2E, $7F, $2F],
  block_offsets = [$76, $74],
  rectangle = [$1F, $22]
}

dataStruct FrameAxe4D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$5F, $F2]
}

dataStruct FrameAxe4E: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $16],
  block_offsets = [$6B, $02],
  rectangle = [$E3, $22]
}

dataStruct FrameAxe4F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $26],
  block_offsets = [$7B, $11],
  rectangle = [$04, $48]
}

dataStruct FrameAxe50: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $2A],
  block_offsets = [$8F, $7C],
  rectangle = [$41, $84]
}

dataStruct FrameAxe51: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $2A],
  block_offsets = [$62, $F4],
  rectangle = [$DF, $84]
}

dataStruct FrameAxe55: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$63, $F0]
}

dataStruct FrameAxe56: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$E5, $ED]
}

dataStruct FrameAxe57: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$F0, $EC]
}

dataStruct FrameAxe58: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$61, $7D]
}

dataStruct FrameAxe59: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$66, $7F]
}

dataStruct FrameAxe5A: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$72, $7F]
}

dataStruct FrameAxe5B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$5F, $F2]
}

dataStruct FrameAxe5C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$E1, $EE]
}

dataStruct FrameAxe5D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$E9, $ED]
}

dataStruct FrameAxe5E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$74, $79]
}

dataStruct FrameAxe5F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$73, $7A]
}

dataStruct FrameAxe60: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$74, $F0]
}

dataStruct FrameAxe61: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$6E, $EF]
}

dataStruct FrameAxe62: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $2E, $7F, $2F],
  block_offsets = [$6D, $71]
}

dataStruct FrameAxe63: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$6E, $78]
}

dataStruct FrameAxe64: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$6F, $01]
}

dataStruct FrameAxe65: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$6E, $02]
}

dataStruct FrameAxe66: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$6F, $F8]
}

dataStruct FrameAxe67: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $1A, $0B, $83, $7F, $C1, $09, $7F],
  block_offsets = [$F9, $11, $FB, $92, $8B, $92],
  rectangle = [$00, $EE]
}

dataStruct FrameAxe68: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $16, $15, $01, $84, $7F, $14],
  block_offsets = [$64, $F5, $65, $FF, $65, $8F],
  rectangle = [$00, $EE]
}

dataStruct FrameAxe69: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $1A, $82, $7F, $C1, $09, $7F, $0B, $7F],
  block_offsets = [$02, $DF, $68, $5F, $78, $5F],
  rectangle = [$00, $EE]
}

dataStruct FrameAxe6A: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $16, $82, $7F, $C1, $14, $01, $81, $7F],
  block_offsets = [$92, $7C, $91, $61, $91, $71],
  rectangle = [$00, $EE]
}

dataStruct FrameAxe6B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$10, $7F],
  rectangle = [$60, $32]
}

dataStruct FrameAxe6C: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $2E, $7F, $2F],
  block_offsets = [$10, $FA],
  rectangle = [$60, $32]
}

dataStruct FrameAxe6D: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $16],
  block_offsets = [$8D, $7D],
  rectangle = [$60, $32]
}

dataStruct FrameAxe92: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$E6, $7A]
}

dataStruct FrameAxe93: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $2A],
  block_offsets = [$84, $FE],
  rectangle = [$51, $63]
}

dataStruct FrameAxe94: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$68, $7E]
}

dataStruct FrameAxe95: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$0B, $7E],
  rectangle = [$60, $62]
}

dataStruct FrameSpearED: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $7F, $07],
  block_offsets = [$71, $6D, $01, $6D]
}

dataStruct FrameSpearEE: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$70, $02, $00, $02]
}

dataStruct FrameSpearEF: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$74, $78, $04, $78]
}

dataStruct FrameSpearF3: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$06, $7F, $07, $7F, $04, $7F, $05, $7F],
  block_offsets = [$F0, $74, $80, $74]
}

dataStruct FrameSpearF4: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$06, $7F, $07, $7F, $04, $7F, $05, $7F],
  block_offsets = [$F3, $75, $83, $75]
}

dataStruct FrameSpearF5: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F2, $73, $82, $73]
}

dataStruct FrameSpearF6: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F5, $76, $85, $76]
}

dataStruct FrameSpearF7: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$77, $7D, $07, $7D]
}

dataStruct FrameSpearF8: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$72, $00, $02, $00]
}

dataStruct FrameSpearF9: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$6E, $02, $7E, $02]
}

dataStruct FrameSpearFA: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6E, $FC, $7E, $FC]
}

dataStruct FrameSpearFB: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$FD, $74, $FD, $04]
}

dataStruct FrameSpearFC: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F0, $7C, $80, $7C]
}

dataStruct FrameSpearFD: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$F3, $71, $83, $71]
}

dataStruct FrameSpearFE: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F0, $F1, $80, $F1]
}

dataStruct FrameSpear0F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$ED, $EE, $FD, $EE]
}

dataStruct FrameSpear10: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$06, $7F, $07, $7F, $04, $7F, $05, $7F],
  block_offsets = [$F3, $75, $83, $75]
}

dataStruct FrameSpear11: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F2, $73, $82, $73]
}

dataStruct FrameSpear12: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $0C, $81, $7F, $C3, $08],
  block_offsets = [$F4, $72, $84, $7A]
}

dataStruct FrameSpear13: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C5, $08, $81, $7F],
  block_offsets = [$70, $7D, $00, $75]
}

dataStruct FrameSpear14: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$72, $00, $02, $00]
}

dataStruct FrameSpear15: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$6E, $02, $7E, $02]
}

dataStruct FrameSpear16: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$68, $FE, $78, $FE]
}

dataStruct FrameSpear17: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$F7, $7C, $F7, $0C]
}

dataStruct FrameSpear18: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $0C, $81, $7F, $C3, $08],
  block_offsets = [$F2, $7A, $82, $02]
}

dataStruct FrameSpear19: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$F0, $6E, $80, $6E]
}

dataStruct FrameSpear1A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $0C, $81, $7F, $C3, $08],
  block_offsets = [$E6, $F6, $F6, $EE]
}

dataStruct FrameSpear22: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F0, $7C, $80, $7C]
}

dataStruct FrameSpear23: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$F3, $71, $83, $71]
}

dataStruct FrameSpear27: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C1, $02, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$7E, $EC, $7E, $FC]
}

dataStruct FrameSpear28: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C1, $10, $81, $7F, $C1, $0E, $12, $7F],
  block_offsets = [$F3, $82, $FB, $F2]
}

dataStruct FrameSpear29: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$73, $7C, $03, $7C]
}

dataStruct FrameSpear2A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C5, $08, $81, $7F],
  block_offsets = [$74, $7E, $04, $76]
}

dataStruct FrameSpear2B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C5, $08, $81, $7F],
  block_offsets = [$75, $7D, $05, $75]
}

dataStruct FrameSpear2C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$7C, $72, $7C, $02]
}

dataStruct FrameSpear2D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$7C, $6F, $7C, $7F]
}

dataStruct FrameSpear2E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6A, $75, $7A, $75]
}

dataStruct FrameSpear2F: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $08, $82, $7F, $0C, $C1, $0A, $0D, $7F],
  block_offsets = [$6E, $02, $7E, $72, $7E, $02]
}

dataStruct FrameSpear30: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6A, $7E, $7A, $7E]
}

dataStruct FrameSpear31: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $02],
  block_offsets = [$7E, $E1]
}

dataStruct FrameSpear32: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $0E, $12, $7F],
  block_offsets = [$6C, $DF]
}

dataStruct FrameSpear46: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$7C, $E9, $7C, $F9]
}

dataStruct FrameSpear47: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$7C, $6D, $7C, $7D]
}

dataStruct FrameSpear48: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$7C, $76, $7C, $06]
}

dataStruct FrameSpear9F: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $00, $81, $7F, $C1, $1A, $81, $7F],
  block_offsets = [$7D, $02, $7D, $12],
  rectangle = [$03, $6A]
}

dataStruct FrameSpearA0: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$7C, $02, $7C, $12],
  rectangle = [$03, $6A]
}

dataStruct FrameSpearA1: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $00, $81, $7F, $C1, $1A, $81, $7F],
  block_offsets = [$7A, $02, $7A, $12],
  rectangle = [$03, $6A]
}

dataStruct FrameSpearA2: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$7B, $02, $7B, $12],
  rectangle = [$03, $6A]
}

dataStruct FrameSpearA3: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $7F, $07],
  block_offsets = [$61, $74, $71, $74],
  rectangle = [$D0, $A6]
}

dataStruct FrameSpearA4: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $18, $7F, $19, $7F, $06, $7F, $07],
  block_offsets = [$60, $74, $70, $74],
  rectangle = [$D0, $A6]
}

dataStruct FrameSpearA5: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $7F, $07],
  block_offsets = [$5F, $74, $6F, $74],
  rectangle = [$D0, $A6]
}

dataStruct FrameSpearA6: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $18, $7F, $19, $7F, $06, $7F, $07],
  block_offsets = [$60, $74, $70, $74],
  rectangle = [$D0, $A6]
}

dataStruct FrameSpearA7: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$84, $74, $94, $74],
  rectangle = [$50, $A6]
}

dataStruct FrameSpearA8: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $18, $7F, $19],
  block_offsets = [$83, $75, $93, $75],
  rectangle = [$50, $A6]
}

dataStruct FrameSpearA9: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$82, $74, $92, $74],
  rectangle = [$50, $A6]
}

dataStruct FrameSpearAA: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $18, $7F, $19],
  block_offsets = [$83, $73, $93, $73],
  rectangle = [$50, $A6]
}

dataStruct FrameSpear24: WeaponSecondaryFrame, {
  header = $A2,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$EF, $04, $FF, $04],
  stored_coordinate = $6203
}

dataStruct FrameSpear25: WeaponSecondaryFrame, {
  header = $A2,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $7F, $07],
  block_offsets = [$6A, $72, $7A, $72],
  stored_coordinate = $72F0
}

dataStruct FrameSpear26: WeaponSecondaryFrame, {
  header = $22,
  tile_commands = [$7F, $16, $7F, $17, $7F, $C2, $13],
  block_offsets = [$EA, $72, $FE, $7D],
  stored_coordinate = $7281
}

dataStruct FrameSpear86: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$71, $04],
  rectangle = [$D3, $66]
}

dataStruct FrameSpear87: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$8C, $04],
  rectangle = [$33, $66]
}

dataStruct FrameSpear88: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$8C, $ED],
  rectangle = [$3D, $66]
}

dataStruct FrameSpear89: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$71, $EF],
  rectangle = [$DD, $66]
}

dataStruct FrameSpear8A: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $81, $7F],
  block_offsets = [$69, $74, $79, $74],
  rectangle = [$C0, $84]
}

dataStruct FrameSpear8B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$73, $74],
  rectangle = [$E0, $44]
}

dataStruct FrameSpear8C: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$84, $74],
  rectangle = [$20, $44]
}

dataStruct FrameSpear8D: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$90, $74],
  rectangle = [$40, $84]
}

dataStruct FrameSpear8E: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $05, $7F, $06, $82, $7F, $04],
  block_offsets = [$85, $74, $95, $74],
  rectangle = [$40, $84]
}

dataStruct FrameSpear8F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$80, $74],
  rectangle = [$20, $44]
}

dataStruct FrameSpear90: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$75, $74],
  rectangle = [$E0, $44]
}

dataStruct FrameSpear91: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$6B, $74],
  rectangle = [$C0, $84]
}

dataStruct FrameSpear49: WeaponSecondaryFrame, {
  header = $88,
  tile_commands = [$81, $7F, $C1, $0E, $81, $7F, $C1, $0E, $C1, $0E, $81, $7F, $C1, $0E, $81, $7F, $C1, $30, $C1, $34, $C1, $32, $C1, $36, $C1, $32, $C1, $36, $C1, $30, $C1, $34],
  block_offsets = [$5E, $EA, $5E, $06, $EF, $EA, $EF, $06, $61, $68, $61, $78, $F4, $F8, $F4, $88]
}

dataStruct FrameSpear4A: WeaponSecondaryFrame, {
  header = $88,
  tile_commands = [$7F, $04, $7F, $05, $C1, $02, $81, $7F, $C1, $02, $82, $7F, $04, $7F, $05, $C1, $28, $C1, $2C, $C1, $2A, $C1, $2E, $C1, $2A, $C1, $2E, $C1, $28, $C1, $2C],
  block_offsets = [$61, $74, $6E, $E1, $6E, $0F, $F5, $74, $61, $60, $61, $70, $F4, $80, $F4, $90]
}

dataStruct FrameSpearD6: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$7F, $08, $7F, $0A, $09, $7F, $0B, $7F, $C1, $0C, $81, $7F],
  block_offsets = [$76, $71, $76, $01, $06, $71]
}

dataStruct FrameSpear55: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C5, $08, $81, $7F],
  block_offsets = [$60, $EA, $70, $F2],
  rectangle = [$D1, $7C]
}

dataStruct FrameSpear56: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$81, $7F, $C1, $00, $81, $7F, $C1, $02],
  block_offsets = [$7C, $11, $7C, $21],
  rectangle = [$F7, $8A]
}

dataStruct FrameSpear57: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$85, $78, $95, $78],
  rectangle = [$44, $99]
}

dataStruct FrameSpear58: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$5A, $7C, $6A, $7C],
  rectangle = [$CF, $88]
}

dataStruct FrameSpear59: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$78, $E9, $78, $F9],
  rectangle = [$0D, $88]
}

dataStruct FrameSpear5A: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $0C, $81, $7F, $C3, $08],
  block_offsets = [$FC, $EC, $8C, $E4],
  rectangle = [$4E, $99]
}

dataStruct FrameSpear5B: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$5B, $F3, $6B, $F3],
  rectangle = [$B1, $88]
}

dataStruct FrameSpear5C: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C5, $08, $81, $7F],
  block_offsets = [$6D, $02, $7D, $7A],
  rectangle = [$D2, $88]
}

dataStruct FrameSpear5D: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $0C, $81, $7F, $C3, $08],
  block_offsets = [$F8, $7F, $88, $07],
  rectangle = [$02, $99]
}

dataStruct FrameSpear5E: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$70, $7B, $70, $0B],
  rectangle = [$E3, $77]
}

dataStruct FrameSpear5F: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $16, $7F, $17, $7F, $C2, $13],
  block_offsets = [$F5, $03, $85, $0B],
  rectangle = [$15, $88]
}

dataStruct FrameSpear60: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$6A, $F5, $6A, $85],
  rectangle = [$E0, $77]
}

dataStruct FrameSpear61: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F4, $F7, $84, $F7],
  rectangle = [$40, $88]
}

dataStruct FrameSpear62: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$68, $68, $68, $78],
  rectangle = [$A0, $88]
}

dataStruct FrameSpear63: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$16, $7F, $17, $81, $7F, $C2, $13],
  block_offsets = [$F0, $06, $80, $06],
  rectangle = [$03, $77]
}

dataStruct FrameSpear64: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$84, $F0, $84, $80],
  rectangle = [$3F, $66]
}

dataStruct FrameSpear65: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$81, $7F, $C1, $00, $81, $7F, $C1, $02],
  block_offsets = [$7A, $07, $7A, $17],
  rectangle = [$35, $6A]
}

dataStruct FrameSpear66: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C5, $08, $81, $7F],
  block_offsets = [$6E, $0F, $7E, $07],
  rectangle = [$05, $77]
}

dataStruct FrameSpear67: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$82, $EB, $82, $FB],
  rectangle = [$3E, $66]
}

dataStruct FrameSpear68: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$06, $7F, $07, $7F, $04, $7F, $05, $7F],
  block_offsets = [$F8, $7D, $88, $7D],
  rectangle = [$41, $88]
}

dataStruct FrameSpear69: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$F5, $77, $F5, $07],
  rectangle = [$13, $77]
}

dataStruct FrameSpear6A: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$FA, $7A, $FA, $0A],
  rectangle = [$F4, $66]
}

dataStruct FrameSpear6B: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$63, $74, $73, $74],
  rectangle = [$D1, $88]
}

dataStruct FrameSpear6C: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$6F, $E4, $6F, $F4],
  rectangle = [$FE, $77]
}

dataStruct FrameSpearC3: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F, $C3, $20],
  block_offsets = [$00, $0A, $00, $1A, $7D, $1E],
  rectangle = [$16, $5B]
}

dataStruct FrameSpearC4: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F, $C3, $20],
  block_offsets = [$00, $0A, $00, $1A, $FC, $17],
  rectangle = [$16, $5B]
}

dataStruct FrameSpearC5: WeaponSecondaryFrame, {
  header = $43,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05, $C3, $24],
  block_offsets = [$87, $70, $97, $70, $9C, $75],
  rectangle = [$60, $A5]
}

dataStruct FrameSpearC6: WeaponSecondaryFrame, {
  header = $43,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05, $C3, $24],
  block_offsets = [$87, $70, $97, $70, $96, $F5],
  rectangle = [$60, $A5]
}

dataStruct FrameSpearC7: WeaponSecondaryFrame, {
  header = $43,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F, $C3, $24],
  block_offsets = [$5F, $7D, $6F, $7D, $5A, $79],
  rectangle = [$C0, $95]
}

dataStruct FrameSpearC8: WeaponSecondaryFrame, {
  header = $43,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F, $C3, $24],
  block_offsets = [$5F, $7D, $6F, $7D, $60, $F9],
  rectangle = [$C0, $95]
}

dataStruct FrameSpearAB: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $C2, $13, $7F, $C2, $13],
  block_offsets = [$6E, $73, $FC, $F2]
}

dataStruct FrameSpearAC: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $C2, $13, $7F, $C2, $13],
  block_offsets = [$6E, $F2, $FC, $73]
}

dataStruct FrameSpearAD: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02],
  block_offsets = [$71, $EB, $71, $7B]
}

dataStruct FrameSpearAE: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C2, $13, $7F, $C2, $13],
  block_offsets = [$70, $7F, $FE, $FE]
}

dataStruct FrameSpearAF: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C2, $13, $7F, $C2, $13],
  block_offsets = [$70, $FE, $FE, $7F]
}

dataStruct FrameSpearB0: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02],
  block_offsets = [$73, $F7, $73, $07]
}

dataStruct FrameSpearB1: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C2, $13, $7F, $C2, $13],
  block_offsets = [$73, $75, $81, $F4]
}

dataStruct FrameSpearB2: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C2, $13, $7F, $C2, $13],
  block_offsets = [$73, $F4, $81, $75]
}

dataStruct FrameSpearB3: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02],
  block_offsets = [$76, $ED, $76, $7D]
}

dataStruct FrameSpear96: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$05, $74, $05, $04],
  rectangle = [$31, $38]
}

dataStruct FrameSpear97: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$00, $1C, $81, $7F, $1D, $03, $81, $7F],
  block_offsets = [$00, $0B, $00, $1B],
  rectangle = [$17, $48]
}

dataStruct FrameSpear98: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$7F, $1C, $81, $7F, $1D, $03, $82, $7F, $1C, $81, $7F, $1D, $03, $81, $7F],
  block_offsets = [$78, $0B, $78, $1B, $06, $06, $06, $16],
  rectangle = [$17, $88]
}

dataStruct FrameSpearB7: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$82, $7F, $1C, $81, $7F, $1D, $03, $C1, $1C, $7F, $1C, $03, $7F, $1D, $03],
  block_offsets = [$79, $06, $79, $0E, $7F, $08, $7F, $10],
  rectangle = [$00, $20, $88]
}

dataStruct FrameSpearB8: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C1, $1C, $7F, $1C, $03, $7F, $1D, $03, $7F, $81, $1C, $81, $1D, $81, $03, $7F],
  block_offsets = [$7A, $09, $7A, $11, $00, $07, $00, $0F],
  rectangle = [$04, $20, $88]
}

dataStruct FrameSpearB9: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$F3, $6E, $83, $6E],
  rectangle = [$1F, $82]
}

dataStruct FrameSpearBA: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $1F, $7F, $07, $7F, $04, $7F, $1E],
  block_offsets = [$8A, $70, $9A, $70],
  rectangle = [$7F, $84]
}

dataStruct FrameSpearBB: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$1F, $82, $7F, $1F, $82, $7F, $04, $7F, $1E, $7F, $04, $7F, $1E, $7F],
  block_offsets = [$83, $00, $86, $7A, $8B, $00, $8E, $7A],
  rectangle = [$20, $00, $88]
}

dataStruct FrameSpearBC: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$7F, $1F, $81, $7F, $1F, $1E, $7F, $1F, $7F, $04, $7F, $1E, $04, $7F, $1E, $04],
  block_offsets = [$86, $75, $87, $7E, $8E, $75, $8F, $7E],
  rectangle = [$20, $00, $98]
}

dataStruct FrameSpearBD: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C1, $1E, $1F, $7F, $C1, $1E, $1F, $81, $7F, $81, $04, $1E, $7F, $81, $04, $1E],
  block_offsets = [$88, $76, $89, $7C, $90, $76, $91, $7C],
  rectangle = [$24, $FC, $98]
}

dataStruct FrameSpearBE: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$70, $03, $00, $03],
  rectangle = [$02, $82]
}

dataStruct FrameSpearBF: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$04, $7F, $1E, $7F, $1F, $7F, $07, $7F],
  block_offsets = [$5B, $7D, $6B, $7D],
  rectangle = [$B1, $94]
}

dataStruct FrameSpearC0: WeaponSecondaryFrame, {
  header = $44,
  tile_commands = [$04, $7F, $1E, $7F, $04, $7F, $1E, $7F, $1F, $82, $7F, $1F, $82, $7F],
  block_offsets = [$56, $7A, $59, $07, $66, $7A, $69, $07],
  rectangle = [$92, $99]
}

dataStruct FrameSpearC1: WeaponSecondaryFrame, {
  header = $44,
  tile_commands = [$04, $7F, $1E, $04, $7F, $04, $7F, $C1, $1E, $1E, $7F, $1F, $7F, $1F, $81, $7F],
  block_offsets = [$54, $00, $58, $70, $64, $00, $68, $70],
  rectangle = [$91, $99]
}

dataStruct FrameSpearC2: WeaponSecondaryFrame, {
  header = $54,
  tile_commands = [$7F, $81, $04, $1E, $04, $7F, $1E, $04, $C1, $1E, $1F, $7F, $1F, $1E, $7F, $1F],
  block_offsets = [$68, $7B, $6B, $02, $70, $7B, $73, $02],
  rectangle = [$E0, $04, $88]
}

dataStruct FrameSpear92: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$EA, $6C, $EA, $7C]
}

dataStruct FrameSpear93: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$06, $7F, $07, $7F, $04, $7F, $05, $7F],
  block_offsets = [$FA, $05, $8A, $05],
  rectangle = [$32, $83]
}

dataStruct FrameSpear94: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$07, $82, $7F, $04, $7F, $05, $7F],
  block_offsets = [$E0, $7C, $F0, $7C]
}

dataStruct FrameSpear95: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$06, $7F, $07, $7F, $04, $7F, $05, $7F],
  block_offsets = [$FA, $7C, $8A, $7C],
  rectangle = [$30, $83]
}

dataStruct FrameSpear4F: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$05, $74, $05, $04],
  rectangle = [$31, $38]
}

dataStruct FrameSpear50: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$00, $0D, $00, $1D],
  rectangle = [$16, $39]
}

dataStruct FrameSpear51: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$F3, $6E, $83, $6E],
  rectangle = [$10, $83]
}

dataStruct FrameSpear52: WeaponSecondaryFrame, {
  header = $52,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$85, $78, $8D, $78],
  rectangle = [$1E, $FE, $93]
}

dataStruct FrameSpear53: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$70, $03, $00, $03],
  rectangle = [$02, $83]
}

dataStruct FrameSpear54: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$5C, $7D, $6C, $7D],
  rectangle = [$B0, $83]
}

dataStruct FrameSpear99: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $04, $7F, $05],
  block_offsets = [$87, $71],
  rectangle = [$10, $77]
}

dataStruct FrameSpear9A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $07, $7F],
  block_offsets = [$7D, $00],
  rectangle = [$10, $77]
}

dataStruct FrameSpear9B: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$00, $72, $00, $02],
  rectangle = [$10, $77]
}

dataStruct FrameSpearD5: WeaponSecondaryFrame, {
  header = $C6,
  tile_commands = [$C1, $28, $C1, $2C, $C1, $2A, $C1, $2E, $C1, $2A, $C1, $2E, $C1, $28, $C1, $2C, $C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$65, $60, $65, $70, $91, $80, $91, $90, $00, $07, $00, $17],
  rectangle = [$00, $EE]
}

dataStruct FrameSpearDD: WeaponSecondaryFrame, {
  header = $C6,
  tile_commands = [$C1, $30, $C1, $34, $C1, $32, $C1, $36, $C1, $32, $C1, $36, $C1, $30, $C1, $34, $7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$65, $68, $65, $78, $91, $F8, $91, $88, $84, $70, $94, $70],
  rectangle = [$00, $EE]
}

dataStruct FrameSpearDE: WeaponSecondaryFrame, {
  header = $C6,
  tile_commands = [$C1, $32, $C1, $36, $C1, $30, $C1, $34, $C1, $30, $C1, $34, $C1, $32, $C1, $36, $C1, $02, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$65, $F8, $65, $88, $91, $68, $91, $78, $00, $D9, $00, $E9],
  rectangle = [$00, $EE]
}

dataStruct FrameSpearDF: WeaponSecondaryFrame, {
  header = $C6,
  tile_commands = [$C1, $2A, $C1, $2E, $C1, $28, $C1, $2C, $C1, $28, $C1, $2C, $C1, $2A, $C1, $2E, $04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$65, $80, $65, $90, $91, $60, $91, $70, $62, $7D, $72, $7D],
  rectangle = [$00, $EE]
}

dataStruct FrameSpearC9: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $24, $7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$91, $77, $FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameSpearE6: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $24, $7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$91, $F8, $FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameSpearCB: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $24, $7F, $06, $7F, $07, $7F, $18, $7F, $19],
  block_offsets = [$91, $77, $FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameSpearE8: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $24, $7F, $06, $7F, $07, $7F, $18, $7F, $19],
  block_offsets = [$91, $F8, $FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameSpear9C: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameSpear9D: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameSpear9E: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $06, $7F, $07, $7F, $04, $7F, $05],
  block_offsets = [$FF, $73, $8F, $73],
  rectangle = [$60, $44]
}

dataStruct FrameWhipED: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$7E, $6F]
}

dataStruct FrameWhipEE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FF, $FD]
}

dataStruct FrameWhipEF: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$80, $F3]
}

dataStruct FrameWhipF3: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$77, $6D]
}

dataStruct FrameWhipF4: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$F9, $71]
}

dataStruct FrameWhipF5: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$FE, $71]
}

dataStruct FrameWhipF6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FD, $F3]
}

dataStruct FrameWhipF7: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$80, $7A]
}

dataStruct FrameWhipF8: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FA, $FE]
}

dataStruct FrameWhipF9: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $00],
  block_offsets = [$77, $81]
}

dataStruct FrameWhipFA: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$77, $FD]
}

dataStruct FrameWhipFB: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$7E, $83]
}

dataStruct FrameWhipFC: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FB, $FB]
}

dataStruct FrameWhipFD: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$80, $76]
}

dataStruct FrameWhipFE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FB, $71]
}

dataStruct FrameWhip0F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$74, $6D]
}

dataStruct FrameWhip10: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$F9, $71]
}

dataStruct FrameWhip11: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$FE, $71]
}

dataStruct FrameWhip12: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FE, $F5]
}

dataStruct FrameWhip13: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$F7, $7B]
}

dataStruct FrameWhip14: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FA, $FE]
}

dataStruct FrameWhip15: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $00],
  block_offsets = [$77, $81]
}

dataStruct FrameWhip16: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$6F, $FD]
}

dataStruct FrameWhip17: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$7A, $8D]
}

dataStruct FrameWhip18: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FE, $FD]
}

dataStruct FrameWhip19: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$FE, $71]
}

dataStruct FrameWhip1A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$71, $6D]
}

dataStruct FrameWhip22: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FB, $FB]
}

dataStruct FrameWhip23: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$80, $76]
}

dataStruct FrameWhip27: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $00],
  block_offsets = [$F9, $72]
}

dataStruct FrameWhip28: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $00],
  block_offsets = [$FA, $74]
}

dataStruct FrameWhip29: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$F9, $FC]
}

dataStruct FrameWhip2A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FB, $F6]
}

dataStruct FrameWhip2B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$7D, $FA]
}

dataStruct FrameWhip2C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FD, $F8]
}

dataStruct FrameWhip2D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FE, $F5]
}

dataStruct FrameWhip2E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$F1, $F3]
}

dataStruct FrameWhip2F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FC, $FD]
}

dataStruct FrameWhip30: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$F2, $80]
}

dataStruct FrameWhip31: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$83, $6C]
}

dataStruct FrameWhip32: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$6D, $64]
}

dataStruct FrameWhip46: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $00],
  block_offsets = [$7C, $70]
}

dataStruct FrameWhip47: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$FB, $F6]
}

dataStruct FrameWhip48: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $00],
  block_offsets = [$7E, $FF]
}

dataStruct FrameWhip24: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $0B, $7F, $C2, $08, $7F],
  block_offsets = [$72, $06, $FC, $82]
}

dataStruct FrameWhip25: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C2, $08, $7F, $0B, $82, $7F],
  block_offsets = [$70, $F7, $7C, $7B]
}

dataStruct FrameWhip26: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $08, $7F],
  block_offsets = [$F8, $FC]
}

dataStruct FrameWhip49: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$0D, $10, $7F, $11, $C2, $00, $7F],
  block_offsets = [$72, $FB, $7C, $72]
}

dataStruct FrameWhip4A: WeaponSecondaryFrame, {
  header = $D7,
  tile_commands = [$C1, $17, $81, $7F, $81, $19, $81, $7F, $81, $1A, $81, $7F, $C1, $1B, $81, $7F, $C1, $2D, $81, $7F, $C1, $2F, $7F, $C2, $31, $81, $7F],
  block_offsets = [$01, $0A, $01, $12, $01, $1A, $01, $22, $7B, $1A, $7B, $22, $03, $22],
  rectangle = [$04, $38, $4F]
}

dataStruct FrameWhip4B: WeaponSecondaryFrame, {
  header = $95,
  tile_commands = [$82, $7F, $14, $C1, $12, $C1, $15, $C1, $32, $81, $7F, $C1, $2D, $81, $7F, $C1, $2F, $7F, $31],
  block_offsets = [$00, $7C, $00, $03, $F9, $22, $80, $1A, $80, $22]
}

dataStruct FrameWhip4C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $21],
  block_offsets = [$61, $04]
}

dataStruct FrameWhip4D: WeaponSecondaryFrame, {
  header = $D7,
  tile_commands = [$7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $20, $3A, $7F, $39, $7F, $34, $7F, $C1, $35, $38, $7F, $37, $7F],
  block_offsets = [$04, $7B, $0C, $7B, $14, $7B, $1C, $7B, $16, $03, $1E, $7B, $1E, $03],
  rectangle = [$3C, $00, $C4]
}

dataStruct FrameWhip4E: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $14, $C1, $12, $C1, $15, $3A, $7F, $39, $7F, $38, $7F, $37, $7F, $34, $7F, $C1, $35],
  block_offsets = [$83, $63, $83, $73, $2C, $EC, $3C, $EC, $3C, $FC]
}

dataStruct FrameWhip4F: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$82, $7F, $14, $C1, $12, $C1, $15],
  block_offsets = [$67, $68, $67, $78]
}

dataStruct FrameWhip50: WeaponSecondaryFrame, {
  header = $57,
  tile_commands = [$1F, $7F, $20, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $7F, $38, $C1, $36, $7F, $34, $7F, $35, $7F, $3A, $7F, $39],
  block_offsets = [$E0, $F9, $E8, $F9, $F0, $F9, $F8, $F9, $E0, $FA, $E0, $82, $E8, $FA],
  rectangle = [$D4, $00, $A4]
}

dataStruct FrameWhip51: WeaponSecondaryFrame, {
  header = $14,
  tile_commands = [$C1, $21, $81, $7F, $34, $7F, $C1, $35, $38, $7F, $37, $7F, $3A, $7F, $39, $7F],
  block_offsets = [$80, $06, $E0, $7B, $E0, $03, $E8, $03]
}

dataStruct FrameWhip5B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$13, $7F, $16, $81, $7F, $12, $C1, $14],
  block_offsets = [$00, $E4, $00, $F4]
}

dataStruct FrameWhip5C: WeaponSecondaryFrame, {
  header = $D7,
  tile_commands = [$C1, $17, $81, $7F, $C1, $19, $81, $7F, $C1, $19, $81, $7F, $C1, $1B, $81, $7F, $C1, $32, $81, $7F, $C1, $2D, $81, $7F, $C1, $2F, $7F, $31],
  block_offsets = [$00, $0C, $00, $14, $00, $1C, $00, $24, $F8, $24, $80, $1C, $80, $24],
  rectangle = [$04, $38, $4F]
}

dataStruct FrameWhip5D: WeaponSecondaryFrame, {
  header = $15,
  tile_commands = [$82, $7F, $14, $C1, $12, $C1, $15, $C1, $2D, $81, $7F, $C1, $2F, $7F, $C2, $31, $81, $7F],
  block_offsets = [$FC, $02, $FC, $0A, $7A, $1C, $7A, $24, $02, $24]
}

dataStruct FrameWhip5E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$13, $7F, $16, $81, $7F, $12, $C1, $14],
  block_offsets = [$00, $E0, $00, $F0]
}

dataStruct FrameWhip5F: WeaponSecondaryFrame, {
  header = $D7,
  tile_commands = [$7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $20, $7F, $3A, $7F, $39, $7F, $38, $C1, $36, $7F, $34, $7F, $35],
  block_offsets = [$06, $FD, $0E, $FD, $16, $FD, $1E, $FD, $17, $F8, $1F, $F8, $1F, $80],
  rectangle = [$3C, $00, $C4]
}

dataStruct FrameWhip60: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$7F, $12, $C1, $14, $13, $7F, $16, $7F, $7F, $3A, $7F, $39, $7F, $34, $7F, $35, $7F, $38, $C1, $36],
  block_offsets = [$74, $00, $74, $10, $2F, $7C, $3F, $6C, $3F, $7C]
}

dataStruct FrameWhip61: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $12, $C1, $14, $13, $7F, $16, $7F],
  block_offsets = [$76, $04, $76, $14]
}

dataStruct FrameWhip62: WeaponSecondaryFrame, {
  header = $57,
  tile_commands = [$1F, $7F, $20, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $7F, $34, $7F, $35, $7F, $38, $C1, $36, $7F, $3A, $7F, $39],
  block_offsets = [$D8, $00, $E0, $00, $E8, $00, $F0, $00, $D8, $79, $D8, $01, $E0, $01],
  rectangle = [$D4, $00, $A4]
}

dataStruct FrameWhip63: WeaponSecondaryFrame, {
  header = $14,
  tile_commands = [$81, $7F, $C1, $21, $7F, $38, $C1, $36, $7F, $34, $7F, $35, $7F, $3A, $7F, $39],
  block_offsets = [$75, $F2, $D8, $F9, $D8, $81, $E0, $F9]
}

dataStruct FrameWhipD6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $00],
  block_offsets = [$7D, $F5]
}

dataStruct FrameWhip52: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $19, $81, $7F, $81, $19, $81, $7F, $81, $1A, $81, $7F, $81, $1A, $81, $7F],
  block_offsets = [$7B, $0B, $7B, $1B, $7B, $2B, $7B, $3B]
}

dataStruct FrameWhip53: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $0B, $81, $19, $81, $7F, $81, $19, $81, $7F, $81, $1A, $81, $7F, $81, $1A, $81, $7F],
  block_offsets = [$73, $77, $7F, $04, $7F, $14, $7F, $24, $7F, $34]
}

dataStruct FrameWhip54: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $19, $81, $7F, $81, $19, $81, $7F, $81, $1A, $81, $7F, $81, $1A, $81, $7F],
  block_offsets = [$01, $00, $01, $10, $01, $20, $01, $30]
}

dataStruct FrameWhip55: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $0D, $81, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F],
  block_offsets = [$76, $79, $7E, $6D, $0E, $6D, $1E, $6D, $2E, $6D]
}

dataStruct FrameWhip56: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $0D, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F],
  block_offsets = [$75, $FD, $08, $74, $18, $74, $28, $74, $38, $74]
}

dataStruct FrameWhip57: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F],
  block_offsets = [$0E, $6A, $1E, $6A, $2E, $6A, $3E, $6A]
}

dataStruct FrameWhip58: WeaponSecondaryFrame, {
  header = $94,
  tile_commands = [$1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F],
  block_offsets = [$DC, $F4, $E4, $F4, $EC, $F4, $F4, $F4]
}

dataStruct FrameWhip59: WeaponSecondaryFrame, {
  header = $94,
  tile_commands = [$1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F],
  block_offsets = [$D8, $F8, $E0, $F8, $E8, $F8, $F0, $F8]
}

dataStruct FrameWhip5A: WeaponSecondaryFrame, {
  header = $94,
  tile_commands = [$1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F, $1F, $7F],
  block_offsets = [$DC, $FD, $E4, $FD, $EC, $FD, $F4, $FD]
}

dataStruct FrameBowED: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$7A, $6F, $7A, $7F]
}

dataStruct FrameBowEE: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$6E, $6E, $7E, $6E]
}

dataStruct FrameBowEF: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C1, $20, $81, $7F, $C1, $20, $81, $7F],
  block_offsets = [$00, $73, $00, $83]
}

dataStruct FrameBowF3: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$70, $FC, $00, $FC]
}

dataStruct FrameBowF4: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$76, $FE, $76, $8E]
}

dataStruct FrameBowF5: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$73, $70, $73, $00]
}

dataStruct FrameBowF6: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$69, $7B, $79, $7B]
}

dataStruct FrameBowF7: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$78, $F9, $78, $89]
}

dataStruct FrameBowF8: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$76, $70, $76, $00]
}

dataStruct FrameBowF9: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$69, $7B, $79, $7B]
}

dataStruct FrameBowFA: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$1C, $7F, $1D, $7F, $1C, $7F, $1D, $7F],
  block_offsets = [$6F, $03, $FF, $03]
}

dataStruct FrameBowFB: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$70, $7C, $00, $7C]
}

dataStruct FrameBowFC: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$76, $6D, $76, $7D]
}

dataStruct FrameBowFD: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$78, $F5, $78, $85]
}

dataStruct FrameBowFE: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$6D, $F5, $7D, $F5]
}

dataStruct FrameBow0F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$70, $80, $00, $80]
}

dataStruct FrameBow10: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$76, $FE, $76, $8E]
}

dataStruct FrameBow11: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$73, $70, $73, $00]
}

dataStruct FrameBow12: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$1C, $7F, $1D, $7F, $1C, $7F, $1D, $7F],
  block_offsets = [$6C, $FD, $FC, $FD]
}

dataStruct FrameBow13: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $20, $81, $7F, $C1, $20, $81, $7F],
  block_offsets = [$79, $74, $79, $84]
}

dataStruct FrameBow14: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$76, $70, $76, $00]
}

dataStruct FrameBow15: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$69, $7B, $79, $7B]
}

dataStruct FrameBow16: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $1C, $7F, $1D, $7F, $1C, $7F, $1D],
  block_offsets = [$66, $82, $F6, $82]
}

dataStruct FrameBow17: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$1C, $7F, $1D, $7F, $1C, $7F, $1D, $7F],
  block_offsets = [$72, $86, $82, $86]
}

dataStruct FrameBow18: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$7A, $6E, $7A, $7E]
}

dataStruct FrameBow19: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$78, $F0, $78, $80]
}

dataStruct FrameBow1A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$1C, $7F, $1D, $7F, $1C, $7F, $1D, $7F],
  block_offsets = [$69, $75, $F9, $75]
}

dataStruct FrameBow22: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$76, $6D, $76, $7D]
}

dataStruct FrameBow23: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$78, $F5, $78, $85]
}

dataStruct FrameBow27: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$6D, $FE, $7D, $FE]
}

dataStruct FrameBow28: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$7A, $F8, $7A, $88]
}

dataStruct FrameBow29: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $22, $7F, $23, $24, $25, $81, $7F],
  block_offsets = [$70, $70, $00, $70]
}

dataStruct FrameBow2A: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$26, $7F, $0F, $7F, $27, $28, $81, $7F],
  block_offsets = [$70, $00, $78, $70]
}

dataStruct FrameBow2B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $22, $7F, $23, $C1, $24, $81, $7F],
  block_offsets = [$77, $73, $07, $73]
}

dataStruct FrameBow2C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$79, $69, $79, $79]
}

dataStruct FrameBow2D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $20, $81, $7F, $C1, $20],
  block_offsets = [$7B, $6D, $7B, $FD]
}

dataStruct FrameBow2E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$6D, $63, $6D, $73]
}

dataStruct FrameBow2F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $26, $28, $0F],
  block_offsets = [$75, $F6]
}

dataStruct FrameBow30: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$22, $7F, $23, $7F],
  block_offsets = [$6C, $F1]
}

dataStruct FrameBow31: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$7F, $EA, $7F, $FA]
}

dataStruct FrameBow32: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$0B, $7F, $0C, $7F, $0B, $7F, $0C, $7F],
  block_offsets = [$65, $6C, $F5, $6C]
}

dataStruct FrameBow46: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $26, $28, $0F, $82, $7F, $27],
  block_offsets = [$66, $FD, $66, $8D]
}

dataStruct FrameBow47: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $27, $26, $7F, $0F, $7F],
  block_offsets = [$F0, $71, $F0, $01]
}

dataStruct FrameBow48: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C2, $23, $82, $7F, $22],
  block_offsets = [$EB, $78, $FB, $78]
}

dataStruct FrameBow24: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $1C, $7F, $1D, $7F, $1C, $7F, $1D],
  block_offsets = [$6A, $7D, $FA, $7D]
}

dataStruct FrameBow25: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $1C, $7F, $1D, $7F, $1C, $7F, $1D],
  block_offsets = [$75, $72, $85, $72]
}

dataStruct FrameBow26: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$82, $7F, $22, $7F, $C2, $23],
  block_offsets = [$5E, $FC, $6E, $FC]
}

dataStruct FrameBow49: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C4, $00, $7F, $05, $7F],
  block_offsets = [$70, $08, $00, $08]
}

dataStruct FrameBow4A: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$C3, $06, $81, $7F, $0A, $7F, $81, $7F, $C1, $06],
  block_offsets = [$74, $7D, $74, $0D, $84, $7D]
}

dataStruct FrameBow4B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $0B, $7F, $0C, $7F, $0B, $7F, $0C],
  block_offsets = [$6F, $7E, $FF, $7E]
}

dataStruct FrameBow4C: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$C1, $12, $81, $7F, $12, $14, $81, $7F, $C1, $0D, $C1, $10],
  block_offsets = [$FA, $6B, $FA, $FB, $8A, $73]
}

dataStruct FrameBow4D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $15, $C1, $17, $7F, $C1, $16, $19],
  block_offsets = [$FA, $6C, $FA, $FC]
}

dataStruct FrameBow4E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$12, $1A, $81, $7F, $12, $1B, $81, $7F],
  block_offsets = [$04, $6C, $04, $FC]
}

dataStruct FrameBow4F: WeaponSecondaryFrame, {
  header = $03,
  tile_commands = [$C1, $0D, $C3, $10, $81, $7F, $12, $14, $81, $7F],
  block_offsets = [$60, $7A, $70, $72, $70, $82]
}

dataStruct FrameBow50: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $15, $C1, $17, $7F, $C1, $16, $19],
  block_offsets = [$72, $72, $72, $82]
}

dataStruct FrameBow51: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$81, $7F, $12, $1A, $81, $7F, $12, $1B],
  block_offsets = [$EC, $70, $EC, $80]
}

dataStruct FrameBowD6: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$82, $7F, $27, $7F, $26, $28, $0F],
  block_offsets = [$78, $62, $78, $72]
}

dataStruct FrameBoomerangED: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $18],
  block_offsets = [$7A, $71]
}

dataStruct FrameBoomerangEE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $18],
  block_offsets = [$7A, $FE]
}

dataStruct FrameBoomerangEF: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$7C, $76]
}

dataStruct FrameBoomerangF3: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$FE, $EA]
}

dataStruct FrameBoomerangF4: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$FD, $F5]
}

dataStruct FrameBoomerangF5: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$00, $78]
}

dataStruct FrameBoomerangF6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$7B, $7A]
}

dataStruct FrameBoomerangF7: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$03, $01]
}

dataStruct FrameBoomerangF8: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $0C],
  block_offsets = [$74, $08]
}

dataStruct FrameBoomerangF9: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $10],
  block_offsets = [$71, $04]
}

dataStruct FrameBoomerangFA: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$72, $7B]
}

dataStruct FrameBoomerangFB: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $18],
  block_offsets = [$78, $81]
}

dataStruct FrameBoomerangFC: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$78, $7F]
}

dataStruct FrameBoomerangFD: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$7E, $7D]
}

dataStruct FrameBoomerangFE: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$82, $EA]
}

dataStruct FrameBoomerang0F: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $10],
  block_offsets = [$FB, $EA]
}

dataStruct FrameBoomerang10: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$FB, $F4]
}

dataStruct FrameBoomerang11: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$00, $78]
}

dataStruct FrameBoomerang12: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$7A, $78]
}

dataStruct FrameBoomerang13: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$78, $01]
}

dataStruct FrameBoomerang14: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $08],
  block_offsets = [$76, $01]
}

dataStruct FrameBoomerang15: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $10],
  block_offsets = [$71, $04]
}

dataStruct FrameBoomerang16: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$6A, $7A]
}

dataStruct FrameBoomerang17: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $18],
  block_offsets = [$75, $85]
}

dataStruct FrameBoomerang18: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$7B, $7F]
}

dataStruct FrameBoomerang19: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$7E, $78]
}

dataStruct FrameBoomerang1A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$F8, $EB]
}

dataStruct FrameBoomerang22: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$78, $7F]
}

dataStruct FrameBoomerang23: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$7E, $7D]
}

dataStruct FrameBoomerang27: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$F8, $EE]
}

dataStruct FrameBoomerang28: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $04],
  block_offsets = [$F8, $F2]
}

dataStruct FrameBoomerang29: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$F8, $01]
}

dataStruct FrameBoomerang2A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$F4, $7F]
}

dataStruct FrameBoomerang2B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$FB, $7E]
}

dataStruct FrameBoomerang2C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$F8, $7F]
}

dataStruct FrameBoomerang46: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C2, $04, $07],
  block_offsets = [$F5, $EF]
}

dataStruct FrameBoomerang47: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $04, $07],
  block_offsets = [$F5, $7D]
}

dataStruct FrameBoomerang48: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$66, $F8]
}

dataStruct FrameBoomerang24: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$73, $07]
}

dataStruct FrameBoomerang25: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$75, $7A]
}

dataStruct FrameBoomerang26: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $C2, $09],
  block_offsets = [$F0, $77]
}

dataStruct FrameBoomerang49: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $20],
  block_offsets = [$06, $6A]
}

dataStruct FrameBoomerang4A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1C],
  block_offsets = [$05, $07]
}

dataStruct FrameBoomerang4C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $20],
  block_offsets = [$07, $65]
}

dataStruct FrameBoomerang4D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1C],
  block_offsets = [$0B, $70]
}

dataStruct FrameBoomerang4F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$FF, $87]
}

dataStruct FrameBoomerang50: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$64, $78]
}

dataStruct FrameBoomerangD6: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$F7, $78]
}

dataStruct FrameBoomerang52: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $20],
  block_offsets = [$06, $6A],
  rectangle = [$2E, $55]
}

dataStruct FrameBoomerang53: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $1C],
  block_offsets = [$05, $07],
  rectangle = [$31, $58]
}

dataStruct FrameBoomerang54: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$C3, $04],
  block_offsets = [$77, $15],
  rectangle = [$15, $66]
}

dataStruct FrameBoomerang55: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $20],
  block_offsets = [$07, $65],
  rectangle = [$2C, $55]
}

dataStruct FrameBoomerang56: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $1C],
  block_offsets = [$0B, $70],
  rectangle = [$3E, $66]
}

dataStruct FrameBoomerang57: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$C3, $04],
  block_offsets = [$7B, $0A],
  rectangle = [$33, $66]
}

dataStruct FrameBoomerang58: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$FF, $87],
  rectangle = [$04, $55]
}

dataStruct FrameBoomerang59: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$64, $78],
  rectangle = [$C2, $66]
}

dataStruct FrameBoomerang5A: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$6B, $68],
  rectangle = [$CD, $66]
}

dataStruct FrameBoomerang64: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $20, $C1, $22],
  block_offsets = [$06, $6A]
}

dataStruct FrameBoomerang65: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $24],
  block_offsets = [$0A, $EB]
}

dataStruct FrameBoomerang66: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $20, $C1, $22],
  block_offsets = [$85, $79]
}

dataStruct FrameBoomerang67: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $24],
  block_offsets = [$00, $78]
}

dataStruct FrameBoomerang68: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $20, $C1, $22],
  block_offsets = [$06, $66]
}

dataStruct FrameBoomerang69: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $24],
  block_offsets = [$0A, $E7]
}

dataStruct FrameBoomerang6A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $20, $C1, $22],
  block_offsets = [$85, $75]
}

dataStruct FrameBoomerang6B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $24],
  block_offsets = [$00, $74]
}

dataStruct FrameBoomerang6C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $20, $C1, $22],
  block_offsets = [$7C, $7C]
}

dataStruct FrameBoomerang6D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $24],
  block_offsets = [$00, $FB]
}

dataStruct FrameBoomerang92: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $20, $C1, $22],
  block_offsets = [$FB, $0A]
}

dataStruct FrameBoomerang93: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $24],
  block_offsets = [$76, $06]
}

dataStruct FrameBoomerang94: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$71, $F6]
}

dataStruct FrameBoomerang95: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $10],
  block_offsets = [$6C, $FC]
}

dataStruct FrameBoomerang96: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C2, $04, $07],
  block_offsets = [$83, $EF]
}

dataStruct FrameBoomerang97: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$0C, $0D, $0E, $0F],
  block_offsets = [$65, $EA]
}

dataStruct FrameBoomerang98: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$8D, $04]
}

dataStruct FrameBoomerang99: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$65, $7D]
}

dataStruct FrameBoomerang9A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $10],
  block_offsets = [$8D, $F5]
}

dataStruct FrameBoomerang9B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $20, $C1, $22, $C1, $20, $C1, $22],
  block_offsets = [$6A, $70, $EA, $80]
}

dataStruct FrameBoomerang9C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $24, $C3, $24],
  block_offsets = [$66, $7E, $F0, $F2]
}

dataStruct FrameBoomerang9D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $20, $C1, $22, $C1, $20, $C1, $22],
  block_offsets = [$6A, $70, $EA, $80]
}

dataStruct FrameBoomerang9E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $24, $C3, $24],
  block_offsets = [$66, $7E, $F0, $F2]
}

dataStruct FrameBoomerang9F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $20, $C1, $22, $C1, $20, $C1, $22],
  block_offsets = [$6C, $70, $EC, $80]
}

dataStruct FrameBoomerangA0: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $24, $C3, $24],
  block_offsets = [$68, $7E, $F2, $F2]
}

dataStruct FrameBoomerang5B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $0C],
  block_offsets = [$66, $FA],
  rectangle = [$C2, $44]
}

dataStruct FrameBoomerang5C: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$FC, $12],
  rectangle = [$F3, $77]
}

dataStruct FrameBoomerang5D: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $10],
  block_offsets = [$8B, $07],
  rectangle = [$33, $77]
}

dataStruct FrameBoomerang5E: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $10],
  block_offsets = [$63, $01],
  rectangle = [$B2, $44]
}

dataStruct FrameBoomerang5F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $04],
  block_offsets = [$F8, $F0],
  rectangle = [$00, $77]
}

dataStruct FrameBoomerang60: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$86, $EA],
  rectangle = [$3F, $77]
}

dataStruct FrameBoomerang61: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $0C],
  block_offsets = [$64, $E9],
  rectangle = [$BE, $44]
}

dataStruct FrameBoomerang62: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $04],
  block_offsets = [$F3, $0A],
  rectangle = [$E3, $77]
}

dataStruct FrameBoomerang63: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $08],
  block_offsets = [$87, $05],
  rectangle = [$13, $77]
}

dataStruct FrameWeaponSet0EPose6D: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$73, $EC, $83, $74]
}

dataStruct FrameWeaponSet0EPose6E: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$70, $02, $80, $02]
}

dataStruct FrameWeaponSet0EPose6F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$75, $79, $85, $F1]
}

dataStruct FrameWeaponSet0EPose73: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $02, $7F, $03, $7F, $02, $7F, $03],
  block_offsets = [$6D, $69, $FD, $69]
}

dataStruct FrameWeaponSet0EPose74: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$6F, $76, $FF, $76]
}

dataStruct FrameWeaponSet0EPose75: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$74, $75, $84, $ED]
}

dataStruct FrameWeaponSet0EPose76: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$79, $7F, $81, $EF]
}

dataStruct FrameWeaponSet0EPose77: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$74, $7F, $84, $F7]
}

dataStruct FrameWeaponSet0EPose78: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$71, $03, $81, $03]
}

dataStruct FrameWeaponSet0EPose79: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$6E, $FA, $FE, $02]
}

dataStruct FrameWeaponSet0EPose7A: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$72, $F1, $FA, $01]
}

dataStruct FrameWeaponSet0EPose7B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$79, $09, $81, $F9]
}

dataStruct FrameWeaponSet0EPose7C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$73, $00, $83, $F8]
}

dataStruct FrameWeaponSet0CPose00: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$74, $79, $84, $79]
}

dataStruct FrameWeaponSet0CPose01: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$73, $EC, $83, $74]
}

dataStruct FrameJavelin0F: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$6C, $72, $FC, $72]
}

dataStruct FrameJavelin10: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$6F, $76, $FF, $76]
}

dataStruct FrameJavelin11: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$74, $75, $84, $ED]
}

dataStruct FrameJavelin12: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$78, $7D, $80, $ED]
}

dataStruct FrameWeaponSet08Pose00: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$6D, $7F, $FD, $F7]
}

dataStruct FrameWeaponSet08Pose01: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$71, $03, $81, $03]
}

dataStruct FrameWeaponSet08Pose02: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$6E, $FA, $FE, $02]
}

dataStruct FrameWeaponSet08Pose03: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$68, $F0, $F0, $00]
}

dataStruct FrameWeaponSet08Pose04: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$71, $0E, $81, $86]
}

dataStruct FrameWeaponSet08Pose05: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $00, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$02, $73, $02, $83]
}

dataStruct FrameWeaponSet08Pose06: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$7A, $EA, $82, $7A]
}

dataStruct FrameWeaponSet08Pose07: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$68, $EC, $F8, $74]
}

dataStruct FrameWeaponSet08Pose0F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$73, $00, $83, $F8]
}

dataStruct FrameWeaponSet08Pose10: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$74, $79, $84, $79]
}

dataStruct FrameWeaponSet08Pose14: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$70, $F0, $80, $78]
}

dataStruct FrameWeaponSet08Pose15: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$78, $EE, $80, $7E]
}

dataStruct FrameWeaponSet08Pose16: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$73, $7E, $83, $F6]
}

dataStruct FrameWeaponSet08Pose17: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$77, $00, $FF, $F0]
}

dataStruct FrameWeaponSet08Pose18: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$73, $7C, $83, $F4]
}

dataStruct FrameWeaponSet08Pose19: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$7A, $7F, $82, $EF]
}

dataStruct FrameWeaponSet08Pose1A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$7B, $7E, $83, $EE]
}

dataStruct FrameWeaponSet08Pose1B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$6E, $7A, $F6, $EA]
}

dataStruct FrameWeaponSet08Pose1C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$79, $05, $81, $F5]
}

dataStruct FrameWeaponSet08Pose1D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$69, $02, $F9, $FA]
}

dataStruct FrameWeaponSet08Pose1E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$87, $E3]
}

dataStruct FrameWeaponSet08Pose1F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$6A, $6F, $F2, $DF]
}

dataStruct FrameWeaponSet0APose02: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$77, $E9, $FF, $79]
}

dataStruct FrameWeaponSet0APose03: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$79, $7E, $81, $EE]
}

dataStruct FrameWeaponSet0APose04: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$69, $05, $F1, $F5]
}

dataStruct FrameWeaponSet08Pose11: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $02, $7F, $03, $7F, $02, $7F, $03],
  block_offsets = [$6C, $7E, $FC, $7E]
}

dataStruct FrameWeaponSet08Pose12: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$6E, $7A, $FE, $7A]
}

dataStruct FrameWeaponSet08Pose13: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$68, $F4, $F8, $7C]
}

dataStruct FrameWeaponSet0APose05: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$68, $0C, $F0, $FC]
}

dataStruct FrameWeaponSet0APose08: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$64, $FA, $F4, $02]
}

dataStruct FrameWeaponSet0APose0B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$62, $76, $F2, $76]
}

dataStruct FrameWeaponSet0EPose56: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$79, $7B, $81, $EB]
}

dataStruct FrameWeaponSet10Pose05: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$72, $7A, $FA, $EA]
}

dataStruct FrameWeaponSet10Pose06: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$6A, $FC, $FA, $04]
}

dataStruct FrameWeaponSet10Pose07: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$7C, $EE, $84, $7E]
}

dataStruct FrameWeaponSet0EPose1B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $00, $81, $7F, $C1, $00],
  block_offsets = [$65, $72, $65, $82]
}

dataStruct FrameWeaponSet0EPose1C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$60, $7F, $F0, $F7]
}

dataStruct FrameWeaponSet0EPose1D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$60, $F6, $F0, $7E]
}

dataStruct FrameWeaponSet0EPose1E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $00, $81, $7F, $C1, $00],
  block_offsets = [$65, $70, $65, $80]
}

dataStruct FrameWeaponSet0EPose1F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$60, $7C, $F0, $F4]
}

dataStruct FrameWeaponSet0EPose20: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$60, $F4, $F0, $7C]
}

dataStruct FrameWeaponSet0EPose21: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $00, $81, $7F, $C1, $00],
  block_offsets = [$69, $76, $69, $86]
}

dataStruct FrameWeaponSet0EPose22: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$65, $02, $F5, $FA]
}

dataStruct FrameWeaponSet0EPose23: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$65, $FA, $F5, $02]
}

dataStruct FrameWeaponSet10Pose08: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$66, $7C, $EE, $EC]
}

dataStruct FrameWeaponSet10Pose09: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$7B, $05, $8B, $05]
}

dataStruct FrameWeaponSet10Pose0A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $11, $C1, $17],
  block_offsets = [$68, $78]
}

dataStruct FrameWeaponSet10Pose0B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$7C, $7C, $8C, $7C]
}

dataStruct FrameWeaponSet10Pose0C: WeaponSecondaryFrame, {
  header = $C7,
  tile_commands = [$7F, $21, $83, $7F, $C1, $1E, $C1, $1E, $7F, $20, $7F, $20, $7F, $21, $7F, $11, $C1, $13, $12, $7F, $C3, $15, $81, $7F],
  block_offsets = [$DF, $F0, $5F, $00, $EF, $F0, $6F, $00, $67, $70, $67, $00, $77, $78],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponSet10Pose0D: WeaponSecondaryFrame, {
  header = $C8,
  tile_commands = [$82, $7F, $C2, $22, $7F, $25, $C1, $23, $7F, $25, $82, $7F, $22, $C1, $19, $7F, $1B, $C1, $19, $7F, $C2, $1B, $81, $7F, $C1, $1C, $81, $7F],
  block_offsets = [$5F, $70, $67, $00, $EF, $F0, $F7, $80, $67, $70, $67, $80, $77, $70, $77, $80],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponSet10Pose0E: WeaponSecondaryFrame, {
  header = $C7,
  tile_commands = [$7F, $21, $83, $7F, $C1, $1E, $C1, $1E, $7F, $20, $7F, $20, $7F, $21, $7F, $11, $C1, $13, $12, $7F, $C3, $15, $81, $7F],
  block_offsets = [$DF, $F0, $5F, $00, $EF, $F0, $6F, $00, $67, $70, $67, $00, $77, $78],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponSet10Pose0F: WeaponSecondaryFrame, {
  header = $C8,
  tile_commands = [$82, $7F, $C2, $22, $7F, $25, $C1, $23, $7F, $25, $82, $7F, $22, $C1, $19, $7F, $1B, $C1, $19, $7F, $C2, $1B, $81, $7F, $C1, $1C, $81, $7F],
  block_offsets = [$5F, $70, $67, $00, $EF, $F0, $F7, $80, $67, $70, $67, $80, $77, $70, $77, $80],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponSet10Pose10: WeaponSecondaryFrame, {
  header = $C7,
  tile_commands = [$7F, $21, $83, $7F, $C1, $1E, $C1, $1E, $7F, $20, $7F, $20, $7F, $21, $7F, $11, $C1, $13, $12, $7F, $C3, $15, $81, $7F],
  block_offsets = [$E1, $F0, $61, $00, $F1, $F0, $71, $00, $69, $70, $69, $00, $79, $78],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponSet10Pose11: WeaponSecondaryFrame, {
  header = $C8,
  tile_commands = [$82, $7F, $C2, $22, $7F, $25, $C1, $23, $7F, $25, $82, $7F, $22, $C1, $19, $7F, $1B, $C1, $19, $7F, $C2, $1B, $81, $7F, $C1, $1C, $81, $7F],
  block_offsets = [$61, $70, $69, $00, $F1, $F0, $F9, $80, $69, $70, $69, $80, $79, $70, $79, $80],
  rectangle = [$D0, $66]
}

dataStruct FrameWeaponSet0EPose12: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$7C, $7B, $8C, $7B]
}

dataStruct FrameWeaponSet0EPose13: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$7C, $7D, $8C, $7D]
}

dataStruct FrameWeaponSet0EPose14: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$7C, $7C, $8C, $7C]
}

dataStruct FrameWeaponSet0EPose15: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$04, $71, $04, $81],
  rectangle = [$20, $38]
}

dataStruct FrameWeaponSet0EPose16: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$01, $05, $01, $95],
  rectangle = [$15, $38]
}

dataStruct FrameWeaponSet0EPose17: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$74, $76, $84, $76],
  rectangle = [$1F, $83]
}

dataStruct FrameWeaponSet0EPose18: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$04, $78, $94, $78],
  rectangle = [$60, $83]
}

dataStruct FrameWeaponSet0EPose19: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$74, $02, $84, $02],
  rectangle = [$11, $83]
}

dataStruct FrameWeaponSet0EPose1A: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$02, $7F, $03, $7F, $02, $7F, $03, $7F],
  block_offsets = [$63, $7E, $F3, $7E],
  rectangle = [$D0, $83]
}

dataStruct FrameWeaponSet0APose0E: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$02, $6C, $02, $FC],
  rectangle = [$2F, $56]
}

dataStruct FrameWeaponSet0APose0F: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$7F, $F6, $87, $06],
  rectangle = [$31, $66]
}

dataStruct FrameWeaponSet0APose10: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$78, $10, $80, $80],
  rectangle = [$14, $66]
}

dataStruct FrameWeaponSet0APose11: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$00, $E8, $88, $78],
  rectangle = [$2E, $56]
}

dataStruct FrameWeaponSet0APose12: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$7D, $7B, $8D, $F3],
  rectangle = [$4F, $66]
}

dataStruct FrameWeaponSet0APose13: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $00, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$7E, $05, $7E, $95],
  rectangle = [$34, $66]
}

dataStruct FrameWeaponSet0APose14: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$77, $03, $87, $FB],
  rectangle = [$22, $65]
}

dataStruct FrameWeaponSet0APose15: WeaponSecondaryFrame, {
  header = $43,
  tile_commands = [$C1, $0C, $C1, $0F, $82, $7F, $0E, $81, $7F, $C1, $0C],
  block_offsets = [$6C, $FC, $6C, $8C, $FC, $04],
  rectangle = [$D2, $66]
}

dataStruct FrameWeaponSet0APose16: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$6F, $72, $F7, $E2],
  rectangle = [$DD, $66]
}

dataStruct FrameWeaponSet0APose17: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$67, $FC, $EF, $0C],
  rectangle = [$D3, $66]
}

dataStruct FrameWeaponSet10Pose00: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$76, $87, $86, $0F],
  rectangle = [$13, $77]
}

dataStruct FrameWeaponSet10Pose01: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$65, $F5, $ED, $05],
  rectangle = [$F2, $66]
}

dataStruct FrameWeaponSet10Pose02: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$76, $79, $86, $F1],
  rectangle = [$30, $77]
}

dataStruct FrameWeaponSet10Pose03: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $00, $81, $7F, $C1, $00, $81, $7F],
  block_offsets = [$6E, $6A, $6E, $FA],
  rectangle = [$E0, $77]
}

dataStruct FrameWeaponSet10Pose04: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C3, $08, $C3, $08],
  block_offsets = [$72, $81, $82, $09],
  rectangle = [$03, $66]
}

dataStruct FrameWeaponSet12Pose00: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C4, $00, $7F, $05, $7F, $C3, $06, $7F, $06, $7F, $08],
  block_offsets = [$6D, $75, $6D, $05, $7D, $75, $7D, $85]
}

dataStruct FrameWeaponSet12Pose01: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C4, $00, $7F, $05, $7F, $C3, $06, $7F, $06, $7F, $08],
  block_offsets = [$6E, $75, $6E, $05, $7E, $75, $7E, $85]
}

dataStruct FrameWeaponSet12Pose02: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C4, $00, $7F, $05, $7F, $C3, $06, $7F, $06, $7F, $08],
  block_offsets = [$6D, $74, $6D, $04, $7D, $74, $7D, $84]
}

dataStruct FrameWeaponSet12Pose03: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C4, $00, $7F, $05, $7F, $C3, $06, $7F, $06, $7F, $08],
  block_offsets = [$6B, $74, $6B, $04, $7B, $74, $7B, $84]
}

dataStruct FrameWeaponSet12Pose04: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C4, $00, $7F, $05, $7F, $C3, $06, $7F, $06, $7F, $08],
  block_offsets = [$6D, $76, $6D, $06, $7D, $76, $7D, $86]
}

dataStruct FrameWeaponSet12Pose05: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C4, $00, $7F, $05, $7F, $C3, $06, $7F, $06, $7F, $08],
  block_offsets = [$6E, $77, $6E, $07, $7E, $77, $7E, $87]
}

dataStruct FrameGlove6E: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$52, $82, $7F, $C3, $6B, $50, $82, $7F],
  block_offsets = [$01, $0B, $78, $0C, $76, $15]
}

dataStruct FrameGlove6F: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$50, $82, $7F, $C3, $6F, $4F, $82, $7F, $52, $82, $7F],
  block_offsets = [$7E, $0B, $78, $0C, $75, $12, $06, $15]
}

dataStruct FrameGlove70: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $50, $7F, $7F, $50, $81, $7F, $C3, $73, $52, $82, $7F, $4F, $82, $7F],
  block_offsets = [$82, $08, $73, $8B, $78, $0C, $03, $11, $7A, $13]
}

dataStruct FrameGlove71: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$50, $82, $7F, $C3, $77, $52, $82, $7F, $4F, $82, $7F, $81, $7F, $51, $7F],
  block_offsets = [$7B, $05, $78, $0C, $08, $0F, $74, $12, $FE, $19]
}

dataStruct FrameGlove72: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $4C, $7F, $4C, $81, $7F, $C4, $7B, $7F, $4C, $7F, $4C, $82, $7F],
  block_offsets = [$74, $00, $04, $08, $78, $0C, $6C, $10, $7C, $18]
}

dataStruct FrameGlove73: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$82, $7F, $4D, $7F, $4D, $83, $7F, $4D, $7F, $4D, $82, $7F],
  block_offsets = [$6E, $02, $02, $02, $6E, $16, $02, $16]
}

dataStruct FrameGlove74: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $4F, $7F, $81, $7F, $4F, $7F, $81, $7F, $4F, $7F, $81, $7F, $4F, $7F],
  block_offsets = [$6A, $FE, $86, $FE, $6A, $1A, $86, $1A]
}

dataStruct FrameGlove75: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F],
  block_offsets = [$69, $FD, $87, $FD, $69, $1B, $87, $1B]
}

dataStruct FrameGlove76: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$52, $82, $7F, $C3, $6B, $50, $82, $7F],
  block_offsets = [$11, $77, $08, $78, $06, $01]
}

dataStruct FrameGlove77: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$50, $82, $7F, $C3, $6F, $4F, $82, $7F, $52, $82, $7F],
  block_offsets = [$0E, $77, $08, $78, $05, $7D, $16, $01]
}

dataStruct FrameGlove78: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $50, $7F, $7F, $50, $81, $7F, $C3, $73, $52, $82, $7F, $4F, $82, $7F],
  block_offsets = [$92, $74, $03, $F7, $08, $78, $13, $7B, $0A, $03]
}

dataStruct FrameGlove79: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$50, $82, $7F, $C3, $77, $52, $82, $7F, $4F, $82, $7F, $81, $7F, $51, $7F],
  block_offsets = [$0B, $72, $08, $78, $18, $7B, $04, $7E, $8E, $05]
}

dataStruct FrameGlove7A: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $4C, $7F, $4C, $81, $7F, $C4, $7B, $7F, $4C, $7F, $4C, $82, $7F],
  block_offsets = [$04, $6C, $14, $74, $08, $78, $7C, $7C, $0C, $04]
}

dataStruct FrameGlove7B: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$82, $7F, $4D, $7F, $4D, $83, $7F, $4D, $7F, $4D, $82, $7F],
  block_offsets = [$7E, $6E, $12, $6E, $7E, $02, $12, $02]
}

dataStruct FrameGlove7C: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $4F, $7F, $81, $7F, $4F, $7F, $81, $7F, $4F, $7F, $81, $7F, $4F, $7F],
  block_offsets = [$7A, $EA, $96, $EA, $7A, $06, $96, $06]
}

dataStruct FrameGlove7D: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F],
  block_offsets = [$79, $E9, $97, $E9, $79, $07, $97, $07]
}

dataStruct FrameGlove7E: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$52, $82, $7F, $C3, $6B, $50, $82, $7F],
  block_offsets = [$DF, $77, $E8, $78, $EA, $01]
}

dataStruct FrameGlove7F: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$50, $82, $7F, $C3, $6F, $4F, $82, $7F, $52, $82, $7F],
  block_offsets = [$E2, $77, $E8, $78, $EB, $7D, $DA, $01]
}

dataStruct FrameGlove80: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $50, $7F, $7F, $50, $81, $7F, $C3, $73, $52, $82, $7F, $4F, $82, $7F],
  block_offsets = [$5E, $74, $ED, $F7, $E8, $78, $DD, $7B, $E6, $03]
}

dataStruct FrameGlove81: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$50, $82, $7F, $C3, $77, $52, $82, $7F, $4F, $82, $7F, $81, $7F, $51, $7F],
  block_offsets = [$E5, $72, $E8, $78, $D8, $7B, $EC, $7E, $62, $05]
}

dataStruct FrameGlove82: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $4C, $7F, $4C, $81, $7F, $C4, $7B, $7F, $4C, $7F, $4C, $82, $7F],
  block_offsets = [$EC, $6C, $DC, $74, $E8, $78, $F4, $7C, $E4, $04]
}

dataStruct FrameGlove83: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$7F, $4D, $84, $7F, $81, $4D, $84, $7F, $4D, $7F],
  block_offsets = [$DE, $6E, $F2, $6E, $DE, $02, $F2, $02]
}

dataStruct FrameGlove84: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $4F, $7F, $81, $7F, $4F, $7F, $81, $7F, $4F, $7F, $81, $7F, $4F, $7F],
  block_offsets = [$5A, $EA, $F6, $EA, $5A, $06, $F6, $06]
}

dataStruct FrameGlove85: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F],
  block_offsets = [$59, $E9, $F7, $E9, $59, $07, $F7, $07]
}

dataStruct FrameWeaponSet0CPose03: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$C3, $09, $81, $7F, $C1, $0D, $7F, $00, $7F, $03, $C1, $01, $C1, $04, $7F, $06, $81, $7F, $C1, $07, $81, $7F],
  block_offsets = [$55, $03, $5A, $73, $5E, $6C, $5E, $7C, $6E, $6B, $6E, $7B]
}

dataStruct FrameWeaponSet0CPose06: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$C3, $09, $81, $7F, $C1, $0D, $7F, $00, $7F, $03, $C1, $01, $C1, $04, $7F, $06, $81, $7F, $C1, $07, $81, $7F],
  block_offsets = [$57, $03, $5C, $73, $5D, $6C, $5D, $7C, $6D, $6C, $6D, $7C]
}

dataStruct FrameWeaponSet0DPose00: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameWeaponSet0DPose06: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$50, $32]
}

dataStruct FrameWeaponSet0DPose07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $32]
}

dataStruct FrameWeaponSet0DPose08: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$14, $23]
}

dataStruct FrameWeaponSet0DPose09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$51, $32]
}

dataStruct FrameWeaponSet0DPose0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$0F, $32]
}

dataStruct FrameWeaponSet0DPose0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$23, $23]
}

dataStruct FrameWeaponSet0DPose10: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $6F],
  block_offsets = [$78, $08]
}

dataStruct FrameWeaponSet0DPose11: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F],
  block_offsets = [$6E, $FE, $6E, $12, $82, $FE, $82, $12]
}

dataStruct FrameWeaponSet0DPose0C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $6F],
  block_offsets = [$08, $78]
}

dataStruct FrameWeaponSet0DPose0D: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F],
  block_offsets = [$7E, $EE, $7E, $02, $92, $EE, $92, $02]
}

dataStruct FrameWeaponSet0DPose0E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $6F],
  block_offsets = [$68, $78]
}

dataStruct FrameWeaponSet0DPose0F: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F, $81, $7F, $50, $7F],
  block_offsets = [$5E, $EE, $5E, $02, $F2, $EE, $F2, $02]
}

dataStruct FrameWeaponSet0BPose00: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $0A],
  block_offsets = [$7C, $78]
}

dataStruct FrameWeaponSet0BPose02: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $0A],
  block_offsets = [$7C, $77]
}

dataStruct FrameWeaponSet0BPose03: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $0A],
  block_offsets = [$7A, $78]
}

dataStruct FrameWeaponSet0BPose05: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $0A],
  block_offsets = [$7B, $79]
}

dataStruct FrameWeaponSet0BPose06: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $0A],
  block_offsets = [$7C, $79]
}

dataStruct FrameWeaponSet09Pose00: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$78, $78]
}

dataStruct FrameWeaponSet09Pose01: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $04],
  block_offsets = [$78, $F8]
}

dataStruct FrameWeaponSet11Pose00: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$7F, $24, $7F, $27, $C1, $25, $C1, $28, $7F, $2A, $7F, $2D, $C1, $2B, $C1, $2E],
  block_offsets = [$70, $6C, $70, $7C, $00, $6C, $00, $7C]
}

dataStruct FrameWeaponSet11Pose01: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$C1, $25, $C1, $28, $7F, $24, $7F, $27, $C1, $2B, $C1, $2E, $7F, $2A, $7F, $2D],
  block_offsets = [$70, $F4, $70, $84, $00, $F4, $00, $84]
}

dataStruct FrameWeaponSet15Pose00: WeaponSecondaryFrame, {
  header = $97,
  tile_commands = [$81, $7F, $C1, $00, $82, $7F, $00, $C3, $02, $7F, $02, $7F, $04, $18, $7F, $7F, $7F, $18, $82, $7F, $18, $82, $7F],
  block_offsets = [$5F, $78, $5F, $80, $67, $78, $67, $80, $6E, $7C, $72, $7D, $76, $7E]
}

dataStruct FrameWeaponSet15Pose03: WeaponSecondaryFrame, {
  header = $97,
  tile_commands = [$82, $7F, $00, $81, $7F, $C1, $00, $7F, $02, $7F, $04, $C3, $02, $18, $7F, $7F, $7F, $18, $82, $7F, $18, $82, $7F],
  block_offsets = [$5F, $78, $5F, $80, $67, $78, $67, $80, $6E, $FC, $72, $FB, $76, $FA]
}

dataStruct FrameWeaponSet14Pose00: WeaponSecondaryFrame, {
  header = $97,
  tile_commands = [$C3, $06, $C3, $06, $C3, $0A, $C3, $0A, $18, $7F, $7F, $7F, $18, $82, $7F, $18, $82, $7F],
  block_offsets = [$5F, $76, $5F, $FE, $67, $76, $67, $FE, $6F, $7C, $73, $7D, $77, $7E]
}

dataStruct FrameWeaponSet14Pose03: WeaponSecondaryFrame, {
  header = $97,
  tile_commands = [$C3, $06, $C3, $06, $C3, $0A, $C3, $0A, $18, $7F, $7F, $7F, $18, $82, $7F, $18, $82, $7F],
  block_offsets = [$5F, $7A, $5F, $82, $67, $7A, $67, $82, $6F, $FC, $73, $FB, $77, $FA]
}

dataStruct FrameWeaponSet13Pose00: WeaponSecondaryFrame, {
  header = $99,
  tile_commands = [$C1, $0E, $11, $13, $C1, $0E, $11, $13, $7F, $10, $7F, $12, $7F, $10, $7F, $12, $C3, $14, $C3, $14, $18, $82, $7F, $18, $82, $7F, $18, $82, $7F],
  block_offsets = [$60, $78, $60, $80, $64, $70, $64, $87, $68, $78, $68, $80, $70, $7E, $74, $7E, $78, $7F]
}

dataStruct FrameWeaponSet13Pose03: WeaponSecondaryFrame, {
  header = $99,
  tile_commands = [$C1, $0E, $11, $13, $C1, $0E, $11, $13, $7F, $10, $7F, $12, $7F, $10, $7F, $12, $C3, $14, $C3, $14, $18, $82, $7F, $18, $82, $7F, $18, $82, $7F],
  block_offsets = [$60, $7A, $60, $81, $64, $72, $64, $89, $68, $7A, $68, $81, $70, $00, $74, $7F, $78, $7F]
}

dataStruct FrameGloveEA: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $00],
  block_offsets = [$60, $7C]
}

dataStruct FrameGloveEB: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02],
  block_offsets = [$61, $73, $61, $83]
}

dataStruct FrameGloveEC: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $00],
  block_offsets = [$60, $FA]
}

dataStruct FrameNemesisOwlWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $78]
}

dataStruct FrameNemesisOwlWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $78]
}

dataStruct FrameLullabudWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $55]
}

dataStruct FrameLullabudWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $55]
}

dataStruct FrameLullabudWeapon13: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$02, $55]
}

dataStruct FrameWeaponStoredRectangle05: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $44]
}

dataStruct FrameBasiliskWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $55]
}

dataStruct FrameBasiliskWeapon08: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $55]
}

dataStruct FrameBasiliskWeapon09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$08, $55]
}

dataStruct FrameBlatWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $8A]
}

dataStruct FrameBlatWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $9A]
}

dataStruct FrameBuzzBeeWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$21, $55]
}

dataStruct FrameEggatriceWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $89]
}

dataStruct FrameEggatriceWeapon0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $89]
}

dataStruct FrameEggatriceWeapon10: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $89]
}

dataStruct FrameWeaponSet1FPose09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$21, $77]
}

dataStruct FrameWeaponSet1FPose0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$12, $77]
}

dataStruct FrameWeaponSet1FPose0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$42, $77]
}

dataStruct FrameSteamedCrabWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$65, $44]
}

dataStruct FrameSteamedCrabWeapon0C: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $24, $44]
}

dataStruct FrameSteamedCrabWeapon0D: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$18, $34, $44]
}

dataStruct FrameSteamedCrabWeapon0E: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $3C, $44]
}

dataStruct FrameSteamedCrabWeapon0F: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E8, $38, $44]
}

dataStruct FrameSteamedCrabWeapon10: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D4, $30, $45]
}

dataStruct FrameSteamedCrabWeapon11: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$C8, $20, $44]
}

dataStruct FrameSteamedCrabWeapon12: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$C4, $00, $44]
}

dataStruct FrameSteamedCrabWeapon13: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$C8, $E8, $44]
}

dataStruct FrameSteamedCrabWeapon14: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D4, $D4, $44]
}

dataStruct FrameSteamedCrabWeapon15: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E8, $CC, $44]
}

dataStruct FrameSteamedCrabWeapon16: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $C8, $44]
}

dataStruct FrameSteamedCrabWeapon17: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$18, $CC, $44]
}

dataStruct FrameSteamedCrabWeapon18: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$2C, $D0, $44]
}

dataStruct FrameSteamedCrabWeapon19: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$38, $E8, $44]
}

dataStruct FrameSteamedCrabWeapon1A: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$3C, $00, $44]
}

dataStruct FrameSteamedCrabWeapon1B: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$38, $1C, $44]
}

dataStruct FrameSteamedCrabWeapon1C: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$2C, $2C, $44]
}

dataStruct FrameSteamedCrabWeapon1D: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$18, $34, $44]
}

dataStruct FrameSteamedCrabWeapon1E: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $3C, $44]
}

dataStruct FrameSteamedCrabWeapon1F: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E8, $38, $44]
}

dataStruct FrameSteamedCrabWeapon20: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$DC, $2C, $44]
}

dataStruct FrameSteamedCrabWeapon21: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D8, $24, $44]
}

dataStruct FrameSteamedCrabWeapon22: WeaponSecondaryFrame, {
  header = $D0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D8, $10, $44]
}

dataStruct FrameSteamedCrabWeapon23: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$91, $44]
}

dataStruct FrameSteamedCrabWeapon24: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$DE, $44]
}

dataStruct FrameFierceHeadWeapon05: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $66]
}

dataStruct FrameWeaponStoredRectangle06: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $66]
}

dataStruct FrameFierceHeadWeapon06: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $32]
}

dataStruct FrameFierceHeadWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $55]
}

dataStruct FrameFierceHeadWeapon08: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $66]
}

dataStruct FrameEvilSwordWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $74]
}

dataStruct FrameEvilSwordWeapon08: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $55]
}

dataStruct FrameEvilSwordWeapon06: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $48]
}

dataStruct FrameEyeSpyWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $55]
}

dataStruct FrameEyeSpyWeapon0E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $55]
}

dataStruct FrameWeaponStoredRectangle07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $44]
}

dataStruct FrameWeaponStoredRectangle08: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $44]
}

dataStruct FrameIffishWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $55]
}

dataStruct FrameIffishWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $55]
}

dataStruct FrameWeaponStoredRectangle09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameWeaponStoredRectangle0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $77]
}

dataStruct FrameWeaponStoredRectangle0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameWeaponStoredRectangle0C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $96]
}

dataStruct FrameMarmablueWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $6A]
}

dataStruct FrameWeaponStoredRectangle0D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $8A]
}

dataStruct FrameGriffinHandWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $88]
}

dataStruct FrameGriffinHandWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $88]
}

dataStruct FrameGriffinHandWeapon09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$EF, $88]
}

dataStruct FrameGreenDropWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $66]
}

dataStruct FrameGreenDropWeapon13: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $66]
}

dataStruct FrameGreenDropWeapon17: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $48]
}

dataStruct FrameGreenDropWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $38]
}

dataStruct FrameGreenDropWeapon15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $58]
}

dataStruct FrameEmbermanWeapon09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $AE]
}

dataStruct FrameEmbermanWeapon0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $8E]
}

dataStruct FrameEmbermanWeapon10: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $88]
}

dataStruct FrameEmbermanWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $88]
}

dataStruct FrameCrawlerWeapon15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$02, $66]
}

dataStruct FrameCrawlerWeapon0E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $66]
}

dataStruct FrameCrawlerWeapon17: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $66]
}

dataStruct FrameCrawlerWeapon13: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $66]
}

dataStruct FrameCrawlerWeapon16: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$03, $76]
}

dataStruct FrameCrawlerWeapon18: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $66]
}

dataStruct FrameCrawlerWeapon0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$08, $99]
}

dataStruct FrameCrawlerWeapon10: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $99]
}

dataStruct FrameCrawlerWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $99]
}

dataStruct FrameCrawlerWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$D0, $99]
}

dataStruct FrameCrawlerWeapon0C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$2B, $65]
}

dataStruct FrameCrawlerWeapon0D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$60, $66]
}

dataStruct FrameMysticBookWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameMysticBookWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $88]
}

dataStruct FrameWeaponStoredRectangle0E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $88]
}

dataStruct FrameWeaponStoredRectangle0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $99]
}

dataStruct FramePolterChairWeapon0C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $66]
}

dataStruct FramePolterChairWeapon0D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $66]
}

dataStruct FrameWeaponStoredEmpty01: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameMushboomWeapon1E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameMushboomWeapon15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $AA]
}

dataStruct FrameMushboomWeapon1D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $99]
}

dataStruct FrameWeaponStoredRectangle10: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $EE]
}

dataStruct FrameMimicBoxWeapon0D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $77]
}

dataStruct FrameMimicBoxWeapon0C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$02, $77]
}

dataStruct FramePebblerWeapon17: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $66]
}

dataStruct FrameWeaponStoredRectangle11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $66]
}

dataStruct FrameWeaponStoredRectangle12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $66]
}

dataStruct FrameWeaponStoredRectangle13: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $56]
}

dataStruct FramePebblerWeapon1E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$CE, $66]
}

dataStruct FramePebblerWeapon1F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$CD, $87]
}

dataStruct FramePebblerWeapon20: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$EC, $C9]
}

dataStruct FramePebblerWeapon21: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$1B, $DD]
}

dataStruct FramePebblerWeapon22: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$49, $CF]
}

dataStruct FramePebblerWeapon23: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$61, $FF]
}

dataStruct FramePebblerWeapon24: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$42, $FF]
}

dataStruct FramePebblerWeapon25: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$12, $FF]
}

dataStruct FramePebblerWeapon26: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F2, $FF]
}

dataStruct FramePebblerWeapon27: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $EE]
}

dataStruct FramePebblerWeapon2B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $55]
}

dataStruct FramePebblerWeapon2C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$B0, $84]
}

dataStruct FramePebblerWeapon2D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$B1, $A7]
}

dataStruct FramePebblerWeapon2E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E2, $FD]
}

dataStruct FramePebblerWeapon2F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E5, $FC]
}

dataStruct FramePebblerWeapon30: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$44, $CF]
}

dataStruct FramePebblerWeapon31: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$41, $CF]
}

dataStruct FramePebblerWeapon32: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$3D, $EE]
}

dataStruct FramePebblerWeapon33: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$1E, $FC]
}

dataStruct FramePebblerWeapon34: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$ED, $DC]
}

dataStruct FramePebblerWeapon35: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$DD, $EF]
}

dataStruct FramePebblerWeapon36: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$EE, $DC]
}

dataStruct FramePebblerWeapon37: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$DD, $CC]
}

dataStruct FrameWeaponStoredRectangle14: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $44]
}

dataStruct FrameWeaponStoredEmpty02: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameRabiteWeapon0D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $66]
}

dataStruct FrameRabiteWeapon0E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $36]
}

dataStruct FrameRabiteWeapon0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $66]
}

dataStruct FrameRabiteWeapon10: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $66]
}

dataStruct FrameRabiteWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $88]
}

dataStruct FrameRabiteWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$82, $77]
}

dataStruct FrameRabiteWeapon0C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $77]
}

dataStruct FrameWeaponStoredEmpty03: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameSandStingerWeapon0A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $66]
}

dataStruct FrameSandStingerWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F1, $66]
}

dataStruct FrameSandStingerWeapon08: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $66]
}

dataStruct FrameSandStingerWeapon09: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E1, $86]
}

dataStruct FrameSandStingerWeapon0B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $66]
}

dataStruct FrameWeaponStoredRectangle15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$12, $55]
}

dataStruct FrameSandStingerWeapon0C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $44]
}

dataStruct FrameSandStingerWeapon0D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $44]
}

dataStruct FrameSandStingerWeapon0E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $44]
}

dataStruct FrameSandStingerWeapon0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$21, $44]
}

dataStruct FrameSandStingerWeapon10: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$11, $44]
}

dataStruct FrameSandStingerWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$71, $44]
}

dataStruct FrameSandStingerWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$21, $44]
}

dataStruct FrameSandStingerWeapon13: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $44]
}

dataStruct FrameSandStingerWeapon14: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F1, $44]
}

dataStruct FrameSandStingerWeapon1A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$C0, $44]
}

dataStruct FrameSandStingerWeapon1B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$B0, $44]
}

dataStruct FrameSandStingerWeapon1C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$90, $44]
}

dataStruct FrameSandStingerWeapon1D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$61, $44]
}

dataStruct FrameSandStingerWeapon1E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$41, $44]
}

dataStruct FrameSandStingerWeapon1F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$31, $44]
}

dataStruct FrameSandStingerWeapon20: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$25, $44]
}

dataStruct FrameSandStingerWeapon21: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$05, $44]
}

dataStruct FrameSandStingerWeapon22: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F5, $55]
}

dataStruct FrameSpiderLegsWeapon07: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $88]
}

dataStruct FrameWeaponStoredEmpty04: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameShellblastWeapon14: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $66]
}

dataStruct FrameShellblastWeapon16: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $68]
}

dataStruct FrameWeaponStoredEmpty05: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameChessKnightWeapon0F: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $A7]
}

dataStruct FrameWerewolfWeapon24: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $46]
}

dataStruct FrameWerewolfWeapon25: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $45]
}

dataStruct FrameWerewolfWeapon14: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $66]
}

dataStruct FrameWerewolfWeapon15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$2F, $66]
}

dataStruct FrameWerewolfWeapon16: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$04, $66]
}

dataStruct FrameWerewolfWeapon17: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$DF, $66]
}

dataStruct FrameWerewolfWeapon28: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$20, $A6]
}

dataStruct FrameWerewolfWeapon29: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$0C, $6A]
}

dataStruct FrameWerewolfWeapon2A: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E8, $96]
}

dataStruct FrameWerewolfWeapon1C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$38, $47]
}

dataStruct FrameWerewolfWeapon1D: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F2, $66]
}

dataStruct FrameWerewolfWeapon2B: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $AA]
}

dataStruct FrameWerewolfWeapon2C: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $AA]
}

dataStruct FrameWeaponStoredEmpty06: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameHowlerWeapon14: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $8A]
}

dataStruct FrameHowlerWeapon15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F2, $7C]
}

dataStruct FrameHowlerWeapon16: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $8A]
}

dataStruct FrameHowlerWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $A7]
}

dataStruct FrameHowlerWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$F0, $A7]
}

dataStruct FrameHowlerWeapon18: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$E0, $A7]
}

dataStruct FrameHowlerWeapon0E: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$15, $88]
}

dataStruct FrameZombieWeapon14: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $8A]
}

dataStruct FrameZombieWeapon15: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $6A]
}

dataStruct FrameZombieWeapon16: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $87]
}

dataStruct FrameZombieWeapon17: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$80, $78]
}

dataStruct FrameZombieWeapon19: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$00, $6A]
}

dataStruct FrameZombieWeapon11: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$30, $44]
}

dataStruct FrameZombieWeapon12: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$10, $58]
}

dataStruct FrameZombieWeapon13: WeaponSecondaryFrame, {
  header = $C0,
  tile_commands = [],
  block_offsets = [],
  rectangle = [$01, $66]
}

dataStruct FrameWeaponStoredEmpty07: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameDarkFunkWeapon13: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $00, $7F],
  block_offsets = [$7C, $0A],
  rectangle = [$24, $22]
}

dataStruct FrameDarkFunkWeapon14: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $01, $7F, $00, $7F, $00, $7F],
  block_offsets = [$7B, $11, $7F, $09],
  rectangle = [$25, $22]
}

dataStruct FrameDarkFunkWeapon15: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $01, $7F, $C3, $02, $01, $82, $7F],
  block_offsets = [$6E, $10, $7E, $18, $0E, $10],
  rectangle = [$17, $85]
}

dataStruct FrameDarkFunkWeapon16: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$C3, $02, $C3, $02, $C3, $02],
  block_offsets = [$77, $10, $7F, $14, $06, $10],
  rectangle = [$04, $30, $A4]
}

dataStruct FrameDarkFunkWeapon17: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$C3, $02, $C3, $02, $C3, $02],
  block_offsets = [$77, $1C, $7F, $20, $06, $1C],
  rectangle = [$04, $44, $A6]
}

dataStruct FrameDarkFunkWeapon18: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$C3, $02, $C3, $02, $C3, $02],
  block_offsets = [$77, $28, $7F, $2C, $06, $28],
  rectangle = [$04, $5C, $A5]
}

dataStruct FrameBasiliskWeapon0C: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $6F, $81, $02],
  block_offsets = [$7C, $06],
  rectangle = [$24, $24]
}

dataStruct FrameBasiliskWeapon0D: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$81, $6F, $02, $01, $81, $03, $00, $02],
  block_offsets = [$7E, $03, $7E, $0B],
  rectangle = [$08, $20, $33]
}

dataStruct FrameBasiliskWeapon0E: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$03, $6F, $C1, $02, $81, $6F, $81, $03, $6F, $81, $01, $00, $02, $6F, $02, $6F],
  block_offsets = [$76, $0D, $7E, $03, $7E, $0B, $7E, $13],
  rectangle = [$04, $24, $54]
}

dataStruct FrameBasiliskWeapon0F: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$81, $03, $02, $6F, $03, $6F, $01, $03, $6F, $81, $03, $81, $01, $03, $C1, $01],
  block_offsets = [$76, $89, $76, $11, $7E, $0B, $FE, $13],
  rectangle = [$00, $2C, $45]
}

dataStruct FrameBasiliskWeapon10: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$03, $81, $6F, $81, $03, $6F, $81, $03, $6F, $03, $81, $6F],
  block_offsets = [$64, $8E, $64, $1E, $74, $20]
}

dataStruct FrameFierceHeadWeapon09: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $03, $7F, $81, $01, $81, $7F],
  block_offsets = [$77, $F4, $06, $78],
  rectangle = [$30, $34]
}

dataStruct FrameFierceHeadWeapon0A: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$81, $7F, $03, $7F, $81, $01, $81, $00, $7F, $01, $81, $7F, $01, $82, $7F],
  block_offsets = [$7A, $7C, $09, $78, $0F, $68, $0F, $08],
  rectangle = [$50, $36]
}

dataStruct FrameFierceHeadWeapon0B: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$81, $7F, $82, $03, $7F, $82, $03, $7F, $81, $03, $81, $02, $81, $03],
  block_offsets = [$04, $7C, $0A, $F7, $0A, $01, $0C, $7C],
  rectangle = [$20, $00, $58]
}

dataStruct FrameFierceHeadWeapon0C: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$01, $7F, $01, $81, $7F, $03, $81, $7F],
  block_offsets = [$78, $0C, $7C, $7E],
  rectangle = [$04, $43]
}

dataStruct FrameFierceHeadWeapon0D: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$82, $7F, $81, $01, $C1, $00, $00, $7F, $03, $82, $7F, $01, $81, $7F],
  block_offsets = [$68, $11, $78, $13, $7C, $05, $08, $11],
  rectangle = [$17, $54]
}

dataStruct FrameFierceHeadWeapon0E: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$7F, $82, $03, $7F, $03, $7F, $03, $C1, $02, $C1, $02, $7F, $82, $03],
  block_offsets = [$77, $0C, $7C, $06, $7C, $0E, $81, $0C],
  rectangle = [$00, $24, $64]
}

dataStruct FrameFierceHeadWeapon0F: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$81, $7F, $81, $01, $7F, $03, $81, $7F],
  block_offsets = [$65, $78, $74, $74],
  rectangle = [$C0, $34]
}

dataStruct FrameFierceHeadWeapon10: WeaponSecondaryFrame, {
  header = $44,
  tile_commands = [$81, $00, $81, $01, $7F, $01, $81, $7F, $01, $82, $7F, $03, $82, $7F],
  block_offsets = [$62, $78, $64, $68, $64, $08, $6F, $7C],
  rectangle = [$A0, $48]
}

dataStruct FrameFierceHeadWeapon11: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$81, $03, $81, $02, $81, $03, $7F, $82, $03, $7F, $82, $03, $81, $7F],
  block_offsets = [$58, $78, $5C, $6D, $5C, $83, $68, $78],
  rectangle = [$90, $48]
}

dataStruct FrameMushboomWeapon19: WeaponSecondaryFrame, {
  header = $C5,
  tile_commands = [$81, $7F, $81, $02, $7F, $01, $7F, $02, $83, $00, $01, $7F, $02, $7F, $02, $01, $81, $7F],
  block_offsets = [$6C, $78, $78, $6C, $78, $78, $78, $04, $04, $78],
  rectangle = [$00, $66]
}

dataStruct FrameMushboomWeapon1A: WeaponSecondaryFrame, {
  header = $C8,
  tile_commands = [$7F, $81, $03, $00, $03, $7F, $01, $03, $C2, $01, $01, $C2, $00, $82, $02, $C2, $01, $02, $C2, $01, $01, $7F, $03, $C1, $02, $03, $7F],
  block_offsets = [$68, $68, $68, $08, $6A, $78, $78, $6A, $78, $06, $06, $78, $08, $68, $08, $08],
  rectangle = [$00, $AA]
}

dataStruct FrameMushboomWeapon1B: WeaponSecondaryFrame, {
  header = $C8,
  tile_commands = [$82, $02, $01, $03, $C2, $01, $C1, $02, $03, $83, $02, $C1, $01, $C1, $01, $81, $02, $81, $03, $C1, $02, $81, $02, $03, $82, $02, $01],
  block_offsets = [$66, $78, $68, $68, $68, $08, $78, $66, $78, $0A, $08, $68, $08, $08, $0A, $78],
  rectangle = [$00, $CC]
}

dataStruct FrameMushboomWeapon1C: WeaponSecondaryFrame, {
  header = $CA,
  tile_commands = [$81, $03, $C1, $02, $03, $C1, $02, $03, $C1, $02, $81, $03, $01, $85, $03, $81, $01, $82, $03, $02, $01, $81, $03, $C1, $02, $03, $01, $03, $01, $82, $03, $C1, $02, $03],
  block_offsets = [$60, $78, $64, $68, $64, $08, $70, $60, $70, $10, $00, $60, $00, $10, $0C, $68, $0C, $08, $10, $78],
  rectangle = [$00, $EE]
}

dataStruct FrameIffishWeapon3A: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $00, $7F, $01, $81, $00, $81, $01],
  block_offsets = [$70, $74, $75, $78],
  rectangle = [$E0, $44]
}

dataStruct FrameIffishWeapon24: WeaponSecondaryFrame, {
  header = $43,
  tile_commands = [$7F, $00, $7F, $01, $7F, $00, $7F, $01, $00, $7F, $01, $7F],
  block_offsets = [$67, $74, $6D, $6F, $6D, $01],
  rectangle = [$C0, $44]
}

dataStruct FrameIffishWeapon23: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$7F, $00, $7F, $01, $7F, $00, $7F, $01, $00, $7F, $01, $7F],
  block_offsets = [$6C, $7A, $70, $77, $70, $01],
  rectangle = [$E0, $00, $56]
}

dataStruct FrameIffishWeapon25: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$7F, $00, $7F, $01, $7F, $00, $7F, $01, $00, $7F, $01, $7F],
  block_offsets = [$62, $7A, $66, $77, $66, $01],
  rectangle = [$CC, $00, $56]
}

dataStruct FrameIffishWeapon38: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$02, $7F, $C1, $03, $02, $7F, $C1, $03, $02, $7F, $C1, $03],
  block_offsets = [$74, $0E, $7A, $08, $7C, $10],
  rectangle = [$15, $55]
}

dataStruct FrameIffishWeapon1E: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$02, $7F, $C1, $03, $02, $7F, $C1, $03, $02, $7F, $C1, $03],
  block_offsets = [$73, $17, $7B, $11, $7C, $1A],
  rectangle = [$17, $55]
}

dataStruct FrameIffishWeapon1D: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$02, $7F, $C1, $03, $02, $7F, $C1, $03, $02, $7F, $C1, $03],
  block_offsets = [$7A, $10, $7F, $0D, $7F, $12],
  rectangle = [$04, $28, $66]
}

dataStruct FrameIffishWeapon1F: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$02, $7F, $C1, $03, $02, $7F, $C1, $03, $02, $7F, $C1, $03],
  block_offsets = [$7C, $17, $01, $1A, $01, $14],
  rectangle = [$08, $34, $66]
}

dataStruct FrameIffishWeapon39: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $00, $81, $01, $00, $7F, $01, $7F],
  block_offsets = [$83, $78, $88, $7C],
  rectangle = [$40, $44]
}

dataStruct FrameIffishWeapon21: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$7F, $00, $7F, $01, $00, $7F, $01, $7F, $00, $7F, $01, $7F],
  block_offsets = [$89, $6F, $89, $01, $8F, $7C],
  rectangle = [$60, $46]
}

dataStruct FrameIffishWeapon20: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$7F, $00, $7F, $01, $00, $7F, $01, $7F, $00, $7F, $01, $7F],
  block_offsets = [$8A, $77, $8A, $01, $8E, $7E],
  rectangle = [$24, $00, $56]
}

dataStruct FrameIffishWeapon22: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$7F, $00, $7F, $01, $00, $7F, $01, $7F, $00, $7F, $01, $7F],
  block_offsets = [$8F, $77, $8F, $01, $93, $7E],
  rectangle = [$30, $00, $56]
}

dataStruct FrameWeaponSet1FPose05: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C1, $00, $81, $7F, $C1, $00],
  block_offsets = [$03, $0D, $93, $0D],
  rectangle = [$56, $22]
}

dataStruct FrameWeaponSet1FPose07: WeaponSecondaryFrame, {
  header = $D1,
  tile_commands = [$C1, $08, $C1, $06],
  block_offsets = [$88, $0C],
  rectangle = [$1C, $24, $22]
}

dataStruct FrameWeaponSet1FPose08: WeaponSecondaryFrame, {
  header = $D1,
  tile_commands = [$C1, $14, $C1, $12],
  block_offsets = [$8B, $12],
  rectangle = [$20, $2C, $22]
}

dataStruct FrameWeaponSet1FPose0C: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$25, $20, $7F, $24, $C1, $22, $7F, $21],
  block_offsets = [$8A, $14, $8E, $18],
  rectangle = [$24, $38, $33]
}

dataStruct FrameWeaponSet1FPose0D: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$25, $20, $7F, $24, $C1, $22, $7F, $21],
  block_offsets = [$8E, $1C, $92, $20],
  rectangle = [$2C, $48, $33]
}

dataStruct FrameWaterThugWeapon00: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $2A, $7F, $2B],
  block_offsets = [$75, $6A]
}

dataStruct FrameWaterThugWeapon01: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$75, $F2]
}

dataStruct FrameWaterThugWeapon02: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$76, $6E]
}

dataStruct FrameWaterThugWeapon03: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$76, $FC]
}

dataStruct FrameWaterThugWeapon04: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $2A, $7F, $2B],
  block_offsets = [$75, $7A]
}

dataStruct FrameWaterThugWeapon05: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $36],
  block_offsets = [$7B, $7E]
}

dataStruct FrameWaterThugWeapon06: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $2A, $7F, $2B],
  block_offsets = [$74, $7F]
}

dataStruct FrameWaterThugWeapon07: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $32],
  block_offsets = [$77, $82]
}

dataStruct FrameWaterThugWeapon08: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $32],
  block_offsets = [$75, $7D]
}

dataStruct FrameWaterThugWeapon12: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$6D, $6A]
}

dataStruct FrameWaterThugWeapon13: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $36],
  block_offsets = [$81, $E6]
}

dataStruct FrameWaterThugWeapon14: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $32],
  block_offsets = [$75, $6C]
}

dataStruct FrameWaterThugWeapon16: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$78, $F5]
}

dataStruct FrameWaterThugWeapon18: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$78, $81]
}

dataStruct FrameWaterThugWeapon20: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $37, $81, $7F],
  block_offsets = [$7D, $EC]
}

dataStruct FrameWaterThugWeapon21: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $2C],
  block_offsets = [$78, $0A]
}

dataStruct FrameWaterThugWeapon22: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $37, $81, $7F],
  block_offsets = [$7C, $7E]
}

dataStruct FrameWaterThugWeapon23: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $2C],
  block_offsets = [$78, $E5]
}

dataStruct FrameWaterThugWeapon24: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$71, $F1]
}

dataStruct FrameWaterThugWeapon25: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$FC, $6D]
}

dataStruct FrameImpWeapon00: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $2A, $7F, $2B],
  block_offsets = [$72, $70]
}

dataStruct FrameImpWeapon01: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$73, $74]
}

dataStruct FrameWeaponStoredPose01: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$6C, $6C]
}

dataStruct FrameWeaponStoredPose02: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$2A, $7F, $2B, $7F],
  block_offsets = [$FF, $00]
}

dataStruct FrameWeaponStoredPose03: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $36],
  block_offsets = [$84, $7A]
}

dataStruct FrameImpWeapon0A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$6D, $ED]
}

dataStruct FrameImpWeapon0C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $2A, $7F, $2B],
  block_offsets = [$71, $6E]
}

dataStruct FrameImpWeapon0D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$71, $72]
}

dataStruct FrameWeaponStoredPose04: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$6E, $6F]
}

dataStruct FrameImpWeapon1C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $32],
  block_offsets = [$71, $FE]
}

dataStruct FrameImpWeapon1D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $2C, $81, $7F],
  block_offsets = [$78, $0C]
}

dataStruct FrameSteamedCrabWeapon04: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $81, $00, $81, $7F, $00, $7F],
  block_offsets = [$73, $78, $78, $7C]
}

dataStruct FrameSteamedCrabWeapon05: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $81, $00, $82, $7F, $01, $00, $84, $7F, $01, $7F, $01, $82, $7F],
  block_offsets = [$75, $78, $78, $68, $78, $7C, $78, $08, $0C, $7C]
}

dataStruct FrameSteamedCrabWeapon06: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$81, $7F, $01, $7F, $C3, $02, $C3, $02, $7F, $01, $81, $7F, $01, $82, $7F, $C3, $02],
  block_offsets = [$74, $7C, $78, $64, $78, $0C, $08, $6C, $08, $04, $10, $78]
}

dataStruct FrameSteamedCrabWeapon07: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$C3, $02, $C3, $02, $C3, $02, $C3, $02, $C3, $02, $C3, $02],
  block_offsets = [$70, $5C, $70, $78, $70, $14, $0C, $68, $0C, $08, $18, $78]
}

dataStruct FrameSteamedCrabWeapon08: WeaponSecondaryFrame, {
  header = $C6,
  tile_commands = [$C7, $02, $C3, $06, $C3, $02, $C7, $02],
  block_offsets = [$5C, $78, $68, $5C, $68, $14, $0C, $60, $0C, $10, $18, $78],
  rectangle = [$20, $CE]
}

dataStruct FrameSteamedCrabWeapon09: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$C3, $06, $C3, $06, $C3, $06],
  block_offsets = [$58, $78, $08, $5C, $08, $14],
  rectangle = [$E0, $CE]
}

dataStruct FrameFierceHeadWeapon12: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $04],
  block_offsets = [$80, $78],
  rectangle = [$20, $42]
}

dataStruct FrameFierceHeadWeapon13: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $06, $C1, $06, $C3, $04],
  block_offsets = [$00, $78, $90, $78],
  rectangle = [$40, $82]
}

dataStruct FrameFierceHeadWeapon14: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$C3, $04, $C1, $06, $C1, $06, $C3, $04],
  block_offsets = [$08, $7C, $10, $7C, $98, $7C],
  rectangle = [$28, $00, $C2]
}

dataStruct FrameFierceHeadWeapon15: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$18, $7C, $A0, $7C],
  rectangle = [$40, $00, $82]
}

dataStruct FrameFierceHeadWeapon16: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$81, $7F, $C1, $04, $81, $7F, $C1, $04],
  block_offsets = [$24, $7C, $AC, $7C],
  rectangle = [$58, $00, $42]
}

dataStruct FrameFierceHeadWeapon17: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $00],
  block_offsets = [$7C, $7C],
  rectangle = [$11, $24]
}

dataStruct FrameFierceHeadWeapon18: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $00, $81, $02, $C3, $00],
  block_offsets = [$7C, $04, $7C, $14],
  rectangle = [$15, $29]
}

dataStruct FrameFierceHeadWeapon19: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$C3, $00, $81, $00, $81, $02, $C3, $00],
  block_offsets = [$7E, $8A, $7E, $12, $7E, $1A],
  rectangle = [$04, $2C, $2C]
}

dataStruct FrameFierceHeadWeapon1A: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$C3, $00, $C3, $00],
  block_offsets = [$7E, $9A, $7E, $22],
  rectangle = [$04, $44, $28]
}

dataStruct FrameFierceHeadWeapon1B: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$01, $7F, $03, $7F, $01, $7F, $03, $7F],
  block_offsets = [$7E, $A2, $7E, $2A],
  rectangle = [$04, $54, $25]
}

dataStruct FrameFierceHeadWeapon1C: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $04, $C1, $06, $C1, $06],
  block_offsets = [$60, $78, $70, $78],
  rectangle = [$C0, $82]
}

dataStruct FrameFierceHeadWeapon1D: WeaponSecondaryFrame, {
  header = $D3,
  tile_commands = [$C3, $04, $C1, $06, $C1, $06, $C3, $04],
  block_offsets = [$60, $7C, $68, $7C, $F0, $7C],
  rectangle = [$D8, $00, $C2]
}

dataStruct FrameFierceHeadWeapon1E: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$C3, $04, $C3, $04],
  block_offsets = [$58, $7C, $E0, $7C],
  rectangle = [$C0, $00, $82]
}

dataStruct FrameFierceHeadWeapon1F: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$81, $7F, $C1, $04, $81, $7F, $C1, $04],
  block_offsets = [$4C, $7C, $D4, $7C],
  rectangle = [$A8, $00, $42]
}

dataStruct FrameCrawlerWeapon19: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $00],
  block_offsets = [$10, $78],
  rectangle = [$50, $22]
}

dataStruct FrameCrawlerWeapon1A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $04],
  block_offsets = [$0F, $78],
  rectangle = [$50, $42]
}

dataStruct FrameCrawlerWeapon1B: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C5, $10],
  block_offsets = [$03, $78, $13, $78],
  rectangle = [$50, $44]
}

dataStruct FrameCrawlerWeapon1C: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $24, $C1, $27, $26, $7F, $29, $7F, $C1, $2A, $C1, $2D, $2C, $7F, $2F, $7F],
  block_offsets = [$07, $75, $07, $05, $17, $75, $17, $05],
  rectangle = [$50, $44]
}

dataStruct FrameCrawlerWeapon1D: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $25, $C1, $28, $7F, $24, $7F, $27, $C1, $2B, $C1, $2E, $7F, $2A, $7F, $2D],
  block_offsets = [$06, $F5, $06, $85, $16, $F5, $16, $85],
  rectangle = [$50, $44]
}

dataStruct FrameCrawlerWeapon1E: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$C4, $16, $82, $7F, $C1, $1B, $81, $7F],
  block_offsets = [$0B, $78, $13, $08, $1B, $78]
}

dataStruct FrameCrawlerWeapon1F: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$C4, $1D, $82, $7F, $C1, $22, $81, $7F],
  block_offsets = [$0B, $78, $13, $08, $1B, $78]
}

dataStruct FrameCrawlerWeapon20: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $00],
  block_offsets = [$77, $14],
  rectangle = [$06, $22]
}

dataStruct FrameCrawlerWeapon21: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $04],
  block_offsets = [$76, $15],
  rectangle = [$07, $23]
}

dataStruct FrameCrawlerWeapon22: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C5, $10],
  block_offsets = [$6A, $16, $7A, $16],
  rectangle = [$07, $23]
}

dataStruct FrameCrawlerWeapon23: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $24, $C1, $27, $26, $7F, $29, $7F, $C1, $2A, $C1, $2D, $2C, $7F, $2F, $7F],
  block_offsets = [$68, $13, $68, $23, $78, $13, $78, $23],
  rectangle = [$F7, $55]
}

dataStruct FrameCrawlerWeapon24: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $25, $C1, $28, $7F, $24, $7F, $27, $C1, $2B, $C1, $2E, $7F, $2A, $7F, $2D],
  block_offsets = [$68, $93, $68, $A3, $78, $93, $78, $A3],
  rectangle = [$F7, $55]
}

dataStruct FrameCrawlerWeapon25: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $16, $81, $7F, $1A, $7F, $C1, $18, $C1, $1B],
  block_offsets = [$6A, $16, $72, $26, $7A, $16]
}

dataStruct FrameCrawlerWeapon26: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $1D, $81, $7F, $21, $7F, $C1, $1F, $C1, $22],
  block_offsets = [$6A, $16, $72, $26, $7A, $16]
}

dataStruct FrameCrawlerWeapon27: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$C3, $00],
  block_offsets = [$64, $78],
  rectangle = [$C0, $22]
}

dataStruct FrameCrawlerWeapon28: WeaponSecondaryFrame, {
  header = $41,
  tile_commands = [$C3, $04],
  block_offsets = [$64, $78],
  rectangle = [$C0, $32]
}

dataStruct FrameCrawlerWeapon29: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C5, $10],
  block_offsets = [$56, $78, $66, $78],
  rectangle = [$C0, $44]
}

dataStruct FrameCrawlerWeapon2A: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $24, $C1, $27, $26, $7F, $29, $7F, $C1, $2A, $C1, $2D, $2C, $7F, $2F, $7F],
  block_offsets = [$57, $74, $57, $04, $67, $74, $67, $04],
  rectangle = [$B0, $44]
}

dataStruct FrameCrawlerWeapon2B: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $25, $C1, $28, $7F, $24, $7F, $27, $C1, $2B, $C1, $2E, $7F, $2A, $7F, $2D],
  block_offsets = [$57, $F4, $57, $84, $67, $F4, $67, $84],
  rectangle = [$B0, $44]
}

dataStruct FrameCrawlerWeapon2C: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $16, $81, $7F, $1A, $7F, $C1, $18, $C1, $1B],
  block_offsets = [$56, $78, $5E, $08, $66, $78]
}

dataStruct FrameCrawlerWeapon2D: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $1D, $81, $7F, $21, $7F, $C1, $1F, $C1, $22],
  block_offsets = [$56, $78, $5E, $08, $66, $78]
}

dataStruct FrameWeepyEyeWeapon17: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $00, $82, $7F, $00, $81, $7F],
  block_offsets = [$01, $70, $01, $80],
  rectangle = [$10, $22]
}

dataStruct FrameWeepyEyeWeapon18: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $00, $7F, $01, $7F, $00, $7F, $01],
  block_offsets = [$01, $70, $01, $80],
  rectangle = [$30, $24]
}

dataStruct FrameWeepyEyeWeapon19: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$7F, $00, $7F, $01, $7F, $00, $7F, $C2, $01, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$01, $70, $01, $80, $11, $70, $11, $80],
  rectangle = [$50, $26]
}

dataStruct FrameWeepyEyeWeapon1A: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$7F, $C2, $01, $7F, $C2, $01, $C1, $02, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$09, $70, $09, $80, $19, $70, $19, $80],
  rectangle = [$70, $26]
}

dataStruct FrameWeepyEyeWeapon1B: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02, $C1, $02, $C1, $02, $C1, $02, $C1, $02],
  block_offsets = [$04, $78, $04, $80, $0C, $78, $0C, $80],
  rectangle = [$24, $00, $26]
}

dataStruct FrameWeepyEyeWeapon1C: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02, $C1, $02, $7F, $C2, $01, $7F, $01],
  block_offsets = [$08, $78, $08, $80, $10, $78, $10, $80],
  rectangle = [$2C, $00, $24]
}

dataStruct FrameWeepyEyeWeapon1D: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$C1, $02, $7F, $C2, $01, $7F, $01],
  block_offsets = [$10, $78, $10, $80],
  rectangle = [$2C, $00, $24]
}

dataStruct FrameWeepyEyeWeapon1E: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$82, $7F, $00, $82, $7F, $00],
  block_offsets = [$10, $78, $10, $80],
  rectangle = [$2C, $00, $22]
}

dataStruct FrameWeepyEyeWeapon29: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $04, $82, $7F, $04, $7F],
  block_offsets = [$70, $09, $80, $09],
  rectangle = [$03, $22]
}

dataStruct FrameWeepyEyeWeapon2A: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C1, $04, $81, $7F, $C1, $04],
  block_offsets = [$70, $09, $80, $09],
  rectangle = [$05, $42]
}

dataStruct FrameWeepyEyeWeapon2B: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$81, $7F, $C2, $04, $7F, $07, $82, $7F, $C2, $04, $7F, $07, $7F],
  block_offsets = [$70, $09, $70, $19, $80, $09, $80, $19],
  rectangle = [$07, $62]
}

dataStruct FrameWeepyEyeWeapon2C: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$82, $7F, $C1, $05, $C1, $06, $07, $82, $7F, $C1, $05, $C1, $06, $07],
  block_offsets = [$78, $04, $78, $0C, $80, $04, $80, $0C],
  rectangle = [$00, $24, $62]
}

dataStruct FrameWeepyEyeWeapon2D: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$7F, $06, $7F, $07, $06, $7F, $07, $05, $7F, $06, $7F, $07, $06, $7F, $07, $05],
  block_offsets = [$78, $08, $78, $10, $80, $08, $80, $10],
  rectangle = [$00, $2C, $42]
}

dataStruct FrameWeepyEyeWeapon2E: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$06, $7F, $07, $C1, $05, $7F, $07, $05],
  block_offsets = [$78, $10, $80, $10],
  rectangle = [$00, $2C, $42]
}

dataStruct FrameWeepyEyeWeapon2F: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$82, $7F, $04, $82, $7F, $04],
  block_offsets = [$78, $10, $80, $10],
  rectangle = [$00, $2C, $22]
}

dataStruct FrameWeepyEyeWeapon1F: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$82, $7F, $01, $82, $7F, $01],
  block_offsets = [$67, $70, $67, $80],
  rectangle = [$D0, $24]
}

dataStruct FrameWeepyEyeWeapon20: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $02, $7F, $C2, $01, $7F, $01],
  block_offsets = [$67, $70, $67, $80],
  rectangle = [$B0, $26]
}

dataStruct FrameWeepyEyeWeapon21: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02, $C1, $02, $7F, $C2, $01, $7F, $01],
  block_offsets = [$57, $70, $57, $80, $67, $70, $67, $80],
  rectangle = [$90, $26]
}

dataStruct FrameWeepyEyeWeapon22: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$81, $7F, $C1, $02, $81, $7F, $C1, $02, $C1, $02, $C1, $02, $C1, $02, $C1, $02],
  block_offsets = [$68, $78, $68, $80, $70, $78, $70, $80],
  rectangle = [$DC, $00, $26]
}

dataStruct FrameWeepyEyeWeapon23: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$7F, $C2, $01, $7F, $C2, $01, $C1, $02, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$68, $78, $68, $80, $70, $78, $70, $80],
  rectangle = [$D4, $00, $24]
}

dataStruct FrameWeepyEyeWeapon24: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$7F, $C2, $01, $7F, $C2, $01],
  block_offsets = [$68, $78, $68, $80],
  rectangle = [$D4, $00, $24]
}

dataStruct FrameWeepyEyeWeapon25: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$7F, $00, $82, $7F, $00, $81, $7F],
  block_offsets = [$68, $78, $68, $80],
  rectangle = [$D4, $00, $22]
}

dataStruct FrameKidGoblinWeapon00: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $26],
  block_offsets = [$01, $76]
}

dataStruct FrameKidGoblinWeapon01: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$79, $77]
}

dataStruct FrameKidGoblinWeapon02: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$81, $E9]
}

dataStruct FrameKidGoblinWeapon03: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$7F, $7C]
}

dataStruct FrameKidGoblinWeapon04: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$84, $72]
}

dataStruct FrameKidGoblinWeapon05: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$7B, $01]
}

dataStruct FrameKidGoblinWeapon06: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $16],
  block_offsets = [$7C, $FD]
}

dataStruct FrameKidGoblinWeapon07: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C3, $1E],
  block_offsets = [$7D, $F8]
}

dataStruct FrameKidGoblinWeapon08: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $22],
  block_offsets = [$79, $08]
}

dataStruct FrameWeaponStoredPose05: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $16],
  block_offsets = [$FF, $EA]
}

dataStruct FrameKidGoblinWeapon13: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$8C, $79]
}

dataStruct FrameKidGoblinWeapon14: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C3, $2A, $7F, $15, $14, $7F],
  block_offsets = [$66, $72, $67, $69],
  rectangle = [$CF, $33]
}

dataStruct FrameKidGoblinWeapon15: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $38, $7F, $39, $7F, $3A, $7F, $2E, $7F, $2F, $7F],
  block_offsets = [$69, $F0, $79, $F0, $05, $7D],
  rectangle = [$10, $92]
}

dataStruct FrameKidGoblinWeapon27: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$2E, $7F, $2F, $7F],
  block_offsets = [$05, $7D],
  rectangle = [$40, $42]
}

dataStruct FrameKidGoblinWeapon16: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C1, $00, $C3, $2A],
  block_offsets = [$61, $F7, $68, $F1],
  rectangle = [$CE, $24]
}

dataStruct FrameKidGoblinWeapon17: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $02, $7F, $03, $C3, $1A],
  block_offsets = [$7A, $08, $07, $08],
  rectangle = [$15, $62]
}

dataStruct FrameKidGoblinWeapon28: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $1A],
  block_offsets = [$07, $08],
  rectangle = [$34, $24]
}

dataStruct FrameKidGoblinWeapon18: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $38, $7F, $39, $7F, $3A, $7F, $2E, $7F, $2F, $7F],
  block_offsets = [$61, $F9, $71, $F9, $7B, $05],
  rectangle = [$12, $42]
}

dataStruct FrameKidGoblinWeapon19: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C1, $00, $C3, $16],
  block_offsets = [$61, $83, $68, $F9],
  rectangle = [$B2, $25]
}

dataStruct FrameKidGoblinWeapon29: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$C3, $16],
  block_offsets = [$68, $F9],
  rectangle = [$B1, $23]
}

dataStruct FrameKidGoblinWeapon1A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $2A],
  block_offsets = [$89, $72]
}

dataStruct FrameKidGoblinWeapon1D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1E],
  block_offsets = [$FE, $E6]
}

dataStruct FrameKidGoblinWeapon1E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $1A],
  block_offsets = [$07, $75]
}

dataStruct FrameDarkNinjaWeapon00: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$77, $F6]
}

dataStruct FrameDarkNinjaWeapon01: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$74, $7D]
}

dataStruct FrameDarkNinjaWeapon02: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$FD, $73]
}

dataStruct FrameDarkNinjaWeapon03: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$76, $7C]
}

dataStruct FrameDarkNinjaWeapon04: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$77, $F5]
}

dataStruct FrameDarkNinjaWeapon05: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$75, $FC]
}

dataStruct FrameDarkNinjaWeapon06: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$78, $78]
}

dataStruct FrameDarkNinjaWeapon07: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$81, $FA]
}

dataStruct FrameDarkNinjaWeapon08: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$72, $F2]
}

dataStruct FrameWeaponStoredPose06: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $03],
  block_offsets = [$75, $FC]
}

dataStruct FrameDarkNinjaWeapon0A: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$71, $F3]
}

dataStruct FrameDarkNinjaWeapon0B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$02, $7F, $05, $7F],
  block_offsets = [$6C, $7C]
}

dataStruct FrameDarkNinjaWeapon0E: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $27, $C1, $06, $7F, $09, $28, $7F, $29, $7F, $28, $7F, $29, $83, $7F, $27],
  block_offsets = [$58, $61, $67, $66, $68, $61, $F8, $61, $88, $61]
}

dataStruct FrameDarkNinjaWeapon0F: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $17, $7F, $C1, $15, $82, $7F, $00, $7F, $01],
  block_offsets = [$8E, $E2, $8E, $F2, $90, $77],
  rectangle = [$5F, $44]
}

dataStruct FrameDarkNinjaWeapon10: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$90, $77],
  rectangle = [$61, $42]
}

dataStruct FrameDarkNinjaWeapon11: WeaponSecondaryFrame, {
  header = $84,
  tile_commands = [$7F, $C2, $11, $20, $7F, $21, $7F, $C1, $30, $82, $7F, $2D, $81, $7F],
  block_offsets = [$66, $E9, $73, $DC, $02, $E5, $02, $F5]
}

dataStruct FrameDarkNinjaWeapon12: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$81, $7F, $C1, $0A, $7F, $2D, $81, $7F, $C1, $2E, $81, $7F],
  block_offsets = [$78, $94, $04, $03, $04, $13],
  rectangle = [$26, $36]
}

dataStruct FrameDarkNinjaWeapon13: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $C1, $0A],
  block_offsets = [$78, $94],
  rectangle = [$17, $24]
}

dataStruct FrameDarkNinjaWeapon14: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$82, $7F, $C1, $27, $7F, $29, $81, $7F, $C2, $11, $28, $7F, $29, $83, $7F, $27],
  block_offsets = [$60, $8C, $70, $8C, $FF, $0C, $80, $8C, $90, $8C]
}

dataStruct FrameDarkNinjaWeapon15: WeaponSecondaryFrame, {
  header = $C3,
  tile_commands = [$14, $7F, $08, $10, $C1, $15, $83, $7F, $17, $7F],
  block_offsets = [$5D, $77, $5E, $7A, $5E, $0A],
  rectangle = [$A0, $44]
}

dataStruct FrameDarkNinjaWeapon16: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$5D, $77],
  rectangle = [$9F, $42]
}

dataStruct FrameDarkNinjaWeapon1D: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $0C, $7F, $0D],
  block_offsets = [$09, $75],
  rectangle = [$40, $42]
}

dataStruct FrameDarkNinjaWeapon1E: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$81, $7F, $C1, $0A],
  block_offsets = [$72, $91],
  rectangle = [$07, $25]
}

dataStruct FrameDarkNinjaWeapon1F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$7F, $00, $7F, $01],
  block_offsets = [$60, $74],
  rectangle = [$A0, $42]
}

dataStruct FrameDarkNinjaWeapon26: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$14, $7F, $08, $10],
  block_offsets = [$F4, $F6]
}

dataStruct FrameDarkNinjaWeapon27: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $C2, $11],
  block_offsets = [$F9, $7A]
}

dataStruct FrameDarkNinjaWeapon28: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$7F, $02, $7F, $05],
  block_offsets = [$6E, $02]
}

dataStruct FrameDarkNinjaWeapon2A: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $0A],
  block_offsets = [$01, $84]
}

dataStruct FrameDarkNinjaWeapon2B: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $17, $7F, $C1, $15, $81, $7F, $C1, $06, $7F, $09],
  block_offsets = [$68, $DA, $68, $EA, $68, $75]
}

dataStruct FrameDarkNinjaWeapon2C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $06, $7F, $09],
  block_offsets = [$68, $75]
}

dataStruct FrameShellblastWeapon00: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $7F, $07],
  block_offsets = [$6B, $6A, $7B, $6A]
}

dataStruct FrameShellblastWeapon01: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6F, $76, $7F, $76]
}

dataStruct FrameShellblastWeapon02: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6D, $EA, $7D, $EA]
}

dataStruct FrameShellblastWeapon03: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6F, $7A, $7F, $7A]
}

dataStruct FrameShellblastWeapon04: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $04, $7F, $05, $7F, $06, $7F, $07],
  block_offsets = [$6C, $70, $7C, $70]
}

dataStruct FrameShellblastWeapon05: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$7A, $78, $7A, $08]
}

dataStruct FrameShellblastWeapon06: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$04, $7F, $05, $7F, $06, $7F, $07, $7F],
  block_offsets = [$6B, $05, $7B, $05]
}

dataStruct FrameShellblastWeapon07: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6F, $03, $7F, $03]
}

dataStruct FrameShellblastWeapon08: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$7F, $C3, $13, $7F, $17, $7F],
  block_offsets = [$6D, $FC, $7D, $FC]
}

dataStruct FrameShellblastWeapon1C: WeaponSecondaryFrame, {
  header = $C4,
  tile_commands = [$C1, $0C, $81, $7F, $C1, $30, $C1, $34, $C1, $32, $C1, $36, $C3, $08],
  block_offsets = [$F5, $6F, $84, $61, $84, $71, $85, $77],
  rectangle = [$41, $23]
}

dataStruct FrameShellblastWeapon1D: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$FE, $6F, $FE, $7F],
  rectangle = [$33, $33]
}

dataStruct FrameShellblastWeapon1E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $10, $C1, $0E, $12, $7F],
  block_offsets = [$79, $70, $79, $00]
}

dataStruct FrameShellblastWeapon1F: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$00, $1C, $81, $7F, $1D, $03, $81, $7F],
  block_offsets = [$7E, $7D, $7E, $0D],
  rectangle = [$15, $24]
}

dataStruct FrameShellblastWeapon24: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $00, $81, $7F, $C1, $02, $81, $7F],
  block_offsets = [$7E, $7D, $7E, $0D],
  rectangle = [$17, $23]
}

dataStruct FrameShellblastWeapon20: WeaponSecondaryFrame, {
  header = $44,
  tile_commands = [$C3, $08, $C1, $32, $C1, $36, $C1, $30, $C1, $34, $C1, $0C, $81, $7F],
  block_offsets = [$6E, $F7, $6E, $FE, $6E, $8E, $7E, $FF],
  rectangle = [$C0, $24]
}

dataStruct FrameShellblastWeapon21: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$C1, $0E, $12, $82, $7F, $C1, $10],
  block_offsets = [$75, $F2, $75, $82],
  rectangle = [$EE, $23]
}

dataStruct FrameArmoredManWeapon00: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $00, $0F, $C2, $2A],
  block_offsets = [$7C, $6A, $00, $6A]
}

dataStruct FrameArmoredManWeapon07: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C2, $08, $7F, $0F, $C2, $2A],
  block_offsets = [$F8, $6C, $7C, $65]
}

dataStruct FrameArmoredManWeapon08: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $00, $0F, $C2, $2A],
  block_offsets = [$7C, $FC, $7F, $79]
}

dataStruct FrameArmoredManWeapon02: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C2, $08, $7F, $0F, $C2, $2A],
  block_offsets = [$7D, $76, $7F, $79]
}

dataStruct FrameArmoredManWeapon0A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$0F, $C2, $2A, $C3, $04],
  block_offsets = [$7B, $6C, $7D, $70]
}

dataStruct FrameArmoredManWeapon0B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C3, $00, $0F, $C2, $2A],
  block_offsets = [$79, $88, $7B, $09]
}

dataStruct FrameArmoredManWeapon04: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $00, $0F, $C2, $2A],
  block_offsets = [$FC, $86, $7F, $0A]
}

dataStruct FrameArmoredManWeapon0D: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C2, $08, $7F, $0F, $C2, $2A],
  block_offsets = [$F9, $83, $7A, $0A]
}

dataStruct FrameArmoredManWeapon0E: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$C3, $00, $0F, $C2, $2A],
  block_offsets = [$F4, $7C, $79, $01]
}

dataStruct FrameArmoredManWeapon0F: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$0F, $C2, $2A, $81, $7F, $0E, $7F, $C3, $00],
  block_offsets = [$5E, $61, $60, $E2, $68, $69]
}

dataStruct FrameArmoredManWeapon10: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$0F, $C2, $2A, $C2, $08, $7F],
  block_offsets = [$7F, $60, $00, $67]
}

dataStruct FrameArmoredManWeapon14: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$0F, $C4, $2A, $81, $7F, $C1, $2F, $81, $7F, $C1, $23, $81, $7F, $C2, $08, $7F],
  block_offsets = [$58, $08, $D9, $77, $D9, $07, $DB, $04, $DE, $7B]
}

dataStruct FrameArmoredManWeapon15: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$0F, $C4, $2A, $81, $7F, $C3, $04],
  block_offsets = [$56, $74, $58, $FF, $5C, $74]
}

dataStruct FrameArmoredManWeapon16: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $C1, $2E, $82, $7F, $2D, $0F, $C2, $2A, $82, $7F, $23, $C3, $00],
  block_offsets = [$50, $E0, $50, $F0, $58, $59, $DE, $E7, $5F, $69]
}

dataStruct FrameArmoredManWeapon17: WeaponSecondaryFrame, {
  header = $D5,
  tile_commands = [$1D, $7F, $1E, $81, $7F, $3A, $7F, $39, $1F, $7F, $20, $81, $7F, $38, $C1, $36, $0F, $C2, $2A],
  block_offsets = [$05, $F8, $06, $F4, $0D, $F8, $0E, $F4, $10, $79],
  rectangle = [$28, $00, $56]
}

dataStruct FrameArmoredManWeapon18: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$C1, $23, $7F, $25, $0F, $C2, $2A],
  block_offsets = [$00, $06, $09, $08]
}

dataStruct FrameArmoredManWeapon19: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$7F, $12, $C1, $14, $13, $7F, $16, $7F, $0F, $C2, $2A],
  block_offsets = [$79, $01, $79, $11, $7F, $07]
}

dataStruct FrameArmoredManWeapon11: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$0F, $C2, $2A, $C3, $00],
  block_offsets = [$76, $07, $7C, $84]
}

dataStruct FrameArmoredManWeapon1A: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$C1, $2E, $82, $7F, $2D, $81, $7F, $0F, $C2, $2A, $82, $7F, $23, $C2, $08, $7F],
  block_offsets = [$5D, $ED, $5D, $FD, $5E, $64, $E6, $F1, $66, $78]
}

dataStruct FrameArmoredManWeapon1B: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$0F, $C4, $2A, $81, $7F, $C1, $2F, $81, $7F, $C3, $04, $7F, $26, $81, $7F, $C1, $27, $81, $7F],
  block_offsets = [$5E, $12, $E0, $01, $E0, $11, $63, $FC, $64, $76, $64, $06]
}

dataStruct FrameArmoredManWeapon1C: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $2D, $0F, $C2, $2A, $C2, $08, $7F],
  block_offsets = [$55, $82, $5B, $7A, $65, $82]
}

dataStruct FrameArmoredManWeapon1D: WeaponSecondaryFrame, {
  header = $D5,
  tile_commands = [$0F, $C2, $2A, $7F, $38, $C1, $36, $1F, $7F, $20, $81, $7F, $3A, $7F, $39, $1D, $7F, $1E, $7F],
  block_offsets = [$66, $7E, $E7, $02, $E9, $7E, $EF, $02, $F1, $7E],
  rectangle = [$D8, $00, $46]
}

dataStruct FrameArmoredManWeapon1E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$0F, $C2, $2A, $82, $7F, $0E],
  block_offsets = [$69, $75, $6D, $6C]
}

dataStruct FrameArmoredManWeapon1F: WeaponSecondaryFrame, {
  header = $03,
  tile_commands = [$13, $7F, $16, $81, $7F, $12, $C1, $14, $0F, $C2, $2A],
  block_offsets = [$75, $DE, $75, $EE, $79, $6C]
}

dataStruct FrameArmoredManWeapon12: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$0F, $C2, $2A, $C3, $00],
  block_offsets = [$78, $70, $7A, $6C]
}

dataStruct FrameArmoredManWeapon20: WeaponSecondaryFrame, {
  header = $86,
  tile_commands = [$81, $7F, $C1, $26, $81, $7F, $28, $7F, $C1, $2D, $81, $7F, $C1, $2F, $81, $7F, $0F, $C2, $2A, $C2, $08, $7F],
  block_offsets = [$5F, $72, $5F, $02, $E2, $75, $E2, $05, $62, $06, $6B, $EF]
}

dataStruct FrameArmoredManWeapon21: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$81, $7F, $C1, $2D, $0F, $C2, $2A, $C2, $08, $7F],
  block_offsets = [$5B, $F4, $5F, $6C, $69, $EA]
}

dataStruct FrameArmoredManWeapon22: WeaponSecondaryFrame, {
  header = $85,
  tile_commands = [$81, $7F, $C1, $2E, $82, $7F, $2D, $0F, $C2, $2A, $82, $7F, $23, $C3, $04],
  block_offsets = [$5B, $DF, $5B, $EF, $60, $57, $E9, $E3, $6A, $E9]
}

dataStruct FrameArmoredManWeapon23: WeaponSecondaryFrame, {
  header = $D5,
  tile_commands = [$81, $7F, $C1, $1A, $81, $7F, $1C, $7F, $0F, $C4, $2A, $81, $7F, $C1, $2F, $7F, $31],
  block_offsets = [$78, $08, $78, $10, $78, $10, $FC, $06, $FC, $0E],
  rectangle = [$FC, $28, $74]
}

dataStruct FrameArmoredManWeapon24: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$0F, $C2, $2A],
  block_offsets = [$79, $77]
}

dataStruct FrameArmoredManWeapon25: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$81, $7F, $C1, $21, $0F, $C2, $2A],
  block_offsets = [$73, $0C, $79, $05]
}

dataStruct FrameArmoredManWeapon13: WeaponSecondaryFrame, {
  header = $02,
  tile_commands = [$0F, $C2, $2A, $C3, $00],
  block_offsets = [$76, $7F, $79, $83]
}

dataStruct FrameWerewolfWeapon18: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$7F, $23, $81, $7F, $24, $81, $7F, $25],
  block_offsets = [$86, $73, $86, $03],
  rectangle = [$30, $66]
}

dataStruct FrameWerewolfWeapon19: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $05, $81, $7F, $07, $82, $7F],
  block_offsets = [$79, $71, $79, $01],
  rectangle = [$03, $66]
}

dataStruct FrameWerewolfWeapon1A: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $23, $81, $7F, $24, $81, $7F, $25],
  block_offsets = [$6A, $78, $6A, $08],
  rectangle = [$D0, $66]
}

dataStruct FrameWerewolfWeapon1F: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $23, $83, $7F, $25, $7F],
  block_offsets = [$85, $01, $85, $11],
  rectangle = [$33, $66]
}

dataStruct FrameWerewolfWeapon20: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$7F, $26, $C1, $28, $27, $82, $7F],
  block_offsets = [$EF, $02, $EF, $12],
  rectangle = [$D3, $66]
}

dataStruct FrameWerewolfWeapon2E: WeaponSecondaryFrame, {
  header = $42,
  tile_commands = [$81, $7F, $25, $7F, $C1, $23, $81, $7F],
  block_offsets = [$6B, $DF, $6B, $EF],
  rectangle = [$DD, $66]
}

dataStruct FrameWerewolfWeapon21: WeaponSecondaryFrame, {
  header = $C2,
  tile_commands = [$C1, $26, $29, $83, $7F, $28],
  block_offsets = [$01, $E6, $01, $F6],
  rectangle = [$3D, $66]
}

dataStruct FrameMadMallardWeapon1C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$EC, $70, $EC, $80]
}

dataStruct FrameMadMallardWeapon29: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$58, $80, $E8, $80]
}

dataStruct FrameMadMallardWeapon2A: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$5C, $04, $5C, $94]
}

dataStruct FrameMadMallardWeapon2B: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$54, $18, $E4, $18]
}

dataStruct FrameMadMallardWeapon2C: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$E4, $20, $E4, $B0]
}

dataStruct FrameMadMallardWeapon2D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$6C, $B4, $FC, $B4]
}

dataStruct FrameMadMallardWeapon2E: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $15, $7F, $15, $7F, $17, $81, $7F, $C1, $15, $82, $7F, $15],
  block_offsets = [$00, $1A, $00, $A2, $88, $1A, $88, $A2],
  rectangle = [$0C, $40, $44]
}

dataStruct FrameMadMallardWeapon37: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $19, $C3, $19, $C3, $19, $C3, $19],
  block_offsets = [$7E, $18, $7E, $A0, $86, $18, $86, $A0],
  rectangle = [$0C, $40, $66]
}

dataStruct FrameMadMallardWeapon38: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $1D, $C3, $1D, $C3, $1D, $C3, $1D],
  block_offsets = [$7E, $18, $7E, $A0, $86, $18, $86, $A0],
  rectangle = [$0C, $40, $66]
}

dataStruct FrameMadMallardWeapon39: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $21, $C3, $21, $C3, $21, $C3, $21],
  block_offsets = [$7E, $18, $7E, $A0, $86, $18, $86, $A0],
  rectangle = [$0C, $40, $66]
}

dataStruct FrameMadMallardWeapon3A: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F],
  block_offsets = [$7E, $18, $7E, $A0, $86, $18, $86, $A0],
  rectangle = [$0C, $40, $66]
}

dataStruct FrameMadMallardWeapon1D: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$56, $F8, $E6, $F8]
}

dataStruct FrameMadMallardWeapon1E: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$50, $70, $50, $80]
}

dataStruct FrameMadMallardWeapon1F: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$7C, $78, $CC, $78]
}

dataStruct FrameMadMallardWeapon20: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$F8, $70, $F8, $80]
}

dataStruct FrameMadMallardWeapon21: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$6C, $F8, $FC, $F8]
}

dataStruct FrameMadMallardWeapon22: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $15, $7F, $15, $7F, $17, $81, $7F, $C1, $15, $82, $7F, $15],
  block_offsets = [$5A, $7A, $5A, $82, $E2, $7A, $E2, $82],
  rectangle = [$C0, $00, $44]
}

dataStruct FrameMadMallardWeapon2F: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $19, $C3, $19, $C3, $19, $C3, $19],
  block_offsets = [$58, $78, $58, $80, $E0, $78, $E0, $80],
  rectangle = [$C0, $00, $66]
}

dataStruct FrameMadMallardWeapon30: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $1D, $C3, $1D, $C3, $1D, $C3, $1D],
  block_offsets = [$58, $78, $58, $80, $E0, $78, $E0, $80],
  rectangle = [$C0, $00, $66]
}

dataStruct FrameMadMallardWeapon31: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $21, $C3, $21, $C3, $21, $C3, $21],
  block_offsets = [$58, $78, $58, $80, $E0, $78, $E0, $80],
  rectangle = [$C0, $00, $66]
}

dataStruct FrameMadMallardWeapon32: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F],
  block_offsets = [$58, $78, $58, $80, $E0, $78, $E0, $80],
  rectangle = [$C0, $00, $66]
}

dataStruct FrameMadMallardWeapon23: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$62, $F8, $F2, $F8]
}

dataStruct FrameMadMallardWeapon24: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$74, $70, $74, $80]
}

dataStruct FrameMadMallardWeapon25: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$78, $78, $88, $78]
}

dataStruct FrameMadMallardWeapon26: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$7F, $03, $7F, $04, $7F, $03, $7F, $04],
  block_offsets = [$98, $70, $98, $80]
}

dataStruct FrameMadMallardWeapon27: WeaponSecondaryFrame, {
  header = $82,
  tile_commands = [$81, $7F, $C1, $05, $81, $7F, $C1, $05],
  block_offsets = [$24, $F8, $B4, $F8]
}

dataStruct FrameMadMallardWeapon28: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $15, $7F, $15, $7F, $17, $81, $7F, $C1, $15, $82, $7F, $15],
  block_offsets = [$1A, $7A, $1A, $82, $A2, $7A, $A2, $82],
  rectangle = [$40, $00, $44]
}

dataStruct FrameMadMallardWeapon33: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $19, $C3, $19, $C3, $19, $C3, $19],
  block_offsets = [$18, $78, $18, $80, $A0, $78, $A0, $80],
  rectangle = [$40, $00, $66]
}

dataStruct FrameMadMallardWeapon34: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $1D, $C3, $1D, $C3, $1D, $C3, $1D],
  block_offsets = [$18, $78, $18, $80, $A0, $78, $A0, $80],
  rectangle = [$40, $00, $66]
}

dataStruct FrameMadMallardWeapon35: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $21, $C3, $21, $C3, $21, $C3, $21],
  block_offsets = [$18, $78, $18, $80, $A0, $78, $A0, $80],
  rectangle = [$40, $00, $66]
}

dataStruct FrameMadMallardWeapon36: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F],
  block_offsets = [$18, $78, $18, $80, $A0, $78, $A0, $80],
  rectangle = [$40, $00, $66]
}

dataStruct FrameBuzzBeeWeapon0A: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$07, $08],
  rectangle = [$54, $33]
}

dataStruct FrameBuzzBeeWeapon0B: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$10, $10],
  rectangle = [$76, $33]
}

dataStruct FrameBuzzBeeWeapon0C: WeaponSecondaryFrame, {
  header = $D1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$0D, $0D],
  rectangle = [$28, $24, $33]
}

dataStruct FrameBuzzBeeWeapon0D: WeaponSecondaryFrame, {
  header = $D1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$14, $14],
  rectangle = [$34, $30, $33]
}

dataStruct FrameBuzzBeeWeapon0F: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$07, $08],
  rectangle = [$54, $33]
}

dataStruct FrameBuzzBeeWeapon10: WeaponSecondaryFrame, {
  header = $C1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$10, $10],
  rectangle = [$76, $33]
}

dataStruct FrameBuzzBeeWeapon11: WeaponSecondaryFrame, {
  header = $D1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$0D, $0D],
  rectangle = [$28, $24, $33]
}

dataStruct FrameBuzzBeeWeapon12: WeaponSecondaryFrame, {
  header = $D1,
  tile_commands = [$00, $7F, $C1, $01],
  block_offsets = [$14, $14],
  rectangle = [$34, $30, $33]
}

dataStruct FrameBuzzBeeWeapon13: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$81, $7F, $C1, $0B, $81, $7F, $C1, $0B],
  block_offsets = [$14, $16, $9C, $16],
  rectangle = [$38, $34, $23]
}

dataStruct FrameBuzzBeeWeapon14: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$7F, $0D, $7F, $0E, $7F, $0D, $7F, $0E],
  block_offsets = [$18, $12, $18, $9A],
  rectangle = [$38, $34, $44]
}

dataStruct FrameBuzzBeeWeapon15: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$7F, $0F, $7F, $10, $7F, $0F, $7F, $10],
  block_offsets = [$18, $12, $18, $9A],
  rectangle = [$38, $34, $44]
}

dataStruct FrameBuzzBeeWeapon16: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$7F, $11, $7F, $12, $7F, $11, $7F, $12],
  block_offsets = [$18, $12, $18, $9A],
  rectangle = [$38, $34, $44]
}

dataStruct FrameBuzzBeeWeapon17: WeaponSecondaryFrame, {
  header = $D2,
  tile_commands = [$7F, $13, $7F, $14, $7F, $13, $7F, $14],
  block_offsets = [$18, $12, $18, $9A],
  rectangle = [$38, $34, $44]
}

dataStruct FrameIffishWeapon35: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$81, $7F, $C1, $09],
  block_offsets = [$63, $00]
}

dataStruct FrameIffishWeapon2C: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $09],
  block_offsets = [$63, $08]
}

dataStruct FrameIffishWeapon2D: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $09],
  block_offsets = [$68, $14]
}

dataStruct FrameIffishWeapon2E: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $09],
  block_offsets = [$70, $24]
}

dataStruct FrameIffishWeapon3B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$81, $7F, $C1, $09],
  block_offsets = [$00, $30]
}

dataStruct FrameIffishWeapon3C: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $15, $7F, $15, $7F, $17, $81, $7F, $C1, $15, $82, $7F, $15],
  block_offsets = [$00, $16, $00, $9E, $88, $16, $88, $9E],
  rectangle = [$0C, $38, $44]
}

dataStruct FrameIffishWeapon3D: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $19, $C3, $19, $C3, $19, $C3, $19],
  block_offsets = [$7E, $14, $7E, $9C, $86, $14, $86, $9C],
  rectangle = [$0C, $38, $66]
}

dataStruct FrameIffishWeapon3E: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $1D, $C3, $1D, $C3, $1D, $C3, $1D],
  block_offsets = [$7E, $14, $7E, $9C, $86, $14, $86, $9C],
  rectangle = [$0C, $38, $66]
}

dataStruct FrameIffishWeapon3F: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $21, $C3, $21, $C3, $21, $C3, $21],
  block_offsets = [$7E, $14, $7E, $9C, $86, $14, $86, $9C],
  rectangle = [$0C, $38, $66]
}

dataStruct FrameIffishWeapon40: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F],
  block_offsets = [$7E, $14, $7E, $9C, $86, $14, $86, $9C],
  rectangle = [$0C, $38, $66]
}

dataStruct FrameIffishWeapon37: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$5C, $7C]
}

dataStruct FrameIffishWeapon32: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$56, $7C]
}

dataStruct FrameIffishWeapon33: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$4D, $7C]
}

dataStruct FrameIffishWeapon34: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$42, $7C]
}

dataStruct FrameIffishWeapon47: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$40, $7C]
}

dataStruct FrameIffishWeapon48: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $15, $7F, $15, $7F, $17, $81, $7F, $C1, $15, $82, $7F, $15],
  block_offsets = [$5E, $7A, $5E, $82, $E6, $7A, $E6, $82],
  rectangle = [$C8, $00, $44]
}

dataStruct FrameIffishWeapon49: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $19, $C3, $19, $C3, $19, $C3, $19],
  block_offsets = [$5C, $78, $5C, $80, $E4, $78, $E4, $80],
  rectangle = [$C8, $00, $66]
}

dataStruct FrameIffishWeapon4A: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $1D, $C3, $1D, $C3, $1D, $C3, $1D],
  block_offsets = [$5C, $78, $5C, $80, $E4, $78, $E4, $80],
  rectangle = [$C8, $00, $66]
}

dataStruct FrameIffishWeapon4B: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $21, $C3, $21, $C3, $21, $C3, $21],
  block_offsets = [$5C, $78, $5C, $80, $E4, $78, $E4, $80],
  rectangle = [$C8, $00, $66]
}

dataStruct FrameIffishWeapon4C: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F],
  block_offsets = [$5C, $78, $5C, $80, $E4, $78, $E4, $80],
  rectangle = [$C8, $00, $66]
}

dataStruct FrameIffishWeapon36: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$F0, $7C]
}

dataStruct FrameIffishWeapon2F: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$F8, $7C]
}

dataStruct FrameIffishWeapon30: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$86, $7C]
}

dataStruct FrameIffishWeapon31: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$9A, $7C]
}

dataStruct FrameIffishWeapon41: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$07, $7F, $08, $7F],
  block_offsets = [$AC, $7D]
}

dataStruct FrameIffishWeapon42: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $15, $7F, $15, $7F, $17, $81, $7F, $C1, $15, $82, $7F, $15],
  block_offsets = [$14, $7A, $14, $82, $9C, $7A, $9C, $82],
  rectangle = [$34, $00, $44]
}

dataStruct FrameIffishWeapon43: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $19, $C3, $19, $C3, $19, $C3, $19],
  block_offsets = [$12, $78, $12, $80, $9A, $78, $9A, $80],
  rectangle = [$34, $00, $66]
}

dataStruct FrameIffishWeapon44: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $1D, $C3, $1D, $C3, $1D, $C3, $1D],
  block_offsets = [$12, $78, $12, $80, $9A, $78, $9A, $80],
  rectangle = [$34, $00, $66]
}

dataStruct FrameIffishWeapon45: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C3, $21, $C3, $21, $C3, $21, $C3, $21],
  block_offsets = [$12, $78, $12, $80, $9A, $78, $9A, $80],
  rectangle = [$34, $00, $66]
}

dataStruct FrameIffishWeapon46: WeaponSecondaryFrame, {
  header = $D4,
  tile_commands = [$C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F, $C2, $25, $7F],
  block_offsets = [$12, $78, $12, $80, $9A, $78, $9A, $80],
  rectangle = [$34, $00, $66]
}

dataStruct FrameKidGoblinWeapon21: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $16, $C1, $14],
  block_offsets = [$67, $7E]
}

dataStruct FrameKidGoblinWeapon23: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$F3, $F1]
}

dataStruct FrameKidGoblinWeapon25: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C3, $08],
  block_offsets = [$FA, $74]
}

dataStruct FrameArmoredManWeapon28: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$C1, $27, $81, $7F, $0F, $C2, $2A, $C3, $00],
  block_offsets = [$D9, $E2, $5E, $56, $5F, $67]
}

dataStruct FrameArmoredManWeapon29: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$7F, $23, $81, $7F, $0F, $C2, $2A, $C2, $08, $7F],
  block_offsets = [$DF, $EF, $62, $61, $66, $77]
}

dataStruct FrameArmoredManWeapon2A: WeaponSecondaryFrame, {
  header = $83,
  tile_commands = [$7F, $23, $81, $7F, $0F, $C2, $2A, $C3, $04],
  block_offsets = [$E3, $E2, $64, $54, $6A, $E8]
}

dataStruct FrameDarkNinjaWeapon17: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$E5, $FF]
}

dataStruct FrameDarkNinjaWeapon19: WeaponSecondaryFrame, {
  header = $01,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$E4, $EE]
}

dataStruct FrameDarkNinjaWeapon1B: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$C1, $02, $C1, $00],
  block_offsets = [$73, $6E]
}

dataStruct FrameWeaponSharedEmpty: WeaponSecondaryFrame, {
  header = $80,
  tile_commands = [],
  block_offsets = []
}

dataStruct FrameWeaponSharedBlankTiles: WeaponSecondaryFrame, {
  header = $81,
  tile_commands = [$83, $7F],
  block_offsets = [$BF, $BF]
}

; The final three bytes repeat the last run's blank tile and its Y,X coordinate pair.
struct StoredWeaponFrameSuffix $0
  .run_tile: db
  .block_y: db
  .block_x: db
endstruct

dataStruct StoredFinalWeaponTileAndCoordinateTailCopy: StoredWeaponFrameSuffix, {
  run_tile = $7F, block_y = $BF, block_x = $BF
}
EffectTileAllocationTrailingFF:
  fillWith($FF, $0212)

dataStructs ProjectileTileSelectorRuns
  ; Projectile single shot, direction byte at least 2. Eight tile selectors, 3 blank-source entries.
  [0] = { tile_indices = [$FF, $FF, $2C, $2D, $29, $FF, $2E, $2F] }
  ; Projectile single shot, direction byte below 2. Eight tile selectors, 4 blank-source entries.
  [1] = { tile_indices = [$2A, $FF, $2B, $FF, $30, $FF, $2B, $FF] }
  ; Projectile paired shot, direction byte at least 2. Eight tile selectors, 4 blank-source entries.
  [2] = { tile_indices = [$FF, $FF, $00, $01, $FF, $FF, $00, $01] }
  ; Projectile paired shot, direction byte below 2. Eight tile selectors, 4 blank-source entries.
  [3] = { tile_indices = [$02, $FF, $03, $FF, $02, $FF, $03, $FF] }
  ; Projectile type 3. Eight tile selectors, 0 blank-source entries.
  [4] = { tile_indices = [$20, $21, $22, $23, $24, $25, $26, $27] }
  ; Projectile type 4. Eight tile selectors, 0 blank-source entries.
  [5] = { tile_indices = [$02, $03, $00, $01, $04, $05, $06, $07] }
  ; Projectile all other projectile types. Eight tile selectors, 0 blank-source entries.
  [6] = { tile_indices = [$20, $21, $22, $23, $24, $25, $26, $27] }
endDataStructs
