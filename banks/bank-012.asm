; Generated bank 012.

org $D20000

; Actors select a directory base and index its 16-bit frame offsets within bank $D2.
dataStructs ActorBodyFrameDirectoryD2: BankPointer count 1341 firstindex 0
  ; Numbered frames use the hexadecimal selector relative to the actor's directory base.
  ; Actor types $80, $8A, $8D, $E4 share this directory base.
  [0] = { offset = (FrameRandi00 & $FFFF) }
  [1] = { offset = (FrameRandi01 & $FFFF) }
  [2] = { offset = (FrameRandi02 & $FFFF) }
  [3] = { offset = (FrameRandi03 & $FFFF) }
  [4] = { offset = (FrameRandi04 & $FFFF) }
  [5] = { offset = (FrameRandi05 & $FFFF) }
  [6] = { offset = (FrameRandi06 & $FFFF) }
  [7] = { offset = (FrameRandi07 & $FFFF) }
  [8] = { offset = (FrameRandi08 & $FFFF) }
  [9] = { offset = (FrameRandi09 & $FFFF) }
  [10] = { offset = (FrameRandi0A & $FFFF) }
  [11] = { offset = (FrameRandi0B & $FFFF) }
  [12] = { offset = (FrameRandi0C & $FFFF) }
  [13] = { offset = (FrameRandi0D & $FFFF) }
  [14] = { offset = (FrameRandi0E & $FFFF) }
  [15] = { offset = (FrameRandi0F & $FFFF) }
  [16] = { offset = (FrameRandi10 & $FFFF) }
  [17] = { offset = (FrameRandi11 & $FFFF) }
  [18] = { offset = (FrameRandi12 & $FFFF) }
  [19] = { offset = (FrameRandi13 & $FFFF) }
  [20] = { offset = (FrameRandi14 & $FFFF) }
  [21] = { offset = (FrameRandi15 & $FFFF) }
  [22] = { offset = (FrameRandi16 & $FFFF) }
  [23] = { offset = (FrameRandi17 & $FFFF) }
  [24] = { offset = (FrameRandi18 & $FFFF) }
  [25] = { offset = (FrameRandi19 & $FFFF) }
  [26] = { offset = (FrameRandi1A & $FFFF) }
  [27] = { offset = (FrameRandi1B & $FFFF) }
  [28] = { offset = (FrameRandi1C & $FFFF) }
  [29] = { offset = (FrameRandi1D & $FFFF) }
  [30] = { offset = (FrameRandi1E & $FFFF) }
  [31] = { offset = (FrameRandi1F & $FFFF) }
  [32] = { offset = (FrameRandi20 & $FFFF) }
  [33] = { offset = (FrameRandi21 & $FFFF) }
  [34] = { offset = (FrameRandi22 & $FFFF) }
  [35] = { offset = (FrameRandi23 & $FFFF) }
  [36] = { offset = (FrameRandi24 & $FFFF) }
  [37] = { offset = (FrameRandi25 & $FFFF) }
  [38] = { offset = (FrameRandi26 & $FFFF) }
  [39] = { offset = (FrameRandi27 & $FFFF) }
  [40] = { offset = (FrameRandi28 & $FFFF) }
  [41] = { offset = (FrameRandi29 & $FFFF) }
  [42] = { offset = (FrameRandi2A & $FFFF) }
  [43] = { offset = (FrameRandi2B & $FFFF) }
  [44] = { offset = (FrameRandi2C & $FFFF) }
  [45] = { offset = (FrameRandi2D & $FFFF) }
  [46] = { offset = (FrameRandi2E & $FFFF) }
  [47] = { offset = (FrameRandi2F & $FFFF) }
  [48] = { offset = (FrameRandi30 & $FFFF) }
  [49] = { offset = (FrameRandi31 & $FFFF) }
  [50] = { offset = (FrameRandi32 & $FFFF) }
  [51] = { offset = (FrameRandi33 & $FFFF) }
  [52] = { offset = (FrameRandi34 & $FFFF) }
  [53] = { offset = (FrameRandi35 & $FFFF) }
  [54] = { offset = (FrameRandi36 & $FFFF) }
  [55] = { offset = (FrameRandi37 & $FFFF) }
  [56] = { offset = (FrameSharedParty & $FFFF) }
  [57] = { offset = (FrameSharedParty & $FFFF) }
  [58] = { offset = (FrameRandi3A & $FFFF) }
  [59] = { offset = (FrameRandi3B & $FFFF) }
  [60] = { offset = (FrameRandi3C & $FFFF) }
  [61] = { offset = (FrameRandi3D & $FFFF) }
  [62] = { offset = (FrameRandi3E & $FFFF) }
  [63] = { offset = (FrameRandi3F & $FFFF) }
  [64] = { offset = (FrameRandi40 & $FFFF) }
  [65] = { offset = (FrameRandi41 & $FFFF) }
  [66] = { offset = (FrameRandi42 & $FFFF) }
  [67] = { offset = (FrameRandi43 & $FFFF) }
  [68] = { offset = (FrameRandi44 & $FFFF) }
  [69] = { offset = (FrameRandi45 & $FFFF) }
  [70] = { offset = (FrameRandi46 & $FFFF) }
  [71] = { offset = (FrameRandi47 & $FFFF) }
  [72] = { offset = (FrameRandi48 & $FFFF) }
  [73] = { offset = (FrameRandi49 & $FFFF) }
  [74] = { offset = (FrameRandi4A & $FFFF) }
  [75] = { offset = (FrameRandi4B & $FFFF) }
  [76] = { offset = (FrameRandi4C & $FFFF) }
  [77] = { offset = (FrameRandi4D & $FFFF) }
  [78] = { offset = (FrameRandi4E & $FFFF) }
  [79] = { offset = (FrameRandi4F & $FFFF) }
  [80] = { offset = (FrameRandi50 & $FFFF) }
  [81] = { offset = (FrameRandi51 & $FFFF) }
  [82] = { offset = (FrameRandi52 & $FFFF) }
  [83] = { offset = (FrameRandi53 & $FFFF) }
  [84] = { offset = (FrameRandi54 & $FFFF) }
  [85] = { offset = (FrameRandi55 & $FFFF) }
  [86] = { offset = (FrameRandi56 & $FFFF) }
  [87] = { offset = (FrameRandi57 & $FFFF) }
  [88] = { offset = (FrameRandi58 & $FFFF) }
  [89] = { offset = (FrameRandi59 & $FFFF) }
  [90] = { offset = (FrameRandi5A & $FFFF) }
  [91] = { offset = (FrameRandi5B & $FFFF) }
  [92] = { offset = (FrameRandi5C & $FFFF) }
  [93] = { offset = (FrameRandi5D & $FFFF) }
  [94] = { offset = (FrameRandi5E & $FFFF) }
  [95] = { offset = (FrameRandi5F & $FFFF) }
  [96] = { offset = (FrameRandi60 & $FFFF) }
  [97] = { offset = (FrameRandi61 & $FFFF) }
  [98] = { offset = (FrameRandi62 & $FFFF) }
  [99] = { offset = (FrameRandi63 & $FFFF) }
  [100] = { offset = (FrameRandi64 & $FFFF) }
  [101] = { offset = (FrameRandi65 & $FFFF) }
  [102] = { offset = (FrameRandi66 & $FFFF) }
  [103] = { offset = (FrameRandi67 & $FFFF) }
  [104] = { offset = (FrameRandi68 & $FFFF) }
  [105] = { offset = (FrameRandi69 & $FFFF) }
  [106] = { offset = (FrameRandi6A & $FFFF) }
  [107] = { offset = (FrameRandi6A & $FFFF) }
  [108] = { offset = (FrameRandi6A & $FFFF) }
  [109] = { offset = (FrameRandi6A & $FFFF) }
  [110] = { offset = (FrameRandi6A & $FFFF) }
  [111] = { offset = (FrameRandi6A & $FFFF) }
  [112] = { offset = (FrameRandi6A & $FFFF) }
  [113] = { offset = (FrameRandi6A & $FFFF) }
  [114] = { offset = (FrameRandi6A & $FFFF) }
  [115] = { offset = (FrameRandi6A & $FFFF) }
  [116] = { offset = (FrameRandi6A & $FFFF) }
  [117] = { offset = (FrameRandi6A & $FFFF) }
  [118] = { offset = (FrameRandi6A & $FFFF) }
  [119] = { offset = (FrameRandi77 & $FFFF) }
  [120] = { offset = (FrameRandi78 & $FFFF) }
  [121] = { offset = (FrameRandi79 & $FFFF) }
  [122] = { offset = (FrameRandi7A & $FFFF) }
  [123] = { offset = (FrameRandi7B & $FFFF) }
  [124] = { offset = (FrameRandi7C & $FFFF) }
  [125] = { offset = (FrameRandi7D & $FFFF) }
  [126] = { offset = (FrameRandi7E & $FFFF) }
  [127] = { offset = (FrameRandi7F & $FFFF) }
  [128] = { offset = (FrameRandi80 & $FFFF) }
  [129] = { offset = (FrameRandi81 & $FFFF) }
  [130] = { offset = (FrameRandi82 & $FFFF) }
  [131] = { offset = (FrameRandi83 & $FFFF) }
  [132] = { offset = (FrameRandi84 & $FFFF) }
  [133] = { offset = (FrameRandi85 & $FFFF) }
  [134] = { offset = (FrameRandi86 & $FFFF) }
  [135] = { offset = (FrameRandi87 & $FFFF) }
  [136] = { offset = (FrameRandi88 & $FFFF) }
  [137] = { offset = (FrameRandi89 & $FFFF) }
  [138] = { offset = (FrameRandi8A & $FFFF) }
  [139] = { offset = (FrameRandi8B & $FFFF) }
  [140] = { offset = (FrameRandi8C & $FFFF) }
  [141] = { offset = (FrameRandi8D & $FFFF) }
  [142] = { offset = (FrameRandi8E & $FFFF) }
  [143] = { offset = (FrameRandi8F & $FFFF) }
  [144] = { offset = (FrameRandi90 & $FFFF) }
  [145] = { offset = (FrameRandi91 & $FFFF) }
  [146] = { offset = (FrameRandi92 & $FFFF) }
  [147] = { offset = (FrameRandi93 & $FFFF) }
  [148] = { offset = (FrameRandi94 & $FFFF) }
  [149] = { offset = (FrameRandi95 & $FFFF) }
  [150] = { offset = (FrameRandi96 & $FFFF) }
  [151] = { offset = (FrameRandi97 & $FFFF) }
  [152] = { offset = (FrameRandi98 & $FFFF) }
  [153] = { offset = (FrameRandi99 & $FFFF) }
  [154] = { offset = (FrameRandi9A & $FFFF) }
  [155] = { offset = (FrameRandi9B & $FFFF) }
  [156] = { offset = (FrameRandi9C & $FFFF) }
  [157] = { offset = (FrameRandi9D & $FFFF) }
  [158] = { offset = (FrameRandi9E & $FFFF) }
  [159] = { offset = (FrameRandi9F & $FFFF) }
  [160] = { offset = (FrameRandiA0 & $FFFF) }
  [161] = { offset = (FrameRandiA1 & $FFFF) }
  [162] = { offset = (FrameRandiA2 & $FFFF) }
  [163] = { offset = (FrameRandiA3 & $FFFF) }
  [164] = { offset = (FrameRandiA4 & $FFFF) }
  [165] = { offset = (FrameRandiA5 & $FFFF) }
  [166] = { offset = (FrameRandiA6 & $FFFF) }
  [167] = { offset = (FrameRandiA7 & $FFFF) }
  [168] = { offset = (FrameRandiA8 & $FFFF) }
  [169] = { offset = (FrameRandiA9 & $FFFF) }
  [170] = { offset = (FrameRandiAA & $FFFF) }
  [171] = { offset = (FrameRandiAB & $FFFF) }
  [172] = { offset = (FrameRandiAC & $FFFF) }
  [173] = { offset = (FrameRandiAD & $FFFF) }
  [174] = { offset = (FrameRandiAE & $FFFF) }
  [175] = { offset = (FrameRandiAF & $FFFF) }
  [176] = { offset = (FrameRandiB0 & $FFFF) }
  [177] = { offset = (FrameRandiB1 & $FFFF) }
  [178] = { offset = (FrameRandiB2 & $FFFF) }
  [179] = { offset = (FrameRandiB3 & $FFFF) }
  [180] = { offset = (FrameRandiB4 & $FFFF) }
  [181] = { offset = (FrameRandiB5 & $FFFF) }
  [182] = { offset = (FrameRandiB6 & $FFFF) }
  [183] = { offset = (FrameRandiB7 & $FFFF) }
  [184] = { offset = (FrameRandiB8 & $FFFF) }
  [185] = { offset = (FrameRandiB9 & $FFFF) }
  [186] = { offset = (FrameRandiBA & $FFFF) }
  [187] = { offset = (FrameRandiBB & $FFFF) }
  [188] = { offset = (FrameRandiBC & $FFFF) }
  [189] = { offset = (FrameRandiBD & $FFFF) }
  [190] = { offset = (FrameRandiBE & $FFFF) }
  [191] = { offset = (FrameRandiBF & $FFFF) }
  [192] = { offset = (FrameRandiC0 & $FFFF) }
  [193] = { offset = (FrameRandiC1 & $FFFF) }
  [194] = { offset = (FrameRandiC2 & $FFFF) }
  [195] = { offset = (FrameRandiC3 & $FFFF) }
  [196] = { offset = (FrameRandiC4 & $FFFF) }
  [197] = { offset = (FrameRandiC5 & $FFFF) }
  [198] = { offset = (FrameRandiC6 & $FFFF) }
  [199] = { offset = (FrameRandiC7 & $FFFF) }
  [200] = { offset = (FrameRandiC8 & $FFFF) }
  [201] = { offset = (FrameRandiC9 & $FFFF) }
  [202] = { offset = (FrameRandiCA & $FFFF) }
  [203] = { offset = (FrameSharedParty & $FFFF) }
  [204] = { offset = (FrameRandiCC & $FFFF) }
  [205] = { offset = (FrameRandiCD & $FFFF) }
  [206] = { offset = (FrameRandiCE & $FFFF) }
  [207] = { offset = (FrameRandiCF & $FFFF) }
  [208] = { offset = (FrameRandiD0 & $FFFF) }
  [209] = { offset = (FrameRandiD1 & $FFFF) }
  [210] = { offset = (FrameRandiD2 & $FFFF) }
  [211] = { offset = (FrameRandiD3 & $FFFF) }
  [212] = { offset = (FrameRandiD4 & $FFFF) }
  [213] = { offset = (FrameRandiD5 & $FFFF) }
  [214] = { offset = (FrameRandiD6 & $FFFF) }
  [215] = { offset = (FrameRandiD7 & $FFFF) }
  [216] = { offset = (FrameRandiD8 & $FFFF) }
  [217] = { offset = (FrameRandiD9 & $FFFF) }
  [218] = { offset = (FrameRandiDA & $FFFF) }
  [219] = { offset = (FrameRandiDB & $FFFF) }
  [220] = { offset = (FrameRandiDC & $FFFF) }
  [221] = { offset = (FrameRandiDD & $FFFF) }
  [222] = { offset = (FrameRandiDE & $FFFF) }
  [223] = { offset = (FrameRandiDF & $FFFF) }
  [224] = { offset = (FrameRandiE0 & $FFFF) }
  [225] = { offset = (FrameRandiE1 & $FFFF) }
  [226] = { offset = (FrameRandiE2 & $FFFF) }
  [227] = { offset = (FrameRandiE3 & $FFFF) }
  [228] = { offset = (FrameRandiE4 & $FFFF) }
  [229] = { offset = (FrameRandiE5 & $FFFF) }
  [230] = { offset = (FrameRandiE6 & $FFFF) }

  [231] = { offset = (FramePygmyRandi00 & $FFFF) }
  [232] = { offset = (FramePygmyRandi01 & $FFFF) }
  [233] = { offset = (FramePygmyRandi02 & $FFFF) }
  [234] = { offset = (FramePygmyRandi03 & $FFFF) }
  [235] = { offset = (FramePygmyRandi04 & $FFFF) }
  [236] = { offset = (FramePygmyRandi05 & $FFFF) }
  [237] = { offset = (FramePygmyRandi06 & $FFFF) }
  [238] = { offset = (FramePygmyRandi07 & $FFFF) }
  [239] = { offset = (FramePygmyRandi08 & $FFFF) }
  [240] = { offset = (FramePygmyRandi09 & $FFFF) }
  [241] = { offset = (FramePygmyRandi0A & $FFFF) }
  [242] = { offset = (FramePygmyRandi0B & $FFFF) }
  [243] = { offset = (FramePygmyRandi0C & $FFFF) }
  [244] = { offset = (FramePygmyRandi0C & $FFFF) }
  [245] = { offset = (FramePygmyRandi0C & $FFFF) }
  [246] = { offset = (FramePygmyRandi0C & $FFFF) }
  [247] = { offset = (FramePygmyRandi0C & $FFFF) }
  [248] = { offset = (FramePygmyRandi0C & $FFFF) }
  ; Pygmy selectors $12-$18 in each party list point to $D2FFFF. The frame reader wraps
  ; into the start of this bank. Gameplay selection of these cues is unconfirmed.
  [249] = { offset = (FramePygmyBankWrap & $FFFF) }
  [250] = { offset = (FramePygmyBankWrap & $FFFF) }
  [251] = { offset = (FramePygmyBankWrap & $FFFF) }
  [252] = { offset = (FramePygmyBankWrap & $FFFF) }
  [253] = { offset = (FramePygmyBankWrap & $FFFF) }
  [254] = { offset = (FramePygmyBankWrap & $FFFF) }
  [255] = { offset = (FramePygmyBankWrap & $FFFF) }

  ; Actor types $81, $8B, $8E, $E5 share this directory base.
  [256] = { offset = (FramePrimm00 & $FFFF) }
  [257] = { offset = (FramePrimm01 & $FFFF) }
  [258] = { offset = (FramePrimm02 & $FFFF) }
  [259] = { offset = (FramePrimm03 & $FFFF) }
  [260] = { offset = (FramePrimm04 & $FFFF) }
  [261] = { offset = (FramePrimm05 & $FFFF) }
  [262] = { offset = (FramePrimm06 & $FFFF) }
  [263] = { offset = (FramePrimm07 & $FFFF) }
  [264] = { offset = (FramePrimm08 & $FFFF) }
  [265] = { offset = (FramePrimm09 & $FFFF) }
  [266] = { offset = (FramePrimm0A & $FFFF) }
  [267] = { offset = (FramePrimm0B & $FFFF) }
  [268] = { offset = (FramePrimm0C & $FFFF) }
  [269] = { offset = (FramePrimm0D & $FFFF) }
  [270] = { offset = (FramePrimm0E & $FFFF) }
  [271] = { offset = (FramePrimm0F & $FFFF) }
  [272] = { offset = (FramePrimm10 & $FFFF) }
  [273] = { offset = (FramePrimm11 & $FFFF) }
  [274] = { offset = (FramePrimm12 & $FFFF) }
  [275] = { offset = (FramePrimm13 & $FFFF) }
  [276] = { offset = (FramePrimm14 & $FFFF) }
  [277] = { offset = (FramePrimm15 & $FFFF) }
  [278] = { offset = (FramePrimm16 & $FFFF) }
  [279] = { offset = (FramePrimm17 & $FFFF) }
  [280] = { offset = (FramePrimm18 & $FFFF) }
  [281] = { offset = (FramePrimm19 & $FFFF) }
  [282] = { offset = (FramePrimm1A & $FFFF) }
  [283] = { offset = (FramePrimm1B & $FFFF) }
  [284] = { offset = (FramePrimm1C & $FFFF) }
  [285] = { offset = (FramePrimm1D & $FFFF) }
  [286] = { offset = (FramePrimm1E & $FFFF) }
  [287] = { offset = (FramePrimm1F & $FFFF) }
  [288] = { offset = (FramePrimm20 & $FFFF) }
  [289] = { offset = (FramePrimm21 & $FFFF) }
  [290] = { offset = (FramePrimm22 & $FFFF) }
  [291] = { offset = (FramePrimm23 & $FFFF) }
  [292] = { offset = (FramePrimm24 & $FFFF) }
  [293] = { offset = (FramePrimm25 & $FFFF) }
  [294] = { offset = (FramePrimm26 & $FFFF) }
  [295] = { offset = (FramePrimm27 & $FFFF) }
  [296] = { offset = (FramePrimm28 & $FFFF) }
  [297] = { offset = (FramePrimm29 & $FFFF) }
  [298] = { offset = (FramePrimm2A & $FFFF) }
  [299] = { offset = (FramePrimm2B & $FFFF) }
  [300] = { offset = (FramePrimm2C & $FFFF) }
  [301] = { offset = (FramePrimm2D & $FFFF) }
  [302] = { offset = (FramePrimm2E & $FFFF) }
  [303] = { offset = (FramePrimm2F & $FFFF) }
  [304] = { offset = (FramePrimm30 & $FFFF) }
  [305] = { offset = (FramePrimm31 & $FFFF) }
  [306] = { offset = (FramePrimm32 & $FFFF) }
  [307] = { offset = (FramePrimm33 & $FFFF) }
  [308] = { offset = (FramePrimm34 & $FFFF) }
  [309] = { offset = (FramePrimm35 & $FFFF) }
  [310] = { offset = (FramePrimm36 & $FFFF) }
  [311] = { offset = (FramePrimm37 & $FFFF) }
  [312] = { offset = (FrameSharedParty & $FFFF) }
  [313] = { offset = (FrameSharedParty & $FFFF) }
  [314] = { offset = (FramePrimm3A & $FFFF) }
  [315] = { offset = (FramePrimm3B & $FFFF) }
  [316] = { offset = (FramePrimm3C & $FFFF) }
  [317] = { offset = (FramePrimm3D & $FFFF) }
  [318] = { offset = (FramePrimm3E & $FFFF) }
  [319] = { offset = (FramePrimm3F & $FFFF) }
  [320] = { offset = (FramePrimm40 & $FFFF) }
  [321] = { offset = (FramePrimm41 & $FFFF) }
  [322] = { offset = (FramePrimm42 & $FFFF) }
  [323] = { offset = (FramePrimm43 & $FFFF) }
  [324] = { offset = (FramePrimm44 & $FFFF) }
  [325] = { offset = (FramePrimm45 & $FFFF) }
  [326] = { offset = (FramePrimm46 & $FFFF) }
  [327] = { offset = (FramePrimm47 & $FFFF) }
  [328] = { offset = (FramePrimm48 & $FFFF) }
  [329] = { offset = (FramePrimm49 & $FFFF) }
  [330] = { offset = (FramePrimm4A & $FFFF) }
  [331] = { offset = (FramePrimm4B & $FFFF) }
  [332] = { offset = (FramePrimm4C & $FFFF) }
  [333] = { offset = (FramePrimm4D & $FFFF) }
  [334] = { offset = (FramePrimm4E & $FFFF) }
  [335] = { offset = (FramePrimm4F & $FFFF) }
  [336] = { offset = (FramePrimm50 & $FFFF) }
  [337] = { offset = (FramePrimm51 & $FFFF) }
  [338] = { offset = (FramePrimm52 & $FFFF) }
  [339] = { offset = (FramePrimm53 & $FFFF) }
  [340] = { offset = (FramePrimm54 & $FFFF) }
  [341] = { offset = (FramePrimm55 & $FFFF) }
  [342] = { offset = (FramePrimm56 & $FFFF) }
  [343] = { offset = (FramePrimm57 & $FFFF) }
  [344] = { offset = (FramePrimm58 & $FFFF) }
  [345] = { offset = (FramePrimm59 & $FFFF) }
  [346] = { offset = (FramePrimm5A & $FFFF) }
  [347] = { offset = (FramePrimm5B & $FFFF) }
  [348] = { offset = (FramePrimm5C & $FFFF) }
  [349] = { offset = (FramePrimm5D & $FFFF) }
  [350] = { offset = (FramePrimm5E & $FFFF) }
  [351] = { offset = (FramePrimm5F & $FFFF) }
  [352] = { offset = (FramePrimm60 & $FFFF) }
  [353] = { offset = (FramePrimm61 & $FFFF) }
  [354] = { offset = (FramePrimm62 & $FFFF) }
  [355] = { offset = (FramePrimm63 & $FFFF) }
  [356] = { offset = (FramePrimm64 & $FFFF) }
  [357] = { offset = (FramePrimm65 & $FFFF) }
  [358] = { offset = (FramePrimm66 & $FFFF) }
  [359] = { offset = (FramePrimm67 & $FFFF) }
  [360] = { offset = (FramePrimm68 & $FFFF) }
  [361] = { offset = (FramePrimm69 & $FFFF) }
  [362] = { offset = (FramePrimm6A & $FFFF) }
  [363] = { offset = (FramePrimm6A & $FFFF) }
  [364] = { offset = (FramePrimm6A & $FFFF) }
  [365] = { offset = (FramePrimm6A & $FFFF) }
  [366] = { offset = (FramePrimm6A & $FFFF) }
  [367] = { offset = (FramePrimm6A & $FFFF) }
  [368] = { offset = (FramePrimm6A & $FFFF) }
  [369] = { offset = (FramePrimm6A & $FFFF) }
  [370] = { offset = (FramePrimm6A & $FFFF) }
  [371] = { offset = (FramePrimm6A & $FFFF) }
  [372] = { offset = (FramePrimm6A & $FFFF) }
  [373] = { offset = (FramePrimm6A & $FFFF) }
  [374] = { offset = (FramePrimm6A & $FFFF) }
  [375] = { offset = (FramePrimm77 & $FFFF) }
  [376] = { offset = (FramePrimm78 & $FFFF) }
  [377] = { offset = (FramePrimm79 & $FFFF) }
  [378] = { offset = (FramePrimm7A & $FFFF) }
  [379] = { offset = (FramePrimm7B & $FFFF) }
  [380] = { offset = (FramePrimm7C & $FFFF) }
  [381] = { offset = (FramePrimm7D & $FFFF) }
  [382] = { offset = (FramePrimm7E & $FFFF) }
  [383] = { offset = (FramePrimm7F & $FFFF) }
  [384] = { offset = (FramePrimm80 & $FFFF) }
  [385] = { offset = (FramePrimm81 & $FFFF) }
  [386] = { offset = (FramePrimm82 & $FFFF) }
  [387] = { offset = (FramePrimm83 & $FFFF) }
  [388] = { offset = (FramePrimm84 & $FFFF) }
  [389] = { offset = (FramePrimm85 & $FFFF) }
  [390] = { offset = (FramePrimm86 & $FFFF) }
  [391] = { offset = (FramePrimm87 & $FFFF) }
  [392] = { offset = (FramePrimm88 & $FFFF) }
  [393] = { offset = (FramePrimm89 & $FFFF) }
  [394] = { offset = (FramePrimm8A & $FFFF) }
  [395] = { offset = (FramePrimm8B & $FFFF) }
  [396] = { offset = (FramePrimm8C & $FFFF) }
  [397] = { offset = (FramePrimm8D & $FFFF) }
  [398] = { offset = (FramePrimm8E & $FFFF) }
  [399] = { offset = (FramePrimm8F & $FFFF) }
  [400] = { offset = (FramePrimm90 & $FFFF) }
  [401] = { offset = (FramePrimm91 & $FFFF) }
  [402] = { offset = (FramePrimm92 & $FFFF) }
  [403] = { offset = (FramePrimm93 & $FFFF) }
  [404] = { offset = (FramePrimm94 & $FFFF) }
  [405] = { offset = (FramePrimm95 & $FFFF) }
  [406] = { offset = (FramePrimm96 & $FFFF) }
  [407] = { offset = (FramePrimm97 & $FFFF) }
  [408] = { offset = (FramePrimm98 & $FFFF) }
  [409] = { offset = (FramePrimm99 & $FFFF) }
  [410] = { offset = (FramePrimm9A & $FFFF) }
  [411] = { offset = (FramePrimm9B & $FFFF) }
  [412] = { offset = (FramePrimm9C & $FFFF) }
  [413] = { offset = (FramePrimm9D & $FFFF) }
  [414] = { offset = (FramePrimm9E & $FFFF) }
  [415] = { offset = (FramePrimm9F & $FFFF) }
  [416] = { offset = (FramePrimmA0 & $FFFF) }
  [417] = { offset = (FramePrimmA1 & $FFFF) }
  [418] = { offset = (FramePrimmA2 & $FFFF) }
  [419] = { offset = (FramePrimmA3 & $FFFF) }
  [420] = { offset = (FramePrimmA4 & $FFFF) }
  [421] = { offset = (FramePrimmA5 & $FFFF) }
  [422] = { offset = (FramePrimmA6 & $FFFF) }
  [423] = { offset = (FramePrimmA7 & $FFFF) }
  [424] = { offset = (FramePrimmA8 & $FFFF) }
  [425] = { offset = (FramePrimmA9 & $FFFF) }
  [426] = { offset = (FramePrimmAA & $FFFF) }
  [427] = { offset = (FramePrimmAB & $FFFF) }
  [428] = { offset = (FramePrimmAC & $FFFF) }
  [429] = { offset = (FramePrimmAD & $FFFF) }
  [430] = { offset = (FramePrimmAE & $FFFF) }
  [431] = { offset = (FramePrimmAF & $FFFF) }
  [432] = { offset = (FramePrimmB0 & $FFFF) }
  [433] = { offset = (FramePrimmB1 & $FFFF) }
  [434] = { offset = (FramePrimmB2 & $FFFF) }
  [435] = { offset = (FramePrimmB3 & $FFFF) }
  [436] = { offset = (FramePrimmB4 & $FFFF) }
  [437] = { offset = (FramePrimmB5 & $FFFF) }
  [438] = { offset = (FramePrimmB6 & $FFFF) }
  [439] = { offset = (FramePrimmB7 & $FFFF) }
  [440] = { offset = (FramePrimmB8 & $FFFF) }
  [441] = { offset = (FramePrimmB9 & $FFFF) }
  [442] = { offset = (FramePrimmBA & $FFFF) }
  [443] = { offset = (FramePrimmBB & $FFFF) }
  [444] = { offset = (FramePrimmBC & $FFFF) }
  [445] = { offset = (FramePrimmBD & $FFFF) }
  [446] = { offset = (FramePrimmBE & $FFFF) }
  [447] = { offset = (FramePrimmBF & $FFFF) }
  [448] = { offset = (FramePrimmC0 & $FFFF) }
  [449] = { offset = (FramePrimmC1 & $FFFF) }
  [450] = { offset = (FramePrimmC2 & $FFFF) }
  [451] = { offset = (FramePrimmC3 & $FFFF) }
  [452] = { offset = (FramePrimmC4 & $FFFF) }
  [453] = { offset = (FramePrimmC5 & $FFFF) }
  [454] = { offset = (FramePrimmC6 & $FFFF) }
  [455] = { offset = (FramePrimmC7 & $FFFF) }
  [456] = { offset = (FramePrimmC8 & $FFFF) }
  [457] = { offset = (FramePrimmC9 & $FFFF) }
  [458] = { offset = (FramePrimmCA & $FFFF) }
  [459] = { offset = (FrameSharedParty & $FFFF) }
  [460] = { offset = (FramePrimmCC & $FFFF) }
  [461] = { offset = (FramePrimmCD & $FFFF) }
  [462] = { offset = (FramePrimmCE & $FFFF) }
  [463] = { offset = (FramePrimmCF & $FFFF) }
  [464] = { offset = (FramePrimmD0 & $FFFF) }
  [465] = { offset = (FramePrimmD1 & $FFFF) }
  [466] = { offset = (FramePrimmD2 & $FFFF) }
  [467] = { offset = (FramePrimmD3 & $FFFF) }
  [468] = { offset = (FramePrimmD4 & $FFFF) }
  [469] = { offset = (FramePrimmD5 & $FFFF) }
  [470] = { offset = (FramePrimmD6 & $FFFF) }
  [471] = { offset = (FramePrimmD7 & $FFFF) }
  [472] = { offset = (FramePrimmD8 & $FFFF) }
  [473] = { offset = (FramePrimmD9 & $FFFF) }
  [474] = { offset = (FramePrimmDA & $FFFF) }
  [475] = { offset = (FramePrimmDB & $FFFF) }
  [476] = { offset = (FramePrimmDC & $FFFF) }
  [477] = { offset = (FramePrimmDD & $FFFF) }
  [478] = { offset = (FramePrimmDE & $FFFF) }
  [479] = { offset = (FramePrimmDF & $FFFF) }
  [480] = { offset = (FramePrimmE0 & $FFFF) }
  [481] = { offset = (FramePrimmE1 & $FFFF) }
  [482] = { offset = (FramePrimmE2 & $FFFF) }
  [483] = { offset = (FramePrimmE3 & $FFFF) }
  [484] = { offset = (FramePrimmE4 & $FFFF) }
  [485] = { offset = (FramePrimmE5 & $FFFF) }
  [486] = { offset = (FramePrimmE6 & $FFFF) }

  [487] = { offset = (FramePygmyPrimm00 & $FFFF) }
  [488] = { offset = (FramePygmyPrimm01 & $FFFF) }
  [489] = { offset = (FramePygmyPrimm02 & $FFFF) }
  [490] = { offset = (FramePygmyPrimm03 & $FFFF) }
  [491] = { offset = (FramePygmyPrimm04 & $FFFF) }
  [492] = { offset = (FramePygmyPrimm05 & $FFFF) }
  [493] = { offset = (FramePygmyPrimm06 & $FFFF) }
  [494] = { offset = (FramePygmyPrimm07 & $FFFF) }
  [495] = { offset = (FramePygmyPrimm08 & $FFFF) }
  [496] = { offset = (FramePygmyPrimm09 & $FFFF) }
  [497] = { offset = (FramePygmyPrimm0A & $FFFF) }
  [498] = { offset = (FramePygmyPrimm0B & $FFFF) }
  [499] = { offset = (FramePygmyPrimm0C & $FFFF) }
  [500] = { offset = (FramePygmyPrimm0D & $FFFF) }
  [501] = { offset = (FramePygmyPrimm0E & $FFFF) }
  [502] = { offset = (FramePygmyPrimm0F & $FFFF) }
  [503] = { offset = (FramePygmyPrimm10 & $FFFF) }
  [504] = { offset = (FramePygmyPrimm11 & $FFFF) }
  [505] = { offset = (FramePygmyBankWrap & $FFFF) }
  [506] = { offset = (FramePygmyBankWrap & $FFFF) }
  [507] = { offset = (FramePygmyBankWrap & $FFFF) }
  [508] = { offset = (FramePygmyBankWrap & $FFFF) }
  [509] = { offset = (FramePygmyBankWrap & $FFFF) }
  [510] = { offset = (FramePygmyBankWrap & $FFFF) }
  [511] = { offset = (FramePygmyBankWrap & $FFFF) }

  ; Actor types $82, $8C, $8F, $E6 share this directory base.
  [512] = { offset = (FramePopoi00 & $FFFF) }
  [513] = { offset = (FramePopoi01 & $FFFF) }
  [514] = { offset = (FramePopoi02 & $FFFF) }
  [515] = { offset = (FramePopoi03 & $FFFF) }
  [516] = { offset = (FramePopoi04 & $FFFF) }
  [517] = { offset = (FramePopoi05 & $FFFF) }
  [518] = { offset = (FramePopoi06 & $FFFF) }
  [519] = { offset = (FramePopoi07 & $FFFF) }
  [520] = { offset = (FramePopoi08 & $FFFF) }
  [521] = { offset = (FramePopoi09 & $FFFF) }
  [522] = { offset = (FramePopoi0A & $FFFF) }
  [523] = { offset = (FramePopoi0B & $FFFF) }
  [524] = { offset = (FramePopoi0C & $FFFF) }
  [525] = { offset = (FramePopoi0D & $FFFF) }
  [526] = { offset = (FramePopoi0E & $FFFF) }
  [527] = { offset = (FramePopoi0F & $FFFF) }
  [528] = { offset = (FramePopoi10 & $FFFF) }
  [529] = { offset = (FramePopoi11 & $FFFF) }
  [530] = { offset = (FramePopoi12 & $FFFF) }
  [531] = { offset = (FramePopoi13 & $FFFF) }
  [532] = { offset = (FramePopoi14 & $FFFF) }
  [533] = { offset = (FramePopoi15 & $FFFF) }
  [534] = { offset = (FramePopoi16 & $FFFF) }
  [535] = { offset = (FramePopoi17 & $FFFF) }
  [536] = { offset = (FramePopoi18 & $FFFF) }
  [537] = { offset = (FramePopoi19 & $FFFF) }
  [538] = { offset = (FramePopoi1A & $FFFF) }
  [539] = { offset = (FramePopoi1B & $FFFF) }
  [540] = { offset = (FramePopoi1C & $FFFF) }
  [541] = { offset = (FramePopoi1D & $FFFF) }
  [542] = { offset = (FramePopoi1E & $FFFF) }
  [543] = { offset = (FramePopoi1F & $FFFF) }
  [544] = { offset = (FramePopoi20 & $FFFF) }
  [545] = { offset = (FramePopoi21 & $FFFF) }
  [546] = { offset = (FramePopoi22 & $FFFF) }
  [547] = { offset = (FramePopoi23 & $FFFF) }
  [548] = { offset = (FramePopoi24 & $FFFF) }
  [549] = { offset = (FramePopoi25 & $FFFF) }
  [550] = { offset = (FramePopoi26 & $FFFF) }
  [551] = { offset = (FramePopoi27 & $FFFF) }
  [552] = { offset = (FramePopoi28 & $FFFF) }
  [553] = { offset = (FramePopoi29 & $FFFF) }
  [554] = { offset = (FramePopoi2A & $FFFF) }
  [555] = { offset = (FramePopoi2B & $FFFF) }
  [556] = { offset = (FramePopoi2C & $FFFF) }
  [557] = { offset = (FramePopoi2D & $FFFF) }
  [558] = { offset = (FramePopoi2E & $FFFF) }
  [559] = { offset = (FramePopoi2F & $FFFF) }
  [560] = { offset = (FramePopoi30 & $FFFF) }
  [561] = { offset = (FramePopoi31 & $FFFF) }
  [562] = { offset = (FramePopoi32 & $FFFF) }
  [563] = { offset = (FramePopoi33 & $FFFF) }
  [564] = { offset = (FramePopoi34 & $FFFF) }
  [565] = { offset = (FramePopoi35 & $FFFF) }
  [566] = { offset = (FramePopoi36 & $FFFF) }
  [567] = { offset = (FramePopoi37 & $FFFF) }
  [568] = { offset = (FrameSharedParty & $FFFF) }
  [569] = { offset = (FrameSharedParty & $FFFF) }
  [570] = { offset = (FramePopoi3A & $FFFF) }
  [571] = { offset = (FramePopoi3B & $FFFF) }
  [572] = { offset = (FramePopoi3C & $FFFF) }
  [573] = { offset = (FramePopoi3D & $FFFF) }
  [574] = { offset = (FramePopoi3E & $FFFF) }
  [575] = { offset = (FramePopoi3F & $FFFF) }
  [576] = { offset = (FramePopoiCaught & $FFFF) }
  [577] = { offset = (FramePopoi41 & $FFFF) }
  [578] = { offset = (FramePopoi42 & $FFFF) }
  [579] = { offset = (FramePopoi43 & $FFFF) }
  [580] = { offset = (FramePopoi44 & $FFFF) }
  [581] = { offset = (FramePopoi45 & $FFFF) }
  [582] = { offset = (FramePopoi46 & $FFFF) }
  [583] = { offset = (FramePopoi47 & $FFFF) }
  [584] = { offset = (FramePopoi48 & $FFFF) }
  [585] = { offset = (FramePopoi49 & $FFFF) }
  [586] = { offset = (FramePopoi4A & $FFFF) }
  [587] = { offset = (FramePopoi4B & $FFFF) }
  [588] = { offset = (FramePopoi4C & $FFFF) }
  [589] = { offset = (FramePopoi4D & $FFFF) }
  [590] = { offset = (FramePopoi4E & $FFFF) }
  [591] = { offset = (FramePopoi4F & $FFFF) }
  [592] = { offset = (FramePopoi50 & $FFFF) }
  [593] = { offset = (FramePopoi51 & $FFFF) }
  [594] = { offset = (FramePopoi52 & $FFFF) }
  [595] = { offset = (FramePopoi53 & $FFFF) }
  [596] = { offset = (FramePopoi54 & $FFFF) }
  [597] = { offset = (FramePopoi55 & $FFFF) }
  [598] = { offset = (FramePopoi56 & $FFFF) }
  [599] = { offset = (FramePopoi57 & $FFFF) }
  [600] = { offset = (FramePopoi58 & $FFFF) }
  [601] = { offset = (FramePopoi59 & $FFFF) }
  [602] = { offset = (FramePopoi5A & $FFFF) }
  [603] = { offset = (FramePopoi5B & $FFFF) }
  [604] = { offset = (FramePopoi5C & $FFFF) }
  [605] = { offset = (FramePopoi5D & $FFFF) }
  [606] = { offset = (FramePopoi5E & $FFFF) }
  [607] = { offset = (FramePopoi5F & $FFFF) }
  [608] = { offset = (FramePopoi60 & $FFFF) }
  [609] = { offset = (FramePopoi61 & $FFFF) }
  [610] = { offset = (FramePopoi62 & $FFFF) }
  [611] = { offset = (FramePopoi63 & $FFFF) }
  [612] = { offset = (FramePopoi64 & $FFFF) }
  [613] = { offset = (FramePopoi65 & $FFFF) }
  [614] = { offset = (FramePopoi66 & $FFFF) }
  [615] = { offset = (FramePopoi67 & $FFFF) }
  [616] = { offset = (FramePopoi68 & $FFFF) }
  [617] = { offset = (FramePopoi69 & $FFFF) }
  [618] = { offset = (FramePopoi6A & $FFFF) }
  [619] = { offset = (FramePopoi6A & $FFFF) }
  [620] = { offset = (FramePopoi6A & $FFFF) }
  [621] = { offset = (FramePopoi6A & $FFFF) }
  [622] = { offset = (FramePopoi6A & $FFFF) }
  [623] = { offset = (FramePopoi6A & $FFFF) }
  [624] = { offset = (FramePopoi6A & $FFFF) }
  [625] = { offset = (FramePopoi6A & $FFFF) }
  [626] = { offset = (FramePopoi6A & $FFFF) }
  [627] = { offset = (FramePopoi6A & $FFFF) }
  [628] = { offset = (FramePopoi6A & $FFFF) }
  [629] = { offset = (FramePopoi6A & $FFFF) }
  [630] = { offset = (FramePopoi6A & $FFFF) }
  [631] = { offset = (FramePopoi77 & $FFFF) }
  [632] = { offset = (FramePopoi78 & $FFFF) }
  [633] = { offset = (FramePopoi79 & $FFFF) }
  [634] = { offset = (FramePopoi7A & $FFFF) }
  [635] = { offset = (FramePopoi7B & $FFFF) }
  [636] = { offset = (FramePopoi7C & $FFFF) }
  [637] = { offset = (FramePopoi7D & $FFFF) }
  [638] = { offset = (FramePopoi7E & $FFFF) }
  [639] = { offset = (FramePopoi7F & $FFFF) }
  [640] = { offset = (FramePopoi80 & $FFFF) }
  [641] = { offset = (FramePopoi81 & $FFFF) }
  [642] = { offset = (FramePopoi82 & $FFFF) }
  [643] = { offset = (FramePopoi83 & $FFFF) }
  [644] = { offset = (FramePopoi84 & $FFFF) }
  [645] = { offset = (FramePopoi85 & $FFFF) }
  [646] = { offset = (FramePopoi86 & $FFFF) }
  [647] = { offset = (FramePopoi87 & $FFFF) }
  [648] = { offset = (FramePopoi88 & $FFFF) }
  [649] = { offset = (FramePopoi89 & $FFFF) }
  [650] = { offset = (FramePopoi8A & $FFFF) }
  [651] = { offset = (FramePopoi8B & $FFFF) }
  [652] = { offset = (FramePopoi8C & $FFFF) }
  [653] = { offset = (FramePopoi8D & $FFFF) }
  [654] = { offset = (FramePopoi8E & $FFFF) }
  [655] = { offset = (FramePopoi8F & $FFFF) }
  [656] = { offset = (FramePopoi90 & $FFFF) }
  [657] = { offset = (FramePopoi91 & $FFFF) }
  [658] = { offset = (FramePopoi92 & $FFFF) }
  [659] = { offset = (FramePopoi93 & $FFFF) }
  [660] = { offset = (FramePopoi94 & $FFFF) }
  [661] = { offset = (FramePopoi95 & $FFFF) }
  [662] = { offset = (FramePopoi96 & $FFFF) }
  [663] = { offset = (FramePopoi97 & $FFFF) }
  [664] = { offset = (FramePopoi98 & $FFFF) }
  [665] = { offset = (FramePopoi99 & $FFFF) }
  [666] = { offset = (FramePopoi9A & $FFFF) }
  [667] = { offset = (FramePopoi9B & $FFFF) }
  [668] = { offset = (FramePopoi9C & $FFFF) }
  [669] = { offset = (FramePopoi9D & $FFFF) }
  [670] = { offset = (FramePopoi9E & $FFFF) }
  [671] = { offset = (FramePopoi9F & $FFFF) }
  [672] = { offset = (FramePopoiA0 & $FFFF) }
  [673] = { offset = (FramePopoiA1 & $FFFF) }
  [674] = { offset = (FramePopoiA2 & $FFFF) }
  [675] = { offset = (FramePopoiA3 & $FFFF) }
  [676] = { offset = (FramePopoiA4 & $FFFF) }
  [677] = { offset = (FramePopoiA5 & $FFFF) }
  [678] = { offset = (FramePopoiA6 & $FFFF) }
  [679] = { offset = (FramePopoiA7 & $FFFF) }
  [680] = { offset = (FramePopoiA8 & $FFFF) }
  [681] = { offset = (FramePopoiA9 & $FFFF) }
  [682] = { offset = (FramePopoiAA & $FFFF) }
  [683] = { offset = (FramePopoiAB & $FFFF) }
  [684] = { offset = (FramePopoiAC & $FFFF) }
  [685] = { offset = (FramePopoiAD & $FFFF) }
  [686] = { offset = (FramePopoiAE & $FFFF) }
  [687] = { offset = (FramePopoiAF & $FFFF) }
  [688] = { offset = (FramePopoiB0 & $FFFF) }
  [689] = { offset = (FramePopoiB1 & $FFFF) }
  [690] = { offset = (FramePopoiB2 & $FFFF) }
  [691] = { offset = (FramePopoiB3 & $FFFF) }
  [692] = { offset = (FramePopoiB4 & $FFFF) }
  [693] = { offset = (FramePopoiB5 & $FFFF) }
  [694] = { offset = (FramePopoiB6 & $FFFF) }
  [695] = { offset = (FramePopoiB7 & $FFFF) }
  [696] = { offset = (FramePopoiB8 & $FFFF) }
  [697] = { offset = (FramePopoiB9 & $FFFF) }
  [698] = { offset = (FramePopoiBA & $FFFF) }
  [699] = { offset = (FramePopoiBB & $FFFF) }
  [700] = { offset = (FramePopoiBC & $FFFF) }
  [701] = { offset = (FramePopoiBD & $FFFF) }
  [702] = { offset = (FramePopoiBE & $FFFF) }
  [703] = { offset = (FramePopoiBF & $FFFF) }
  [704] = { offset = (FramePopoiC0 & $FFFF) }
  [705] = { offset = (FramePopoiC1 & $FFFF) }
  [706] = { offset = (FramePopoiC2 & $FFFF) }
  [707] = { offset = (FramePopoiC3 & $FFFF) }
  [708] = { offset = (FramePopoiC4 & $FFFF) }
  [709] = { offset = (FramePopoiC5 & $FFFF) }
  [710] = { offset = (FramePopoiC6 & $FFFF) }
  [711] = { offset = (FramePopoiC7 & $FFFF) }
  [712] = { offset = (FramePopoiC8 & $FFFF) }
  [713] = { offset = (FramePopoiC9 & $FFFF) }
  [714] = { offset = (FramePopoiCA & $FFFF) }
  [715] = { offset = (FrameSharedParty & $FFFF) }
  [716] = { offset = (FramePopoiCC & $FFFF) }
  [717] = { offset = (FramePopoiCD & $FFFF) }
  [718] = { offset = (FramePopoiCE & $FFFF) }
  [719] = { offset = (FramePopoiCF & $FFFF) }
  [720] = { offset = (FramePopoiD0 & $FFFF) }
  [721] = { offset = (FramePopoiD1 & $FFFF) }
  [722] = { offset = (FramePopoiD2 & $FFFF) }
  [723] = { offset = (FramePopoiD3 & $FFFF) }
  [724] = { offset = (FramePopoiD4 & $FFFF) }
  [725] = { offset = (FramePopoiD5 & $FFFF) }
  [726] = { offset = (FramePopoiD6 & $FFFF) }
  [727] = { offset = (FramePopoiD7 & $FFFF) }
  [728] = { offset = (FramePopoiD8 & $FFFF) }
  [729] = { offset = (FramePopoiD9 & $FFFF) }
  [730] = { offset = (FramePopoiDA & $FFFF) }
  [731] = { offset = (FramePopoiDB & $FFFF) }
  [732] = { offset = (FramePopoiDC & $FFFF) }
  [733] = { offset = (FramePopoiDD & $FFFF) }
  [734] = { offset = (FramePopoiDE & $FFFF) }
  [735] = { offset = (FramePopoiDF & $FFFF) }
  [736] = { offset = (FramePopoiE0 & $FFFF) }
  [737] = { offset = (FramePopoiE1 & $FFFF) }
  [738] = { offset = (FramePopoiE2 & $FFFF) }
  [739] = { offset = (FramePopoiE3 & $FFFF) }
  [740] = { offset = (FramePopoiE4 & $FFFF) }
  [741] = { offset = (FramePopoiE5 & $FFFF) }
  [742] = { offset = (FramePopoiE6 & $FFFF) }

  [743] = { offset = (FramePygmyPopoi00 & $FFFF) }
  [744] = { offset = (FramePygmyPopoi01 & $FFFF) }
  [745] = { offset = (FramePygmyPopoi02 & $FFFF) }
  [746] = { offset = (FramePygmyPopoi03 & $FFFF) }
  [747] = { offset = (FramePygmyPopoi04 & $FFFF) }
  [748] = { offset = (FramePygmyPopoi05 & $FFFF) }
  [749] = { offset = (FramePygmyPopoi06 & $FFFF) }
  [750] = { offset = (FramePygmyPopoi07 & $FFFF) }
  [751] = { offset = (FramePygmyPopoi08 & $FFFF) }
  [752] = { offset = (FramePygmyPopoi09 & $FFFF) }
  [753] = { offset = (FramePygmyPopoi0A & $FFFF) }
  [754] = { offset = (FramePygmyPopoi0B & $FFFF) }
  [755] = { offset = (FramePygmyPopoi0C & $FFFF) }
  [756] = { offset = (FramePygmyPopoi0D & $FFFF) }
  [757] = { offset = (FramePygmyPopoi0E & $FFFF) }
  [758] = { offset = (FramePygmyPopoi0F & $FFFF) }
  [759] = { offset = (FramePygmyPopoi10 & $FFFF) }
  [760] = { offset = (FramePygmyPopoi11 & $FFFF) }
  [761] = { offset = (FramePygmyBankWrap & $FFFF) }
  [762] = { offset = (FramePygmyBankWrap & $FFFF) }
  [763] = { offset = (FramePygmyBankWrap & $FFFF) }
  [764] = { offset = (FramePygmyBankWrap & $FFFF) }
  [765] = { offset = (FramePygmyBankWrap & $FFFF) }
  [766] = { offset = (FramePygmyBankWrap & $FFFF) }
  [767] = { offset = (FramePygmyBankWrap & $FFFF) }

  [768] = { offset = (FrameGnomeStanding1 & $FFFF) }
  [769] = { offset = (FrameGnomeStanding2 & $FFFF) }
  [770] = { offset = (FrameGnomeStanding3 & $FFFF) }

  [771] = { offset = (FrameUndineStanding0 & $FFFF) }
  [772] = { offset = (FrameUndineStanding1 & $FFFF) }
  [773] = { offset = (FrameUndineStanding2 & $FFFF) }
  [774] = { offset = (FrameUndineStanding3 & $FFFF) }

  [775] = { offset = (FrameSalamando00 & $FFFF) }
  [776] = { offset = (FrameSalamando01 & $FFFF) }
  [777] = { offset = (FrameSalamando02 & $FFFF) }
  [778] = { offset = (FrameSalamando03 & $FFFF) }

  [779] = { offset = (FrameSylphid0 & $FFFF) }
  [780] = { offset = (FrameSylphid1 & $FFFF) }

  [781] = { offset = (FrameLumina00 & $FFFF) }
  [782] = { offset = (FrameLumina01 & $FFFF) }

  [783] = { offset = (FrameShade00 & $FFFF) }
  [784] = { offset = (FrameShade01 & $FFFF) }

  [785] = { offset = (FrameLuna00 & $FFFF) }
  [786] = { offset = (FrameLuna01 & $FFFF) }

  [787] = { offset = (FrameDryad00 & $FFFF) }
  [788] = { offset = (FrameDryad01 & $FFFF) }
  [789] = { offset = (FrameDryad02 & $FFFF) }

  [790] = { offset = (FrameActorD800 & $FFFF) }
  [791] = { offset = (FrameActorD801 & $FFFF) }
  [792] = { offset = (FrameActorD802 & $FFFF) }
  [793] = { offset = (FrameActorD803 & $FFFF) }

  ; Actor types $D9, $DA, $DC share this directory base.
  [794] = { offset = (FrameCannonTopLeft & $FFFF) }
  [795] = { offset = (FrameCannonMiddleLeft & $FFFF) }
  [796] = { offset = (FrameCannonBottomLeft & $FFFF) }

  ; Actor types $D4, $DD, $DE share this directory base.
  [797] = { offset = (FrameCannonMiddleRight & $FFFF) }
  [798] = { offset = (FrameCannonBottomRight & $FFFF) }
  [799] = { offset = (FrameCannonFragment & $FFFF) }
  ; Animation $03 selects $02, $03, $04, $05, $06.
  [800] = { offset = (FrameCannonRight03 & $FFFF) }
  [801] = { offset = (FrameCannonRight04 & $FFFF) }
  [802] = { offset = (FrameCannonRight05 & $FFFF) }
  [803] = { offset = (FrameCannonRight06 & $FFFF) }
  [804] = { offset = (FrameCannonRight07 & $FFFF) }

  [805] = { offset = (FrameWhiteSmokePuff00 & $FFFF) }
  [806] = { offset = (FrameWhiteSmokePuff01 & $FFFF) }
  [807] = { offset = (FrameWhiteSmokePuff02 & $FFFF) }
  [808] = { offset = (FrameWhiteSmokePuff03 & $FFFF) }
  [809] = { offset = (FrameWhiteSmokePuff04 & $FFFF) }
  [810] = { offset = (FrameWhiteSmokePuff05 & $FFFF) }
  [811] = { offset = (FrameWhiteSmokePuff06 & $FFFF) }
  [812] = { offset = (FrameWhiteSmokePuff07 & $FFFF) }
  [813] = { offset = (FrameWhiteSmokePuff08 & $FFFF) }
  [814] = { offset = (FrameWhiteSmokePuff09 & $FFFF) }
  [815] = { offset = (FrameWhiteSmokePuff0A & $FFFF) }
  [816] = { offset = (FrameWhiteSmokePuff0B & $FFFF) }
  [817] = { offset = (FrameWhiteSmokePuff0C & $FFFF) }

  [818] = { offset = (FrameNekoSitting1 & $FFFF) }
  [819] = { offset = (FrameNekoSitting2 & $FFFF) }
  [820] = { offset = (FrameNekoSitting3 & $FFFF) }
  [821] = { offset = (FrameNeko03 & $FFFF) }
  [822] = { offset = (FrameNeko04 & $FFFF) }
  [823] = { offset = (FrameNeko05 & $FFFF) }
  [824] = { offset = (FrameNeko06 & $FFFF) }

  [825] = { offset = (FrameDwarfSouth1 & $FFFF) }
  [826] = { offset = (FrameDwarfNorth1 & $FFFF) }
  [827] = { offset = (FrameDwarfSide1 & $FFFF) }
  [828] = { offset = (FrameDwarfSouth2 & $FFFF) }
  [829] = { offset = (FrameDwarfNorth2 & $FFFF) }
  [830] = { offset = (FrameDwarfSide2 & $FFFF) }
  [831] = { offset = (FrameDwarfSide3 & $FFFF) }
  [832] = { offset = (FrameDwarfSide4 & $FFFF) }

  [833] = { offset = (FrameDwarfElder00 & $FFFF) }
  [834] = { offset = (FrameDwarfElder01 & $FFFF) }
  [835] = { offset = (FrameDwarfElder02 & $FFFF) }
  [836] = { offset = (FrameDwarfElder03 & $FFFF) }
  [837] = { offset = (FrameDwarfElder04 & $FFFF) }
  [838] = { offset = (FrameDwarfElder05 & $FFFF) }
  [839] = { offset = (FrameDwarfElder06 & $FFFF) }
  [840] = { offset = (FrameDwarfElder07 & $FFFF) }
  [841] = { offset = (FrameDwarfElder08 & $FFFF) }
  [842] = { offset = (FrameDwarfElder09 & $FFFF) }

  [843] = { offset = (FrameWattsSouth1 & $FFFF) }
  [844] = { offset = (FrameWattsNorth1 & $FFFF) }
  [845] = { offset = (FrameWattsSide1 & $FFFF) }
  [846] = { offset = (FrameWattsSouth2 & $FFFF) }
  [847] = { offset = (FrameWattsNorth2 & $FFFF) }
  [848] = { offset = (FrameWattsSide2 & $FFFF) }
  [849] = { offset = (FrameWattsSide3 & $FFFF) }
  [850] = { offset = (FrameWattsSide4 & $FFFF) }

  [851] = { offset = (FrameGrandpaStanding0 & $FFFF) }
  [852] = { offset = (FrameGrandpaStanding1 & $FFFF) }
  [853] = { offset = (FrameGrandpaStanding0 & $FFFF) }

  [854] = { offset = (FrameWalrusResident00 & $FFFF) }
  [855] = { offset = (FrameWalrusResident01 & $FFFF) }
  [856] = { offset = (FrameWalrusResident02 & $FFFF) }
  [857] = { offset = (FrameWalrusResident03 & $FFFF) }
  [858] = { offset = (FrameWalrusResident04 & $FFFF) }
  [859] = { offset = (FrameWalrusResident05 & $FFFF) }
  [860] = { offset = (FrameWalrusResident06 & $FFFF) }
  [861] = { offset = (FrameWalrusResident07 & $FFFF) }
  [862] = { offset = (FrameWalrusResident08 & $FFFF) }
  [863] = { offset = (FrameWalrusResident09 & $FFFF) }
  [864] = { offset = (FrameWalrusResident0A & $FFFF) }
  [865] = { offset = (FrameWalrusResident0B & $FFFF) }

  [866] = { offset = (FrameJemaStandingDown & $FFFF) }
  [867] = { offset = (FrameJemaStandingUp & $FFFF) }
  [868] = { offset = (FrameJemaWalkingSide1 & $FFFF) }
  [869] = { offset = (FrameJemaWalkingDown1 & $FFFF) }
  [870] = { offset = (FrameJemaWalkingDown2 & $FFFF) }
  [871] = { offset = (FrameJema05 & $FFFF) }
  [872] = { offset = (FrameJema06 & $FFFF) }
  [873] = { offset = (FrameJemaWalkingSide2 & $FFFF) }
  [874] = { offset = (FrameJema08 & $FFFF) }

  [875] = { offset = (FrameActorD700 & $FFFF) }
  [876] = { offset = (FrameActorD701 & $FFFF) }

  [877] = { offset = (FrameLuka00 & $FFFF) }
  [878] = { offset = (FrameLuka01 & $FFFF) }
  [879] = { offset = (FrameLuka02 & $FFFF) }
  [880] = { offset = (FrameLuka03 & $FFFF) }
  [881] = { offset = (FrameLuka04 & $FFFF) }
  [882] = { offset = (FrameLuka05 & $FFFF) }
  [883] = { offset = (FrameLuka06 & $FFFF) }
  [884] = { offset = (FrameLuka07 & $FFFF) }
  [885] = { offset = (FrameLuka08 & $FFFF) }
  [886] = { offset = (FrameLuka09 & $FFFF) }

  [887] = { offset = (FrameJochTrialOldMan00 & $FFFF) }
  [888] = { offset = (FrameJochTrialOldMan01 & $FFFF) }

  [889] = { offset = (FrameJehk00 & $FFFF) }
  [890] = { offset = (FrameJehk01 & $FFFF) }
  [891] = { offset = (FrameJehk02 & $FFFF) }
  [892] = { offset = (FrameJehk03 & $FFFF) }

  [893] = { offset = (FrameScorpionArmyLeader00 & $FFFF) }
  [894] = { offset = (FrameScorpionArmyLeader01 & $FFFF) }
  [895] = { offset = (FrameScorpionArmyLeader02 & $FFFF) }
  [896] = { offset = (FrameScorpionArmyLeader03 & $FFFF) }
  [897] = { offset = (FrameScorpionArmyLeader04 & $FFFF) }
  [898] = { offset = (FrameScorpionArmyLeader05 & $FFFF) }
  [899] = { offset = (FrameScorpionArmyLeader06 & $FFFF) }
  [900] = { offset = (FrameScorpionArmyLeader07 & $FFFF) }
  [901] = { offset = (FrameScorpionArmyLeader08 & $FFFF) }
  [902] = { offset = (FrameScorpionArmyLeader09 & $FFFF) }
  [903] = { offset = (FrameScorpionArmyLeader0A & $FFFF) }
  [904] = { offset = (FrameScorpionArmyLeader0B & $FFFF) }
  [905] = { offset = (FrameScorpionArmyLeader0C & $FFFF) }

  [906] = { offset = (FrameScorpionArmySoldier00 & $FFFF) }
  [907] = { offset = (FrameScorpionArmySoldier01 & $FFFF) }
  [908] = { offset = (FrameScorpionArmySoldier02 & $FFFF) }
  [909] = { offset = (FrameScorpionArmySoldier03 & $FFFF) }
  [910] = { offset = (FrameScorpionArmySoldier04 & $FFFF) }
  [911] = { offset = (FrameScorpionArmySoldier05 & $FFFF) }
  [912] = { offset = (FrameScorpionArmySoldier06 & $FFFF) }
  [913] = { offset = (FrameScorpionArmySoldier07 & $FFFF) }
  [914] = { offset = (FrameScorpionArmySoldier08 & $FFFF) }
  [915] = { offset = (FrameScorpionArmySoldier09 & $FFFF) }

  [916] = { offset = (FramePhanna00 & $FFFF) }
  [917] = { offset = (FramePhanna01 & $FFFF) }
  [918] = { offset = (FramePhanna02 & $FFFF) }
  [919] = { offset = (FramePhanna03 & $FFFF) }
  [920] = { offset = (FramePhanna04 & $FFFF) }
  [921] = { offset = (FramePhanna05 & $FFFF) }
  [922] = { offset = (FramePhanna06 & $FFFF) }
  [923] = { offset = (FramePhanna07 & $FFFF) }

  [924] = { offset = (FrameKrissie00 & $FFFF) }
  [925] = { offset = (FrameKrissie01 & $FFFF) }
  [926] = { offset = (FrameKrissie02 & $FFFF) }
  [927] = { offset = (FrameKrissie03 & $FFFF) }
  [928] = { offset = (FrameKrissie04 & $FFFF) }
  [929] = { offset = (FrameKrissie05 & $FFFF) }
  [930] = { offset = (FrameKrissie06 & $FFFF) }
  [931] = { offset = (FrameKrissie07 & $FFFF) }
  [932] = { offset = (FrameKrissie08 & $FFFF) }
  [933] = { offset = (FrameKrissie09 & $FFFF) }
  [934] = { offset = (FrameKrissie0A & $FFFF) }
  [935] = { offset = (FrameKrissie0B & $FFFF) }
  [936] = { offset = (FrameKrissie0C & $FFFF) }
  [937] = { offset = (FrameKrissie0D & $FFFF) }
  [938] = { offset = (FrameKrissie0E & $FFFF) }

  [939] = { offset = (FrameSergo00 & $FFFF) }
  [940] = { offset = (FrameSergo01 & $FFFF) }
  [941] = { offset = (FrameSergo02 & $FFFF) }
  [942] = { offset = (FrameSergo03 & $FFFF) }
  [943] = { offset = (FrameSergo04 & $FFFF) }
  [944] = { offset = (FrameSergo05 & $FFFF) }
  [945] = { offset = (FrameSergo06 & $FFFF) }
  [946] = { offset = (FrameSergo07 & $FFFF) }
  [947] = { offset = (FrameSergo08 & $FFFF) }
  [948] = { offset = (FrameSergo09 & $FFFF) }
  [949] = { offset = (FrameSergo0A & $FFFF) }
  [950] = { offset = (FrameSergo0B & $FFFF) }
  [951] = { offset = (FrameSergo0C & $FFFF) }
  [952] = { offset = (FrameSergo0D & $FFFF) }

  [953] = { offset = (FrameHelmetedRuinsResident00 & $FFFF) }
  [954] = { offset = (FrameHelmetedRuinsResident01 & $FFFF) }
  [955] = { offset = (FrameHelmetedRuinsResident02 & $FFFF) }
  [956] = { offset = (FrameHelmetedRuinsResident03 & $FFFF) }
  [957] = { offset = (FrameHelmetedRuinsResident04 & $FFFF) }
  [958] = { offset = (FrameHelmetedRuinsResident05 & $FFFF) }
  [959] = { offset = (FrameHelmetedRuinsResident06 & $FFFF) }
  [960] = { offset = (FrameHelmetedRuinsResident07 & $FFFF) }
  [961] = { offset = (FrameHelmetedRuinsResident08 & $FFFF) }
  [962] = { offset = (FrameHelmetedRuinsResident09 & $FFFF) }

  ; Actor types $AA, $AB share this directory base.
  [963] = { offset = (FrameMonkAndPecard00 & $FFFF) }
  [964] = { offset = (FrameMonkAndPecard01 & $FFFF) }
  [965] = { offset = (FrameMonkAndPecard02 & $FFFF) }
  [966] = { offset = (FrameMonkAndPecard03 & $FFFF) }
  [967] = { offset = (FrameMonkAndPecard04 & $FFFF) }
  [968] = { offset = (FrameMonkAndPecard05 & $FFFF) }
  [969] = { offset = (FrameMonkAndPecard06 & $FFFF) }
  [970] = { offset = (FrameMonkAndPecard07 & $FFFF) }
  [971] = { offset = (FrameMonkAndPecard08 & $FFFF) }
  [972] = { offset = (FrameMonkAndPecard09 & $FFFF) }

  [973] = { offset = (FrameDyluck00 & $FFFF) }
  [974] = { offset = (FrameDyluck01 & $FFFF) }
  [975] = { offset = (FrameDyluck02 & $FFFF) }
  [976] = { offset = (FrameDyluck03 & $FFFF) }
  [977] = { offset = (FrameDyluck04 & $FFFF) }
  [978] = { offset = (FrameDyluck05 & $FFFF) }
  [979] = { offset = (FrameDyluck06 & $FFFF) }
  [980] = { offset = (FrameDyluck07 & $FFFF) }
  [981] = { offset = (FrameDyluck08 & $FFFF) }
  [982] = { offset = (FrameDyluck09 & $FFFF) }
  [983] = { offset = (FrameDyluck0A & $FFFF) }
  [984] = { offset = (FrameDyluck0B & $FFFF) }
  [985] = { offset = (FrameDyluck0C & $FFFF) }
  [986] = { offset = (FrameDyluck0D & $FFFF) }

  [987] = { offset = (FrameReindeer00 & $FFFF) }
  [988] = { offset = (FrameReindeer01 & $FFFF) }
  [989] = { offset = (FrameReindeer02 & $FFFF) }
  [990] = { offset = (FrameReindeer03 & $FFFF) }
  [991] = { offset = (FrameReindeer04 & $FFFF) }
  [992] = { offset = (FrameReindeer05 & $FFFF) }
  [993] = { offset = (FrameReindeer06 & $FFFF) }
  [994] = { offset = (FrameReindeer07 & $FFFF) }
  [995] = { offset = (FrameReindeer08 & $FFFF) }
  [996] = { offset = (FrameReindeer09 & $FFFF) }

  [997] = { offset = (FrameSanta00 & $FFFF) }
  [998] = { offset = (FrameSanta01 & $FFFF) }
  [999] = { offset = (FrameSanta02 & $FFFF) }
  [1000] = { offset = (FrameSanta03 & $FFFF) }
  [1001] = { offset = (FrameSanta04 & $FFFF) }
  [1002] = { offset = (FrameSanta05 & $FFFF) }
  [1003] = { offset = (FrameSanta06 & $FFFF) }
  [1004] = { offset = (FrameSanta07 & $FFFF) }
  [1005] = { offset = (FrameSanta08 & $FFFF) }
  [1006] = { offset = (FrameSanta09 & $FFFF) }

  [1007] = { offset = (FrameEmperorVandole00 & $FFFF) }
  [1008] = { offset = (FrameEmperorVandole01 & $FFFF) }
  [1009] = { offset = (FrameEmperorVandole02 & $FFFF) }
  [1010] = { offset = (FrameEmperorVandole03 & $FFFF) }
  [1011] = { offset = (FrameEmperorVandole04 & $FFFF) }
  [1012] = { offset = (FrameEmperorVandole05 & $FFFF) }
  [1013] = { offset = (FrameEmperorVandole06 & $FFFF) }
  [1014] = { offset = (FrameEmperorVandole07 & $FFFF) }
  [1015] = { offset = (FrameEmperorVandole08 & $FFFF) }

  [1016] = { offset = (FrameGeshtar00 & $FFFF) }
  [1017] = { offset = (FrameGeshtar01 & $FFFF) }
  [1018] = { offset = (FrameGeshtar02 & $FFFF) }
  [1019] = { offset = (FrameGeshtar03 & $FFFF) }
  [1020] = { offset = (FrameGeshtar04 & $FFFF) }
  [1021] = { offset = (FrameGeshtar05 & $FFFF) }
  [1022] = { offset = (FrameGeshtar06 & $FFFF) }
  [1023] = { offset = (FrameGeshtar07 & $FFFF) }
  [1024] = { offset = (FrameGeshtar07 & $FFFF) }
  [1025] = { offset = (FrameGeshtar09 & $FFFF) }
  [1026] = { offset = (FrameGeshtar0A & $FFFF) }
  [1027] = { offset = (FrameGeshtar0B & $FFFF) }

  [1028] = { offset = (FrameFanha00 & $FFFF) }
  [1029] = { offset = (FrameFanha01 & $FFFF) }
  [1030] = { offset = (FrameFanha02 & $FFFF) }
  [1031] = { offset = (FrameFanha03 & $FFFF) }
  [1032] = { offset = (FrameFanha04 & $FFFF) }
  [1033] = { offset = (FrameFanha05 & $FFFF) }
  [1034] = { offset = (FrameFanha06 & $FFFF) }
  [1035] = { offset = (FrameFanha07 & $FFFF) }
  [1036] = { offset = (FrameFanha08 & $FFFF) }
  [1037] = { offset = (FrameFanha09 & $FFFF) }
  [1038] = { offset = (FrameFanha0A & $FFFF) }
  [1039] = { offset = (FrameFanha0B & $FFFF) }
  [1040] = { offset = (FrameFanha0C & $FFFF) }
  [1041] = { offset = (FrameFanha0D & $FFFF) }

  [1042] = { offset = (FrameWhiteCloakedFigure00 & $FFFF) }
  [1043] = { offset = (FrameWhiteCloakedFigure01 & $FFFF) }
  [1044] = { offset = (FrameWhiteCloakedFigure02 & $FFFF) }
  [1045] = { offset = (FrameWhiteCloakedFigure03 & $FFFF) }
  [1046] = { offset = (FrameWhiteCloakedFigure04 & $FFFF) }
  [1047] = { offset = (FrameWhiteCloakedFigure05 & $FFFF) }
  [1048] = { offset = (FrameWhiteCloakedFigure06 & $FFFF) }
  [1049] = { offset = (FrameWhiteCloakedFigure07 & $FFFF) }
  [1050] = { offset = (FrameWhiteCloakedFigure08 & $FFFF) }
  [1051] = { offset = (FrameWhiteCloakedFigure09 & $FFFF) }

  [1052] = { offset = (FrameSheex00 & $FFFF) }
  [1053] = { offset = (FrameSheex01 & $FFFF) }
  [1054] = { offset = (FrameSheex02 & $FFFF) }
  [1055] = { offset = (FrameSheex03 & $FFFF) }
  [1056] = { offset = (FrameSheex04 & $FFFF) }
  [1057] = { offset = (FrameSheex05 & $FFFF) }
  [1058] = { offset = (FrameSheex06 & $FFFF) }
  [1059] = { offset = (FrameSheex07 & $FFFF) }
  [1060] = { offset = (FrameSheex08 & $FFFF) }
  [1061] = { offset = (FrameSheex09 & $FFFF) }
  [1062] = { offset = (FrameSheex0A & $FFFF) }
  [1063] = { offset = (FrameSheex0B & $FFFF) }
  [1064] = { offset = (FrameSheex0C & $FFFF) }

  [1065] = { offset = (FrameFlammieHead0 & $FFFF) }
  [1066] = { offset = (FrameFlammieHead1 & $FFFF) }

  [1067] = { offset = (FrameEmpireSoldier00 & $FFFF) }
  [1068] = { offset = (FrameEmpireSoldier01 & $FFFF) }
  [1069] = { offset = (FrameEmpireSoldier02 & $FFFF) }
  [1070] = { offset = (FrameEmpireSoldier03 & $FFFF) }
  [1071] = { offset = (FrameEmpireSoldier04 & $FFFF) }
  [1072] = { offset = (FrameEmpireSoldier05 & $FFFF) }
  [1073] = { offset = (FrameEmpireSoldier06 & $FFFF) }
  [1074] = { offset = (FrameEmpireSoldier07 & $FFFF) }
  [1075] = { offset = (FrameEmpireSoldier08 & $FFFF) }
  [1076] = { offset = (FrameEmpireSoldier09 & $FFFF) }

  [1077] = { offset = (FrameArmoredGuard00 & $FFFF) }
  [1078] = { offset = (FrameArmoredGuard01 & $FFFF) }
  [1079] = { offset = (FrameArmoredGuard02 & $FFFF) }
  [1080] = { offset = (FrameArmoredGuard03 & $FFFF) }
  [1081] = { offset = (FrameArmoredGuard04 & $FFFF) }
  [1082] = { offset = (FrameArmoredGuard05 & $FFFF) }
  [1083] = { offset = (FrameArmoredGuard06 & $FFFF) }
  [1084] = { offset = (FrameArmoredGuard07 & $FFFF) }
  [1085] = { offset = (FrameArmoredGuard08 & $FFFF) }
  [1086] = { offset = (FrameArmoredGuard09 & $FFFF) }

  [1087] = { offset = (FrameMeria00 & $FFFF) }
  [1088] = { offset = (FrameMeria01 & $FFFF) }
  [1089] = { offset = (FrameMeria02 & $FFFF) }
  [1090] = { offset = (FrameMeria03 & $FFFF) }
  [1091] = { offset = (FrameMeria04 & $FFFF) }
  [1092] = { offset = (FrameMeria05 & $FFFF) }
  [1093] = { offset = (FrameMeria06 & $FFFF) }
  [1094] = { offset = (FrameMeria07 & $FFFF) }
  [1095] = { offset = (FrameMeria08 & $FFFF) }
  [1096] = { offset = (FrameMeria09 & $FFFF) }

  [1097] = { offset = (FrameMorie00 & $FFFF) }
  [1098] = { offset = (FrameMorie01 & $FFFF) }
  [1099] = { offset = (FrameMorie02 & $FFFF) }
  [1100] = { offset = (FrameMorie03 & $FFFF) }
  [1101] = { offset = (FrameMorie04 & $FFFF) }
  [1102] = { offset = (FrameMorie05 & $FFFF) }
  [1103] = { offset = (FrameMorie06 & $FFFF) }
  [1104] = { offset = (FrameMorie07 & $FFFF) }
  [1105] = { offset = (FrameMorie08 & $FFFF) }
  [1106] = { offset = (FrameMorie09 & $FFFF) }

  [1107] = { offset = (FrameElineeFrontFacing & $FFFF) }
  [1108] = { offset = (FrameElineeBackFacing & $FFFF) }
  [1109] = { offset = (FrameElineeSideFacing & $FFFF) }
  [1110] = { offset = (FrameElineeArmsRaised & $FFFF) }
  [1111] = { offset = (FrameElineeHandRaised & $FFFF) }
  [1112] = { offset = (FrameElinee05 & $FFFF) }
  [1113] = { offset = (FrameElinee06 & $FFFF) }

  [1114] = { offset = (FrameGoldCityResident00 & $FFFF) }
  [1115] = { offset = (FrameGoldCityResident01 & $FFFF) }
  [1116] = { offset = (FrameGoldCityResident02 & $FFFF) }
  [1117] = { offset = (FrameGoldCityResident03 & $FFFF) }
  [1118] = { offset = (FrameGoldCityResident04 & $FFFF) }
  [1119] = { offset = (FrameGoldCityResident05 & $FFFF) }
  [1120] = { offset = (FrameGoldCityResident06 & $FFFF) }
  [1121] = { offset = (FrameGoldCityResident07 & $FFFF) }

  [1122] = { offset = (FrameVillageElder00 & $FFFF) }
  [1123] = { offset = (FrameVillageElder01 & $FFFF) }
  [1124] = { offset = (FrameVillageElder02 & $FFFF) }
  [1125] = { offset = (FrameVillageElder03 & $FFFF) }
  [1126] = { offset = (FrameVillageElder04 & $FFFF) }
  [1127] = { offset = (FrameVillageElder05 & $FFFF) }
  [1128] = { offset = (FrameVillageElder06 & $FFFF) }
  [1129] = { offset = (FrameVillageElder07 & $FFFF) }

  [1130] = { offset = (FrameKing00 & $FFFF) }
  [1131] = { offset = (FrameKing01 & $FFFF) }
  [1132] = { offset = (FrameKing02 & $FFFF) }
  [1133] = { offset = (FrameKing03 & $FFFF) }
  [1134] = { offset = (FrameKing04 & $FFFF) }
  [1135] = { offset = (FrameKing05 & $FFFF) }
  [1136] = { offset = (FrameKing06 & $FFFF) }
  [1137] = { offset = (FrameKing07 & $FFFF) }
  [1138] = { offset = (FrameKing08 & $FFFF) }
  [1139] = { offset = (FrameKing09 & $FFFF) }

  [1140] = { offset = (FrameThanatos00 & $FFFF) }
  [1141] = { offset = (FrameThanatos01 & $FFFF) }
  [1142] = { offset = (FrameThanatos02 & $FFFF) }
  [1143] = { offset = (FrameThanatos03 & $FFFF) }
  [1144] = { offset = (FrameThanatos04 & $FFFF) }
  [1145] = { offset = (FrameThanatos05 & $FFFF) }
  [1146] = { offset = (FrameThanatos06 & $FFFF) }
  [1147] = { offset = (FrameThanatos07 & $FFFF) }
  [1148] = { offset = (FrameThanatos08 & $FFFF) }
  [1149] = { offset = (FrameThanatos09 & $FFFF) }

  [1150] = { offset = (FrameElliottStandingDown & $FFFF) }
  [1151] = { offset = (FrameElliottStandingUp & $FFFF) }
  [1152] = { offset = (FrameElliott02 & $FFFF) }
  [1153] = { offset = (FrameElliott03 & $FFFF) }
  [1154] = { offset = (FrameElliott04 & $FFFF) }
  [1155] = { offset = (FrameElliottWalkingUp1 & $FFFF) }
  [1156] = { offset = (FrameElliottWalkingUp2 & $FFFF) }
  [1157] = { offset = (FrameElliott07 & $FFFF) }
  [1158] = { offset = (FrameElliott08 & $FFFF) }
  [1159] = { offset = (FrameElliott09 & $FFFF) }

  [1160] = { offset = (FrameTimothyStandingDown & $FFFF) }
  [1161] = { offset = (FrameTimothy01 & $FFFF) }
  [1162] = { offset = (FrameTimothyStandingSideSelector02 & $FFFF) }
  [1163] = { offset = (FrameTimothyWalkingDown1 & $FFFF) }
  [1164] = { offset = (FrameTimothyWalkingDown2 & $FFFF) }
  [1165] = { offset = (FrameTimothy05 & $FFFF) }
  [1166] = { offset = (FrameTimothy06 & $FFFF) }
  [1167] = { offset = (FrameTimothyWalkingSide1 & $FFFF) }
  [1168] = { offset = (FrameTimothyStandingSideSelector08 & $FFFF) }
  [1169] = { offset = (FrameTimothyWalkingSide2 & $FFFF) }

  [1170] = { offset = (FrameRebelSewerGuard00 & $FFFF) }
  [1171] = { offset = (FrameRebelSewerGuard01 & $FFFF) }
  [1172] = { offset = (FrameRebelSewerGuard02 & $FFFF) }
  [1173] = { offset = (FrameRebelSewerGuard03 & $FFFF) }
  [1174] = { offset = (FrameRebelSewerGuard04 & $FFFF) }
  [1175] = { offset = (FrameRebelSewerGuard05 & $FFFF) }
  [1176] = { offset = (FrameRebelSewerGuard06 & $FFFF) }
  [1177] = { offset = (FrameRebelSewerGuard07 & $FFFF) }

  [1178] = { offset = (FrameResistanceGirl00 & $FFFF) }
  [1179] = { offset = (FrameResistanceGirl01 & $FFFF) }
  [1180] = { offset = (FrameResistanceGirl02 & $FFFF) }
  [1181] = { offset = (FrameResistanceGirl03 & $FFFF) }
  [1182] = { offset = (FrameResistanceGirl04 & $FFFF) }
  [1183] = { offset = (FrameResistanceGirl05 & $FFFF) }
  [1184] = { offset = (FrameResistanceGirl06 & $FFFF) }
  [1185] = { offset = (FrameResistanceGirl07 & $FFFF) }

  [1186] = { offset = (FrameBlondeManStandingDown & $FFFF) }
  [1187] = { offset = (FrameBlondeManStandingUp & $FFFF) }
  [1188] = { offset = (FrameBlondeManStandingSide & $FFFF) }
  [1189] = { offset = (FrameBlondeManWalkDown1 & $FFFF) }
  [1190] = { offset = (FrameBlondeManWalkDown2 & $FFFF) }
  [1191] = { offset = (FrameBlondeManWalkDown3 & $FFFF) }
  [1192] = { offset = (FrameBlondeManWalkDown4 & $FFFF) }
  [1193] = { offset = (FrameBlondeManWalkUp1 & $FFFF) }
  [1194] = { offset = (FrameBlondeManWalkUp2 & $FFFF) }
  [1195] = { offset = (FrameBlondeManWalkUp3 & $FFFF) }
  [1196] = { offset = (FrameBlondeManWalkSide1 & $FFFF) }
  [1197] = { offset = (FrameBlondeManWalkSide2 & $FFFF) }
  [1198] = { offset = (FrameBlondeManWalkSide3 & $FFFF) }

  [1199] = { offset = (FrameWomanHatStandingDown & $FFFF) }
  [1200] = { offset = (FrameWomanHatWalkingUp1 & $FFFF) }
  [1201] = { offset = (FrameWomanHatStandingSide & $FFFF) }
  [1202] = { offset = (FrameWomanHatWalkingDown1 & $FFFF) }
  [1203] = { offset = (FrameWomanHatWalkingDown2 & $FFFF) }
  [1204] = { offset = (FrameWomanHatWalkingUp2 & $FFFF) }
  [1205] = { offset = (FrameWomanHatWalkingSide1 & $FFFF) }
  [1206] = { offset = (FrameWomanHatWalkingSide2 & $FFFF) }
  [1207] = { offset = (FrameWomanHatWalkingSide3 & $FFFF) }

  [1208] = { offset = (FrameWomanPonytailStandingDown & $FFFF) }
  [1209] = { offset = (FrameWomanPonytailStandingUp & $FFFF) }
  [1210] = { offset = (FrameWomanPonytailStandingSide & $FFFF) }
  [1211] = { offset = (FrameWomanPonytailWalkDown & $FFFF) }
  [1212] = { offset = (FrameWomanPonytailWalkUp & $FFFF) }
  [1213] = { offset = (FrameWomanPonytailWalkSide1 & $FFFF) }
  [1214] = { offset = (FrameWomanPonytailWalkSide2 & $FFFF) }
  [1215] = { offset = (FrameWomanPonytailWalkSide3 & $FFFF) }

  [1216] = { offset = (FrameRaccoonCapBoy00 & $FFFF) }
  [1217] = { offset = (FrameRaccoonCapBoy01 & $FFFF) }
  [1218] = { offset = (FrameRaccoonCapBoy02 & $FFFF) }
  [1219] = { offset = (FrameRaccoonCapBoy03 & $FFFF) }
  [1220] = { offset = (FrameRaccoonCapBoy04 & $FFFF) }
  [1221] = { offset = (FrameRaccoonCapBoy05 & $FFFF) }
  [1222] = { offset = (FrameRaccoonCapBoy06 & $FFFF) }
  [1223] = { offset = (FrameRaccoonCapBoy07 & $FFFF) }

  [1224] = { offset = (FrameYoungGirlWalkingDown1 & $FFFF) }
  [1225] = { offset = (FrameYoungGirlWalkingUp1 & $FFFF) }
  [1226] = { offset = (FrameYoungGirlStandingSide & $FFFF) }
  [1227] = { offset = (FrameYoungGirlWalkingDown2 & $FFFF) }
  [1228] = { offset = (FrameYoungGirlWalkingUp2 & $FFFF) }
  [1229] = { offset = (FrameYoungGirlWalkingSide1 & $FFFF) }
  [1230] = { offset = (FrameYoungGirlWalkingSide2 & $FFFF) }
  [1231] = { offset = (FrameYoungGirlWalkingSide3 & $FFFF) }

  [1232] = { offset = (FrameElderlyManStandingDown & $FFFF) }
  [1233] = { offset = (FrameElderlyManStandingUp & $FFFF) }
  [1234] = { offset = (FrameElderlyManStandingSide & $FFFF) }
  [1235] = { offset = (FrameElderlyManDownStep & $FFFF) }
  [1236] = { offset = (FrameElderlyManUpStep & $FFFF) }
  [1237] = { offset = (FrameElderlyManSideStep1 & $FFFF) }
  [1238] = { offset = (FrameElderlyManSideStep2 & $FFFF) }
  [1239] = { offset = (FrameElderlyManSideStep3 & $FFFF) }

  [1240] = { offset = (FrameGrandmotherStandingDown & $FFFF) }
  [1241] = { offset = (FrameGrandmotherStandingBack & $FFFF) }
  [1242] = { offset = (FrameGrandmotherStandingSide & $FFFF) }
  [1243] = { offset = (FrameGrandmotherWalkingFront & $FFFF) }
  [1244] = { offset = (FrameGrandmotherWalkingBack & $FFFF) }
  [1245] = { offset = (FrameGrandmotherWalkingSide1Selector05 & $FFFF) }
  [1246] = { offset = (FrameGrandmotherWalkingSide1Selector06 & $FFFF) }
  [1247] = { offset = (FrameGrandmotherWalkingSide2 & $FFFF) }

  [1248] = { offset = (FrameMara00 & $FFFF) }
  [1249] = { offset = (FrameMara01 & $FFFF) }
  [1250] = { offset = (FrameMara02 & $FFFF) }
  [1251] = { offset = (FrameMara03 & $FFFF) }
  [1252] = { offset = (FrameMara04 & $FFFF) }
  [1253] = { offset = (FrameMara05 & $FFFF) }
  [1254] = { offset = (FrameMara06 & $FFFF) }
  [1255] = { offset = (FrameMara07 & $FFFF) }
  [1256] = { offset = (FrameMara08 & $FFFF) }
  [1257] = { offset = (FrameMara09 & $FFFF) }
  [1258] = { offset = (FrameMara0A & $FFFF) }
  [1259] = { offset = (FrameMara0B & $FFFF) }
  [1260] = { offset = (FrameMara0C & $FFFF) }
  [1261] = { offset = (FrameMara0D & $FFFF) }
  [1262] = { offset = (FrameMara0E & $FFFF) }

  [1263] = { offset = (FrameFlyingDragon00 & $FFFF) }
  [1264] = { offset = (FrameFlyingDragon01 & $FFFF) }

  [1265] = { offset = (FrameFlammieBody0 & $FFFF) }
  [1266] = { offset = (FrameFlammieBody1 & $FFFF) }

  [1267] = { offset = (FrameCannonOperatorArmsIn & $FFFF) }
  [1268] = { offset = (FrameCannonOperatorArmsOut & $FFFF) }
  ; Animation $00 selects $02, $03, $02.
  [1269] = { offset = (FrameCannonOperator02 & $FFFF) }
  [1270] = { offset = (FrameCannonOperator03 & $FFFF) }

  [1271] = { offset = (FrameMerchantLeft & $FFFF) }
  [1272] = { offset = (FrameMerchantDown & $FFFF) }
  [1273] = { offset = (FrameMerchantRight & $FFFF) }
  [1274] = { offset = (FrameMerchantUp & $FFFF) }

  [1275] = { offset = (FrameSnowman00 & $FFFF) }
  [1276] = { offset = (FrameSnowman01 & $FFFF) }

  [1277] = { offset = (FrameSmallSnowman00 & $FFFF) }
  [1278] = { offset = (FrameSmallSnowman01 & $FFFF) }

  [1279] = { offset = (FrameActorED00 & $FFFF) }

  [1280] = { offset = (FrameActorEC00 & $FFFF) }

  ; Actor types $98, $F0, $F1, $F2 share this directory base.
  [1281] = { offset = (FrameActor9800 & $FFFF) }
  [1282] = { offset = (FrameActor9801 & $FFFF) }
  [1283] = { offset = (FrameActor9802 & $FFFF) }
  [1284] = { offset = (FrameActor9803 & $FFFF) }
  [1285] = { offset = (FrameActor9804 & $FFFF) }
  [1286] = { offset = (FrameActor9805 & $FFFF) }
  [1287] = { offset = (FrameActor9806 & $FFFF) }

  ; Actor types $88, $F3, $F4, $F5 share this directory base.
  [1288] = { offset = (FrameActor8800 & $FFFF) }
  [1289] = { offset = (FrameActor8801 & $FFFF) }
  [1290] = { offset = (FrameActor8802 & $FFFF) }
  [1291] = { offset = (FrameActor8803 & $FFFF) }
  [1292] = { offset = (FrameActor8804 & $FFFF) }
  [1293] = { offset = (FrameActor8805 & $FFFF) }

  [1294] = { offset = (FrameActorDB00 & $FFFF) }
  [1295] = { offset = (FrameActorDB01 & $FFFF) }
  [1296] = { offset = (FrameActorDB02 & $FFFF) }
  [1297] = { offset = (FrameActorDB03 & $FFFF) }
  [1298] = { offset = (FrameActorDB04 & $FFFF) }
  [1299] = { offset = (FrameActorDB05 & $FFFF) }
  [1300] = { offset = (FrameActorDB06 & $FFFF) }
  [1301] = { offset = (FrameActorDB07 & $FFFF) }

  [1302] = { offset = (FrameManaSeed00 & $FFFF) }
  [1303] = { offset = (FrameManaSeed01 & $FFFF) }
  [1304] = { offset = (FrameManaSeed02 & $FFFF) }
  [1305] = { offset = (FrameManaSeed03 & $FFFF) }
  [1306] = { offset = (FrameManaSeed04 & $FFFF) }

  [1307] = { offset = (FrameJumpFrogEyesOpen & $FFFF) }
  [1308] = { offset = (FrameJumpFrogEyesClosed & $FFFF) }
  ; Animation $03 selects $06, $02, $03, $04, $05, $04, $05, $04, $06.
  [1309] = { offset = (FrameJumpFrog02 & $FFFF) }
  [1310] = { offset = (FrameJumpFrog03 & $FFFF) }
  [1311] = { offset = (FrameJumpFrog04 & $FFFF) }
  [1312] = { offset = (FrameJumpFrog05 & $FFFF) }
  [1313] = { offset = (FrameJumpFrog06 & $FFFF) }

  [1314] = { offset = (FrameMandalaMemoryOrb00 & $FFFF) }

  [1315] = { offset = (FrameChestClosed & $FFFF) }
  [1316] = { offset = (FrameChestOpen & $FFFF) }

  [1317] = { offset = (FrameMatangoInhabitant00 & $FFFF) }
  [1318] = { offset = (FrameMatangoInhabitant01 & $FFFF) }
  [1319] = { offset = (FrameMatangoInhabitant02 & $FFFF) }
  [1320] = { offset = (FrameMatangoInhabitant03 & $FFFF) }
  [1321] = { offset = (FrameMatangoInhabitant04 & $FFFF) }
  [1322] = { offset = (FrameMatangoInhabitant05 & $FFFF) }
  [1323] = { offset = (FrameMatangoInhabitant06 & $FFFF) }

  [1324] = { offset = (FrameKingTruffle00 & $FFFF) }
  [1325] = { offset = (FrameKingTruffle01 & $FFFF) }
  [1326] = { offset = (FrameKingTruffle02 & $FFFF) }
  [1327] = { offset = (FrameKingTruffle03 & $FFFF) }
  [1328] = { offset = (FrameKingTruffle04 & $FFFF) }
  [1329] = { offset = (FrameKingTruffle05 & $FFFF) }
  [1330] = { offset = (FrameKingTruffle06 & $FFFF) }

  [1331] = { offset = (FrameStove00 & $FFFF) }
  [1332] = { offset = (FrameStove01 & $FFFF) }

  [1333] = { offset = (FrameActorD000 & $FFFF) }
  [1334] = { offset = (FrameSharedParty & $FFFF) }

  [1335] = { offset = (FrameActorBE00 & $FFFF) }
  [1336] = { offset = (FrameActorBE01 & $FFFF) }
  [1337] = { offset = (FrameActorBE02 & $FFFF) }
  [1338] = { offset = (FrameActorBE03 & $FFFF) }
  [1339] = { offset = (FrameActorBE04 & $FFFF) }
  [1340] = { offset = (FrameActorBE05 & $FFFF) }
endDataStructs

dataStruct FrameRandi00: ActorBodyFrame, {
  header = $42,
  tile_words = [$C007],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi01: ActorBodyFrame, {
  header = $42,
  tile_words = [$C087],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi02: ActorBodyFrame, {
  header = $42,
  tile_words = [$C107],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi03: ActorBodyFrame, {
  header = $43,
  tile_words = [$C185, $C1F1, $01E0, $BFF2],
  block_offsets = [
    { packed_y = $F1, packed_x = $76 }, { packed_y = $01, packed_x = $76 },
    { packed_y = $01, packed_x = $06 }
  ],
  collision_bytes = [$10, $63]
}

dataStruct FrameRandi04: ActorBodyFrame, {
  header = $43,
  tile_words = [$C214, $3FF0, $0280, $3FF0, $C261, $C291],
  block_offsets = [
    { packed_y = $EE, packed_x = $77 }, { packed_y = $F6, packed_x = $07 },
    { packed_y = $7E, packed_x = $77 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandi05: ActorBodyFrame, {
  header = $42,
  tile_words = [$C2B7],
  block_offsets = [{ packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $76 }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandi06: ActorBodyFrame, {
  header = $43,
  tile_words = [$C335, $C3A1, $0390, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $77 }, { packed_y = $7E, packed_x = $77 },
    { packed_y = $7E, packed_x = $07 }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FrameRandi07: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $3430, $0F30, $3450, $3440, $3FF0, $3460, $3FF0, $0F40, $0400,
    $0F60, $33E0, $0410, $3FF0, $33F0, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FrameRandi08: ActorBodyFrame, {
  header = $42,
  tile_words = [$C447],
  block_offsets = [{ packed_y = $EF, packed_x = $7A }, { packed_y = $7F, packed_x = $78 }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandi09: ActorBodyFrame, {
  header = $42,
  tile_words = [$C4C7],
  block_offsets = [{ packed_y = $EF, packed_x = $7A }, { packed_y = $7F, packed_x = $78 }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandi0A: ActorBodyFrame, {
  header = $43,
  tile_words = [$C545, $C5B1, $05A0, $3FF0, $05D0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7B }, { packed_y = $00, packed_x = $75 },
    { packed_y = $00, packed_x = $05 }
  ],
  collision_bytes = [$10, $63]
}

dataStruct FrameRandi0B: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $05E0, $C601, $05F0, $3FF0, $0620, $3FF0, $C633],
  block_offsets = [
    { packed_y = $F2, packed_x = $71 }, { packed_y = $F2, packed_x = $01 },
    { packed_y = $02, packed_x = $79 }
  ],
  collision_bytes = [$10, $42]
}
FrameRandi0BCollision = (FrameRandi0B.collision_bytes[0])

dataStruct FrameRandi0C: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0670, $C691, $0680, $3FF0, $06B0, $3FF0, $C6C3],
  block_offsets = [
    { packed_y = $EB, packed_x = $70 }, { packed_y = $EB, packed_x = $00 },
    { packed_y = $7B, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi0D: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $0700, $BFF1, $C711, $3FF0, $0730, $C761, $C741, $C781],
  block_offsets = [
    { packed_y = $EB, packed_x = $71 }, { packed_y = $EB, packed_x = $01 },
    { packed_y = $7B, packed_x = $71 }, { packed_y = $7B, packed_x = $01 }
  ],
  collision_bytes = [$02, $33]
}

dataStruct FrameRandi0E: ActorBodyFrame, {
  header = $42,
  tile_words = [$C447],
  block_offsets = [
    { packed_y = $F2, packed_x = $7C }, { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$01, $42]
}
FrameRandi0ECollision = (FrameRandi0E.collision_bytes[0])

dataStruct FrameRandi0F: ActorBodyFrame, {
  header = $42,
  tile_words = [$C4C7],
  block_offsets = [
    { packed_y = $F2, packed_x = $79 }, { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$10, $42]
}
FrameRandi0FCollision = (FrameRandi0F.collision_bytes[0])

dataStruct FrameRandi10: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $07D0, $C7B1, $C7E1, $3FF0, $0800, $3FF0, $0830, $C811, $C841],
  block_offsets = [
    { packed_y = $ED, packed_x = $6D }, { packed_y = $ED, packed_x = $7D },
    { packed_y = $7D, packed_x = $6D }, { packed_y = $7D, packed_x = $7D }
  ],
  collision_bytes = [$00, $33]
}
FrameRandi10Collision = (FrameRandi10.collision_bytes[0])

dataStruct FrameRandi11: ActorBodyFrame, {
  header = $03,
  tile_words = [$FB01, $FB31, $3B20, $3FF0, $3B50, $3FF0, $FB61, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $6E }, { packed_y = $F6, packed_x = $7E },
    { packed_y = $86, packed_x = $76 }
  ]
}

dataStruct FrameRandi12: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $3B80, $3FF0, $3BB0, $FB91, $F121, $D181, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $6F }, { packed_y = $F6, packed_x = $7F },
    { packed_y = $86, packed_x = $77 }
  ]
}

dataStruct FrameRandi13: ActorBodyFrame, {
  header = $03,
  tile_words = [$FA81, $FAB1, $3AA0, $3FF0, $3AD0, $3FF0, $FAE1, $BFF1],
  block_offsets = [
    { packed_y = $F8, packed_x = $74 }, { packed_y = $F8, packed_x = $04 },
    { packed_y = $88, packed_x = $74 }
  ]
}

dataStruct FrameRandi14: ActorBodyFrame, {
  header = $42,
  tile_words = [$FCB2, $3C00, $FC73],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi15: ActorBodyFrame, {
  header = $42,
  tile_words = [$FCB2, $FC04],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi16: ActorBodyFrame, {
  header = $42,
  tile_words = [$C443, $FF11, $FEF1],
  block_offsets = [{ packed_y = $EF, packed_x = $7A }, { packed_y = $7F, packed_x = $78 }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandi17: ActorBodyFrame, {
  header = $42,
  tile_words = [$C4C3, $FED1, $FEB1],
  block_offsets = [{ packed_y = $EF, packed_x = $7A }, { packed_y = $7F, packed_x = $79 }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandi18: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D063],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $F0, packed_x = $03 },
    { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi19: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D0A3],
  block_offsets = [
    { packed_y = $F2, packed_x = $74 }, { packed_y = $F2, packed_x = $04 },
    { packed_y = $02, packed_x = $7C }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FrameRandi1A: ActorBodyFrame, {
  header = $42,
  tile_words = [$D0E7],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi1B: ActorBodyFrame, {
  header = $42,
  tile_words = [$D0E3, $D163],
  block_offsets = [{ packed_y = $EE, packed_x = $79 }, { packed_y = $7E, packed_x = $78 }],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi1C: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1A7],
  block_offsets = [{ packed_y = $F0, packed_x = $7B }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$01, $42]
}

dataStruct FrameRandi1D: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1A3, $3FF0, $1220, $3FF0, $1240, $1230, $3FF0, $D251],
  block_offsets = [
    { packed_y = $F0, packed_x = $7C }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FrameRandi1E: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $D001, $1290, $1040, $1020, $3FF0, $1050, $3FF0, $D2C1, $3FF0, $1080, $12E0, $3FF0, $1090,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $F0, packed_x = $03 },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi1F: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $D001, $1290, $1040, $1020, $3FF0, $1050, $3FF0, $D2C1, $3FF0, $10C0, $12E0, $3FF0, $10D0,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $EE, packed_x = $04 },
    { packed_y = $7E, packed_x = $74 }, { packed_y = $7E, packed_x = $04 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi20: ActorBodyFrame, {
  header = $42,
  tile_words = [$D0E1, $D2F3, $D141],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi21: ActorBodyFrame, {
  header = $42,
  tile_words = [$D0E1, $D2F1, $D331, $D181],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi22: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1A3, $D271, $D201],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi23: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1A3, $3FF0, $1270, $3FF0, $1240, $1280, $3FF0, $D251],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $6E },
    { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi24: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $12B0, $3FF0, $13A0, $12E0, $D081],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $F0, packed_x = $03 },
    { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi25: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $12B0, $3FF0, $13A0, $12E0, $D0C1],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $EE, packed_x = $04 },
    { packed_y = $7E, packed_x = $7C }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi26: ActorBodyFrame, {
  header = $42,
  tile_words = [$D0E1, $12F0, $1370, $1310, $1380, $D141],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi27: ActorBodyFrame, {
  header = $42,
  tile_words = [$D0E1, $12F0, $1370, $1330, $1380, $D181],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi28: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1A3, $D351, $D201],
  block_offsets = [
    { packed_y = $F0, packed_x = $7B }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi29: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1A3, $3FF0, $1350, $3FF0, $1240, $1360, $3FF0, $D251],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $6E },
    { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi2A: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $D1A1, $3FF0, $1A40, $3FF0, $1A60, $1A50, $11D0, $1A70, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandi2B: ActorBodyFrame, {
  header = $42,
  tile_words = [$DDC7],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $7A }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi2C: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $D0E1, $3FF0, $1FD0, $3FF0, $24C0, $1FE0, $24B0, $24D0, $3FF0],
  block_offsets = [
    { packed_y = $EE, packed_x = $7E }, { packed_y = $7E, packed_x = $70 },
    { packed_y = $7E, packed_x = $00 }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FrameRandi2D: ActorBodyFrame, {
  header = $42,
  tile_words = [$E4E4, $E9A1, $3FF0],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $78 }],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi2E: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $E923, $E971, $2960, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandi2F: ActorBodyFrame, {
  header = $43,
  tile_words = [$29C0, $1010, $D031, $1020, $3FF0, $29D0, $3FF0, $E9E1, $3FF0, $2A00],
  block_offsets = [
    { packed_y = $F0, packed_x = $6D }, { packed_y = $F0, packed_x = $7D },
    { packed_y = $80, packed_x = $75 }
  ],
  collision_bytes = [$08, $42]
}

dataStruct FrameRandi30: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $FCE1, $3FF0, $3D00, $3FF0, $3D30, $FD11, $3D40, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7F }, { packed_y = $00, packed_x = $6F },
    { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi31: ActorBodyFrame, {
  header = $42,
  tile_words = [$C101, $FD55],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi32: ActorBodyFrame, {
  header = $42,
  tile_words = [$FDB5, $FD91],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi33: ActorBodyFrame, {
  header = $42,
  tile_words = [$FE31, $FE71, $FE51, $FE91],
  block_offsets = [{ packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }],
  collision_bytes = [$20, $38]
}

dataStruct FrameRandi34: ActorBodyFrame, {
  header = $03,
  tile_words = [$BFF1, $C101, $F321, $3FF0, $3360, $F341, $F371],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $80, packed_x = $72 },
    { packed_y = $80, packed_x = $02 }
  ]
}

dataStruct FrameRandi35: ActorBodyFrame, {
  header = $42,
  tile_words = [$EFB3, $34B0, $3FF0, $34C0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$81, $52]
}

dataStruct FrameRandi36: ActorBodyFrame, {
  header = $42,
  tile_words = [$EFB3, $34D0, $3FF0, $34E0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$81, $52]
}

dataStruct FrameRandi37: ActorBodyFrame, {
  header = $42,
  tile_words = [$EFB3, $34F0, $3FF0, $3500, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $01 }
  ],
  collision_bytes = [$81, $52]
}

dataStruct FrameRandi3A: ActorBodyFrame, {
  header = $22,
  tile_words = [$C003, $F2E3],
  block_offsets = [
    { packed_y = $F5, packed_x = $79 }, { packed_y = $05, packed_x = $79 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FrameRandi3B: ActorBodyFrame, {
  header = $22,
  tile_words = [$C083, $F2A3],
  block_offsets = [{ packed_y = $F5, packed_x = $77 }, { packed_y = $05, packed_x = $77 }],
  collision_bytes = [$10, $32]
}

dataStruct FrameRandi3C: ActorBodyFrame, {
  header = $23,
  tile_words = [$C103, $3FF0, $3240, $3FF0, $3270, $F251, $F281],
  block_offsets = [
    { packed_y = $F5, packed_x = $72 }, { packed_y = $05, packed_x = $6A },
    { packed_y = $05, packed_x = $7A }
  ],
  collision_bytes = [$1F, $32]
}

dataStruct FrameRandi3D: ActorBodyFrame, {
  header = $03,
  tile_words = [$BFF1, $FCE1, $3FF0, $3D00, $3FF0, $3D30, $FD11, $3D40, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

; Collision decoding continues into the first two bytes of FrameRandi3F.
dataStruct FrameRandi3E: ActorBodyFrameBorrowedCollision, {
  header = $42,
  tile_offsets = [$B5, $FD, $91, $FD],
  block_offsets = [$F0, $77, $80, $79]
}

dataStruct FrameRandi3F: ActorBodyFrame, {
  header = $02,
  tile_words = [$FFB1, $FF71, $FFD1, $FF91],
  block_offsets = [{ packed_y = $80, packed_x = $6B }, { packed_y = $80, packed_x = $7B }]
}

dataStruct FrameRandi40: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0000, $2A10, $2A50, $0010, $3FF0, $2E90, $0EC0, $3FF0, $EA22, $3FF0, $EA22
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$00, $42]
}
FrameRandi40Collision = (FrameRandi40.collision_bytes[0])

dataStruct FrameRandi41: ActorBodyFrame, {
  header = $03,
  tile_words = [$BFF2, $3400, $C421, $F411, $C3C3],
  block_offsets = [
    { packed_y = $F0, packed_x = $6D }, { packed_y = $F0, packed_x = $7D },
    { packed_y = $80, packed_x = $75 }
  ]
}

dataStruct FrameRandi42: ActorBodyFrame, {
  header = $42,
  tile_words = [$DF65, $D081],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FrameRandi43: ActorBodyFrame, {
  header = $42,
  tile_words = [$F5D5, $D141],
  block_offsets = [{ packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $52]
}

dataStruct FrameRandi44: ActorBodyFrame, {
  header = $42,
  tile_words = [$F575, $D201],
  block_offsets = [
    { packed_y = $F0, packed_x = $7C }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$01, $52]
}

dataStruct FrameRandi45: ActorBodyFrame, {
  header = $23,
  tile_words = [$E005, $E081, $E061, $20A0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $03 }, { packed_y = $00, packed_x = $77 },
    { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandi46: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0B1, $BFF1, $E0D3, $E121, $2110, $3FF0, $2140, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FrameRandi47: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0B1, $BFF1, $20D0, $3FF0, $E0F1, $E121, $2150, $3FF0, $2160, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FrameRandi48: ActorBodyFrame, {
  header = $22,
  tile_words = [$E177],
  block_offsets = [{ packed_y = $F2, packed_x = $7A }, { packed_y = $02, packed_x = $7A }],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi49: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E1F1, $BFF1, $2210, $3FF0, $E221, $3FF0, $2250, $2240, $3FF0, $2260, $3FF0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $73 }, { packed_y = $F1, packed_x = $03 },
    { packed_y = $01, packed_x = $73 }, { packed_y = $01, packed_x = $03 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi4A: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E1F1, $BFF1, $2210, $3FF0, $2220, $2270, $E291, $2240, $3FF0, $2260, $3FF0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $73 }, { packed_y = $F1, packed_x = $03 },
    { packed_y = $01, packed_x = $73 }, { packed_y = $01, packed_x = $03 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandi4B: ActorBodyFrame, {
  header = $22,
  tile_words = [$E2C7],
  block_offsets = [{ packed_y = $EE, packed_x = $75 }, { packed_y = $7E, packed_x = $75 }],
  collision_bytes = [$F8, $33]
}

dataStruct FrameRandi4C: ActorBodyFrame, {
  header = $22,
  tile_words = [$E347],
  block_offsets = [
    { packed_y = $EE, packed_x = $79 }, { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FrameRandi4D: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2490, $3FF0, $23C0, $24A0, $3FF0, $2370, $23E0, $E383],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $EE, packed_x = $02 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FrameRandi4E: ActorBodyFrame, {
  header = $22,
  tile_words = [$BFF1, $F651, $F631, $F671],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $00 }
  ],
  collision_bytes = [$00, $24]
}

dataStruct FrameRandi4F: ActorBodyFrame, {
  header = $22,
  tile_words = [$F691, $F6D1, $F6B1, $F6F1],
  block_offsets = [
    { packed_y = $F6, packed_x = $70 }, { packed_y = $F6, packed_x = $00 }
  ],
  collision_bytes = [$00, $24]
}

dataStruct FrameRandi50: ActorBodyFrame, {
  header = $22,
  tile_words = [$F711, $F751, $F731, $F771],
  block_offsets = [
    { packed_y = $F5, packed_x = $70 }, { packed_y = $F5, packed_x = $00 }
  ],
  collision_bytes = [$00, $24]
}

dataStruct FrameRandi51: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3790, $3FF0, $37A0, $3FF0, $3790, $3FF0, $37A0, $3FF0, $37B0, $BFF2, $37B0, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi52: ActorBodyFrame, {
  header = $22,
  tile_words = [$F7C5, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi53: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3820, $3FF0, $3830, $3FF0, $3820, $3FF0, $3830, $3FF0, $3840, $BFF2, $3840, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi54: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3850, $BFF2, $3850, $3FF0, $3860, $3FF0, $3870, $3FF0, $3860, $3FF0, $3870
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi55: ActorBodyFrame, {
  header = $22,
  tile_words = [$BFF1, $F885],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $80, packed_x = $7A }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi56: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $38E0, $BFF2, $38E0, $3FF0, $38F0, $3FF0, $3900, $3FF0, $38F0, $3FF0, $3900
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi57: ActorBodyFrame, {
  header = $23,
  tile_words = [$C101, $F911, $CF91, $0FD0, $3FF0, $CFB1, $3FF0, $0FE0],
  block_offsets = [
    { packed_y = $F3, packed_x = $73 }, { packed_y = $FB, packed_x = $03 },
    { packed_y = $83, packed_x = $73 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FrameRandi58: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $0000, $F971, $0010, $3FF0, $3990, $3FF0, $39A0, $0F50, $F9C1],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $00 },
    { packed_y = $84, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi59: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $F9E1, $FA11, $3A00, $3FF0, $3A30, $3FF0, $3A40, $3480, $3FF0, $3490, $3A60, $3FF0, $34A0,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6B }, { packed_y = $F0, packed_x = $7B },
    { packed_y = $80, packed_x = $6B }, { packed_y = $80, packed_x = $7B }
  ],
  collision_bytes = [$0F, $42]
}

dataStruct FrameRandi5A: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $11A0, $DA81, $11B0, $3FF0, $1AA0, $BFF1, $1AB0, $BFF1, $DAC2, $3FF0],
  block_offsets = [
    { packed_y = $F2, packed_x = $77 }, { packed_y = $F2, packed_x = $07 },
    { packed_y = $02, packed_x = $71 }, { packed_y = $02, packed_x = $01 }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FrameRandi5B: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $DB03, $1B60, $3FF0, $DB41, $DB71],
  block_offsets = [
    { packed_y = $F0, packed_x = $7E }, { packed_y = $F8, packed_x = $0E },
    { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$04, $24]
}

dataStruct FrameRandi5C: ActorBodyFrame, {
  header = $23,
  tile_words = [$DC91, $DCC1, $1CB0, $3FF0, $1CE0, $3FF0, $DCF1, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $76 }, { packed_y = $F6, packed_x = $06 },
    { packed_y = $06, packed_x = $7E }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FrameRandi5D: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $1D10, $3FF0, $1D40, $DD21, $DD51, $3FF0, $1D70, $3FF0, $1DA0, $DD81, $BFF1
  ],
  block_offsets = [
    { packed_y = $F9, packed_x = $75 }, { packed_y = $F9, packed_x = $05 },
    { packed_y = $89, packed_x = $75 }, { packed_y = $89, packed_x = $05 }
  ],
  collision_bytes = [$31, $42]
}

dataStruct FrameRandi5E: ActorBodyFrame, {
  header = $23,
  tile_words = [$DB93, $1DB0, $3FF0, $1BF0, $3FF0, $DBD1, $3FF0, $1C00],
  block_offsets = [
    { packed_y = $EB, packed_x = $71 }, { packed_y = $F3, packed_x = $01 },
    { packed_y = $7B, packed_x = $71 }
  ],
  collision_bytes = [$88, $33]
}

dataStruct FrameRandi5F: ActorBodyFrame, {
  header = $23,
  tile_words = [$1C10, $3FF0, $1C40, $3FF0, $DC21, $DC52, $3FF0, $1C80, $3FF0],
  block_offsets = [
    { packed_y = $EB, packed_x = $78 }, { packed_y = $F3, packed_x = $68 },
    { packed_y = $FB, packed_x = $78 }
  ],
  collision_bytes = [$EE, $42]
}

dataStruct FrameRandi60: ActorBodyFrame, {
  header = $22,
  tile_words = [$DDC7],
  block_offsets = [
    { packed_y = $F0, packed_x = $7E }, { packed_y = $80, packed_x = $03 }
  ],
  collision_bytes = [$02, $42]
}

dataStruct FrameRandi61: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $1EB0, $3FF0, $1EE0, $DEC1, $DEF1, $3FF0, $1F10, $3FF0, $1F40, $DF21, $1F50, $3FF0
  ],
  block_offsets = [
    { packed_y = $F6, packed_x = $71 }, { packed_y = $F6, packed_x = $01 },
    { packed_y = $86, packed_x = $71 }, { packed_y = $86, packed_x = $01 }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FrameRandi62: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $DE42, $3FF0, $1E90, $3FF0, $DE71, $3FF0, $1EA0],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $F6, packed_x = $02 },
    { packed_y = $FE, packed_x = $72 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FrameRandi63: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $3F30, $F971, $3F40, $3FF0, $3990, $3FF0, $F9A3],
  block_offsets = [
    { packed_y = $F3, packed_x = $70 }, { packed_y = $F3, packed_x = $00 },
    { packed_y = $83, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi64: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $C101, $F021, $3F60, $3FF0, $F001, $3BC0, $3F50],
  block_offsets = [
    { packed_y = $E9, packed_x = $77 }, { packed_y = $F9, packed_x = $F3 },
    { packed_y = $F9, packed_x = $83 }
  ],
  collision_bytes = [$01, $24]
}

dataStruct FrameRandi65: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $F9E1, $FA11, $3A00, $3FF0, $3A30, $3FF0, $FA41, $3FF0, $3A70, $3A60, $3FF0, $3470, $3FF0
  ],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $FE, packed_x = $70 }, { packed_y = $FE, packed_x = $00 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandi66: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $3930, $3FF0, $C101, $F911, $F951, $BFF2, $3940, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $E8 }, { packed_y = $F0, packed_x = $F8 },
    { packed_y = $80, packed_x = $EC }, { packed_y = $80, packed_x = $FC }
  ],
  collision_bytes = [$0E, $24]
}

dataStruct FrameRandi67: ActorBodyFrame, {
  header = $02,
  tile_words = [$DF65, $D081],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $7B }
  ]
}

dataStruct FrameRandi68: ActorBodyFrame, {
  header = $02,
  tile_words = [$F5D5, $D141],
  block_offsets = [{ packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }]
}

dataStruct FrameRandi69: ActorBodyFrame, {
  header = $02,
  tile_words = [$F575, $D201],
  block_offsets = [
    { packed_y = $F0, packed_x = $7C }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandi6A: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1A1, $CDB1, $3FF0, $0DD0, $3FF0, $1200, $0DE0, $3FF0, $D251],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi77: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $11A0, $3FF0, $0DF0, $11B0, $3FF0, $CE01, $3FF0, $0E20, $3FF0, $1200, $CE31, $D251
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi78: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $11A0, $3FF0, $0860, $11B0, $3FF0, $CE61, $3FF0, $0E80, $3FF0, $1240, $CE91, $D251
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6D }, { packed_y = $F0, packed_x = $7D },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi79: ActorBodyFrame, {
  header = $42,
  tile_words = [$CC75, $D0C1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi7A: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0CF0, $CD11, $0D00, $3FF0, $0D30, $3FF0, $CD41, $3FF0, $10C0, $0D60, $3FF0, $10D0,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi7B: ActorBodyFrame, {
  header = $42,
  tile_words = [$CCF1, $CD73, $D0C1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi7C: ActorBodyFrame, {
  header = $42,
  tile_words = [$0CD0, $CB74, $D141],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi7D: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0CD0, $CBC1, $0CE0, $3FF0, $0BE0, $3FF0, $09F0, $0BB0, $D141],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi7E: ActorBodyFrame, {
  header = $42,
  tile_words = [$CC06, $0EB0],
  block_offsets = [{ packed_y = $EE, packed_x = $77 }, { packed_y = $7E, packed_x = $77 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi7F: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $C101, $3FF0, $3100, $3FF0, $30C0, $3110, $30F0, $F0D1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $70 },
    { packed_y = $80, packed_x = $00 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi80: ActorBodyFrame, {
  header = $23,
  tile_words = [$F041, $F071, $3060, $3FF0, $3090, $3FF0, $F0A1, $BFF1],
  block_offsets = [
    { packed_y = $FC, packed_x = $74 }, { packed_y = $FC, packed_x = $04 },
    { packed_y = $8C, packed_x = $74 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FrameRandi81: ActorBodyFrame, {
  header = $23,
  tile_words = [$C101, $F101, $30F0, $3FF0, $30E0, $3FF0, $F0C1, $BFF1],
  block_offsets = [
    { packed_y = $EE, packed_x = $FA }, { packed_y = $F6, packed_x = $EA },
    { packed_y = $FE, packed_x = $FA }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FrameRandi82: ActorBodyFrame, {
  header = $23,
  tile_words = [$F051, $F081, $3FF0, $3040, $3FF0, $3070, $F0A1, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $F4 }, { packed_y = $F0, packed_x = $84 },
    { packed_y = $80, packed_x = $FC }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FrameRandi83: ActorBodyFrame, {
  header = $23,
  tile_words = [$C001, $F161, $3FF0, $3180, $BFF2, $3180, $BFF1],
  block_offsets = [
    { packed_y = $F7, packed_x = $78 }, { packed_y = $87, packed_x = $70 },
    { packed_y = $87, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi84: ActorBodyFrame, {
  header = $23,
  tile_words = [$F193, $3FF0, $31D0, $BFF2, $31D0, $BFF1],
  block_offsets = [
    { packed_y = $F7, packed_x = $78 }, { packed_y = $87, packed_x = $70 },
    { packed_y = $87, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi85: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $31E0, $BFF2, $31E0, $3FF0, $31F0, $3FF0, $3200, $3FF0, $31F0,
    $3FF0, $3200
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $70 }, { packed_y = $F1, packed_x = $80 },
    { packed_y = $81, packed_x = $70 }, { packed_y = $81, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi86: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3210, $BFF2, $3210, $3FF0, $3220, $3FF0, $3230, $3FF0, $3220,
    $3FF0, $3230
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi87: ActorBodyFrame, {
  header = $23,
  tile_words = [$C001, $F161, $3FF0, $3180, $BFF2, $3180, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $70 },
    { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FrameRandi88: ActorBodyFrame, {
  header = $23,
  tile_words = [$F193, $3FF0, $31D0, $BFF2, $31D0, $BFF1],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $FE, packed_x = $70 },
    { packed_y = $FE, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FrameRandi89: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $31E0, $3FF0, $31F0, $3FF0, $31E0, $3FF0, $31F0, $3FF0, $3200, $BFF2, $3200, $BFF1
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $FF, packed_x = $70 }, { packed_y = $FF, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FrameRandi8A: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3210, $3FF0, $3220, $3FF0, $3210, $3FF0, $3220, $3FF0, $3230, $BFF2, $3230, $BFF1
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $70 }, { packed_y = $EC, packed_x = $80 },
    { packed_y = $FC, packed_x = $70 }, { packed_y = $FC, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FrameRandi8B: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0B1, $BFF1, $20D0, $2EA0, $E0F1, $E121, $2110, $2EB0, $2140, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$02, $33]
}

dataStruct FrameRandi8C: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E1F1, $BFF1, $2210, $3FF0, $2220, $EEC2, $2240, $3FF0, $2260, $3FF0],
  block_offsets = [
    { packed_y = $F2, packed_x = $72 }, { packed_y = $F2, packed_x = $02 },
    { packed_y = $02, packed_x = $72 }, { packed_y = $02, packed_x = $02 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandi8D: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2490, $3FF0, $23C0, $EEF1, $2370, $2F10, $E383],
  block_offsets = [
    { packed_y = $EE, packed_x = $73 }, { packed_y = $EE, packed_x = $03 },
    { packed_y = $7E, packed_x = $79 }
  ],
  collision_bytes = [$F1, $33]
}

dataStruct FrameRandi8E: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $11A0, $3FF0, $0860, $11B0, $3FF0, $09A0, $0870, $3FF0, $0880, $3FF0, $09B0, $C891,
    $C9C1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi8F: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $11A0, $3FF0, $08B0, $11B0, $3FF0, $09A0, $0870, $3FF0, $08C0, $3FF0, $1240, $08D0,
    $08A0, $D251
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi90: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $11A0, $3FF0, $08E0, $11B0, $3FF0, $09A0, $0870, $3FF0, $08F0, $3FF0, $1240, $08D0,
    $08A0, $D251
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi91: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $12B0, $3FF0, $13A0, $12E0, $D081],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi92: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $0970, $3FF0, $0960, $12E0, $D0C1],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi93: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $0980, $3FF0, $0990, $3FF0, $0960, $12E0, $D0C1],
  block_offsets = [
    { packed_y = $EE, packed_x = $71 }, { packed_y = $EE, packed_x = $01 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi94: ActorBodyFrame, {
  header = $42,
  tile_words = [$0940, $09E0, $C901, $C9F1, $D141],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi95: ActorBodyFrame, {
  header = $42,
  tile_words = [$0940, $09E0, $C921, $C9F1, $D181],
  block_offsets = [
    { packed_y = $F2, packed_x = $78 }, { packed_y = $02, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi96: ActorBodyFrame, {
  header = $42,
  tile_words = [$0940, $09E0, $0950, $0930, $C9F1, $D181],
  block_offsets = [
    { packed_y = $F2, packed_x = $77 }, { packed_y = $02, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandi97: ActorBodyFrame, {
  header = $22,
  tile_words = [$E537],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi98: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $EDB1, $3FF0, $2DD0, $3FF0, $2E00, $EDE1, $EE11],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandi99: ActorBodyFrame, {
  header = $22,
  tile_words = [$E827],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi9A: ActorBodyFrame, {
  header = $22,
  tile_words = [$BFF1, $EE35],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandi9B: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $17F0, $3FF0, $1820, $D801, $D831, $3FF0, $1850, $3FF0, $2120,
    $D861, $E131
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FrameRandi9C: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0B1, $BFF1, $20D0, $3FF0, $E0F1, $E121, $D881, $2140, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FrameRandi9D: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $20B0, $BFF1, $E0C1, $3FF0, $20F0, $3FF0, $2120, $2100, $18A0,
    $2130, $18B0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FrameRandi9E: ActorBodyFrame, {
  header = $22,
  tile_words = [$DF65, $D081],
  block_offsets = [{ packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $7A }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandi9F: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E922, $18C0, $3FF0, $18D0, $2960, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $72 }, { packed_y = $7F, packed_x = $72 },
    { packed_y = $7F, packed_x = $02 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiA0: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E923, $E971, $2960, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $72 }, { packed_y = $7F, packed_x = $72 },
    { packed_y = $7F, packed_x = $02 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiA1: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1EB0, $3FF0, $1970, $D951, $D983, $D181],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiA2: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $1970, $D951, $D981, $3FF0, $19A0, $3FF0, $1180, $D9C1, $1190,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $70 }, { packed_y = $7E, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiA3: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2400, $BFF1, $E411, $3FF0, $2430, $3FF0, $2460, $E441, $E471],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $EE, packed_x = $02 },
    { packed_y = $7E, packed_x = $70 }, { packed_y = $7E, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandiA4: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E641, $3FF0, $2660, $3FF0, $2690, $E671, $ED91],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $00, packed_x = $6D },
    { packed_y = $00, packed_x = $7D }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandiA5: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $1730, $BFF1, $D741, $3FF0, $1760, $2B00, $2800, $D771, $2810,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$12, $33]
}

dataStruct FrameRandiA6: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $1790, $BFF1, $D7A1, $3FF0, $17C0, $2B00, $2800, $D7D1, $2810,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$12, $42]
}

dataStruct FrameRandiA7: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E923, $E971, $2960, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $00, packed_x = $73 },
    { packed_y = $00, packed_x = $03 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiA8: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E922, $2A60, $EA81, $2A70, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $00, packed_x = $73 },
    { packed_y = $00, packed_x = $03 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiA9: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E1F1, $BFF1, $23F0, $22B0, $2220, $23D0, $3FF0, $2280, $2240,
    $3FF0, $2260, $3FF0
  ],
  block_offsets = [
    { packed_y = $F3, packed_x = $70 }, { packed_y = $F3, packed_x = $00 },
    { packed_y = $03, packed_x = $70 }, { packed_y = $03, packed_x = $00 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiAA: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $1970, $D951, $D981, $3FF0, $19A0, $3FF0, $1180, $D9C1, $1190,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $70 }, { packed_y = $7E, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiAB: ActorBodyFrame, {
  header = $22,
  tile_words = [$19E0, $1A10, $19F0, $1110, $D163],
  block_offsets = [{ packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiAC: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1A00, $DA21, $1A10, $3FF0, $1110, $3FF0, $D163],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FrameRandiAD: ActorBodyFrame, {
  header = $22,
  tile_words = [$E537],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiAE: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E5B1, $3FF0, $25D0, $E601, $E5E1, $E621],
  block_offsets = [
    { packed_y = $F0, packed_x = $07 }, { packed_y = $00, packed_x = $77 },
    { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$12, $33]
}

dataStruct FrameRandiAF: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E641, $3FF0, $2660, $3FF0, $2690, $E671, $ED91],
  block_offsets = [
    { packed_y = $F0, packed_x = $7C }, { packed_y = $00, packed_x = $6C },
    { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandiB0: ActorBodyFrame, {
  header = $22,
  tile_words = [$E827],
  block_offsets = [
    { packed_y = $EE, packed_x = $77 }, { packed_y = $7E, packed_x = $77 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiB1: ActorBodyFrame, {
  header = $22,
  tile_words = [$E8A7],
  block_offsets = [
    { packed_y = $EE, packed_x = $75 }, { packed_y = $7E, packed_x = $75 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiB2: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E923, $E971, $2960, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $7E, packed_x = $72 },
    { packed_y = $7E, packed_x = $02 }
  ],
  collision_bytes = [$08, $33]
}

dataStruct FrameRandiB3: ActorBodyFrame, {
  header = $22,
  tile_words = [$EB15, $E3A1],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandiB4: ActorBodyFrame, {
  header = $22,
  tile_words = [$EB73, $EB51, $E3A1],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiB5: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $EBB1, $3FF0, $2BD0, $3FF0, $2BF0, $2BE0, $3FF0, $EC01],
  block_offsets = [
    { packed_y = $EE, packed_x = $7B }, { packed_y = $7E, packed_x = $73 },
    { packed_y = $7E, packed_x = $03 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandiB6: ActorBodyFrame, {
  header = $23,
  tile_words = [$E6A3, $3FF0, $26E0, $3FF0, $1200, $E6F1, $1210, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandiB7: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E711, $3FF0, $2730, $3FF0, $2760, $E741, $E771],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandiB8: ActorBodyFrame, {
  header = $23,
  tile_words = [$E793, $BFF2, $27F0, $E7D1, $E801],
  block_offsets = [
    { packed_y = $F0, packed_x = $01 }, { packed_y = $00, packed_x = $71 },
    { packed_y = $00, packed_x = $01 }
  ],
  collision_bytes = [$12, $42]
}

dataStruct FrameRandiB9: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E923, $E971, $2960, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $7E, packed_x = $74 },
    { packed_y = $7E, packed_x = $04 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiBA: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E922, $2A60, $EA81, $2A70, $3FF0, $2990, $3FF0],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $7E, packed_x = $74 },
    { packed_y = $7E, packed_x = $04 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FrameRandiBB: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $EAA1, $3FF0, $2AC0, $3FF0, $2AF0, $EAD1, $18F0, $3FF0],
  block_offsets = [
    { packed_y = $EE, packed_x = $7C }, { packed_y = $7E, packed_x = $74 },
    { packed_y = $7E, packed_x = $04 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandiBC: ActorBodyFrame, {
  header = $22,
  tile_words = [$EC27],
  block_offsets = [
    { packed_y = $F0, packed_x = $7B }, { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiBD: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF2, $2CA0, $BFF1, $ECB3, $ED01],
  block_offsets = [
    { packed_y = $EE, packed_x = $71 }, { packed_y = $EE, packed_x = $01 },
    { packed_y = $7E, packed_x = $79 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiBE: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2D20, $ED41, $2D30, $3FF0, $2D60, $3FF0, $ED71, $ED01],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiBF: ActorBodyFrame, {
  header = $22,
  tile_words = [$D643, $E863],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiC0: ActorBodyFrame, {
  header = $22,
  tile_words = [$D683, $E863],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiC1: ActorBodyFrame, {
  header = $22,
  tile_words = [$D6C3, $EB51, $E3A1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiC2: ActorBodyFrame, {
  header = $22,
  tile_words = [$D701, $16E0, $1720, $EB51, $E3A1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiC3: ActorBodyFrame, {
  header = $22,
  tile_words = [$D5C3, $E573],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiC4: ActorBodyFrame, {
  header = $22,
  tile_words = [$D603, $E573],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiC5: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E711, $3FF0, $13B0, $3FF0, $13D0, $13C0, $2750, $13E0, $2780],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $00, packed_x = $6D },
    { packed_y = $00, packed_x = $7D }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FrameRandiC6: ActorBodyFrame, {
  header = $23,
  tile_words = [$E793, $3FF0, $13F0, $E7F1, $D401, $2810, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $03 }, { packed_y = $00, packed_x = $77 },
    { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$12, $42]
}

dataStruct FrameRandiC7: ActorBodyFrame, {
  header = $22,
  tile_words = [$E8A1, $D513, $3FF0, $1550],
  block_offsets = [
    { packed_y = $F4, packed_x = $78 }, { packed_y = $04, packed_x = $78 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FrameRandiC8: ActorBodyFrame, {
  header = $22,
  tile_words = [$BFF1, $D565],
  block_offsets = [
    { packed_y = $F4, packed_x = $78 }, { packed_y = $04, packed_x = $78 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FrameRandiC9: ActorBodyFrame, {
  header = $22,
  tile_words = [$D427],
  block_offsets = [
    { packed_y = $F0, packed_x = $7C }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiCA: ActorBodyFrame, {
  header = $22,
  tile_words = [$D4A5, $3FF0, $1500],
  block_offsets = [
    { packed_y = $EE, packed_x = $75 }, { packed_y = $7E, packed_x = $75 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FrameRandiCC: ActorBodyFrame, {
  header = $03,
  tile_words = [$C101, $CA11, $1220, $0A30, $D241, $BFF1, $1260, $3FF0],
  block_offsets = [
    { packed_y = $F1, packed_x = $70 }, { packed_y = $00, packed_x = $72 },
    { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameRandiCD: ActorBodyFrame, {
  header = $02,
  tile_words = [$FF31, $CA81, $C043],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiCE: ActorBodyFrame, {
  header = $02,
  tile_words = [$FF31, $CA41, $C043],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiCF: ActorBodyFrame, {
  header = $02,
  tile_words = [$FF31, $CA61, $C043],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiD0: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $CA41, $C043],
  block_offsets = [
    { packed_y = $F1, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiD1: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $CAA2, $0F00, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiD2: ActorBodyFrame, {
  header = $02,
  tile_words = [$F141, $3E10, $3C60, $3E20, $3C50, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiD3: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $07A0, $CB11, $CB41, $C271, $02A0, $BFF1, $0260, $3FF0, $0290],
  block_offsets = [
    { packed_y = $EE, packed_x = $69 }, { packed_y = $EE, packed_x = $79 },
    { packed_y = $7E, packed_x = $F1 }, { packed_y = $7E, packed_x = $81 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiD4: ActorBodyFrame, {
  header = $43,
  tile_words = [$CAD1, $0B60, $0E50, $C1D1, $0200, $BFF1, $01C0, $3FF0, $01F0],
  block_offsets = [
    { packed_y = $F1, packed_x = $7A }, { packed_y = $01, packed_x = $F2 },
    { packed_y = $01, packed_x = $82 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiD5: ActorBodyFrame, {
  header = $43,
  tile_words = [$CAD3, $BFF1, $0B30, $3FF0, $C633],
  block_offsets = [
    { packed_y = $F2, packed_x = $77 }, { packed_y = $F2, packed_x = $07 },
    { packed_y = $02, packed_x = $F7 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FrameRandiD6: ActorBodyFrame, {
  header = $42,
  tile_words = [$FCB2, $FC04],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $F8 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiD7: ActorBodyFrame, {
  header = $42,
  tile_words = [$FCB2, $3C00, $FC73],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $F8 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FrameRandiD8: ActorBodyFrame, {
  header = $43,
  tile_words = [$FF31, $F541, $3FF0, $3560, $BFF2, $3560, $BFF1],
  block_offsets = [
    { packed_y = $FA, packed_x = $77 }, { packed_y = $0A, packed_x = $70 },
    { packed_y = $0A, packed_x = $80 }
  ],
  collision_bytes = [$20, $63]
}

dataStruct FrameRandiD9: ActorBodyFrame, {
  header = $42,
  tile_words = [$FCB2, $18E0, $D901, $D141],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $7A }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandiDA: ActorBodyFrame, {
  header = $42,
  tile_words = [$FCB2, $18E0, $D921, $D181],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$F0, $63]
}

dataStruct FrameRandiDB: ActorBodyFrame, {
  header = $42,
  tile_words = [$FBD1, $FD55],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $63]
}

dataStruct FrameRandiDC: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1A3, $3FF0, $3510, $F3D1, $F521, $33F0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $00, packed_x = $72 },
    { packed_y = $00, packed_x = $02 }
  ],
  collision_bytes = [$01, $63]
}

dataStruct FrameRandiDD: ActorBodyFrame, {
  header = $43,
  tile_words = [$FF31, $F541, $3FF0, $3560, $BFF2, $3560, $BFF1],
  block_offsets = [
    { packed_y = $FC, packed_x = $77 }, { packed_y = $0C, packed_x = $70 },
    { packed_y = $0C, packed_x = $80 }
  ],
  collision_bytes = [$20, $53]
}

dataStruct FrameRandiDE: ActorBodyFrame, {
  header = $02,
  tile_words = [$C101, $CA11, $C043],
  block_offsets = [
    { packed_y = $F1, packed_x = $F5 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiDF: ActorBodyFrame, {
  header = $02,
  tile_words = [$C101, $CA11, $C043],
  block_offsets = [
    { packed_y = $F1, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE0: ActorBodyFrame, {
  header = $02,
  tile_words = [$C101, $CA11, $C0C3],
  block_offsets = [
    { packed_y = $F1, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE1: ActorBodyFrame, {
  header = $02,
  tile_words = [$C101, $CA11, $C0C3],
  block_offsets = [
    { packed_y = $F1, packed_x = $F6 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE2: ActorBodyFrame, {
  header = $02,
  tile_words = [$C003, $C143],
  block_offsets = [
    { packed_y = $F0, packed_x = $F7 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE3: ActorBodyFrame, {
  header = $02,
  tile_words = [$C083, $C143],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE4: ActorBodyFrame, {
  header = $02,
  tile_words = [$0BF0, $0F10, $0F70, $12A0, $C043],
  block_offsets = [
    { packed_y = $F1, packed_x = $77 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE5: ActorBodyFrame, {
  header = $02,
  tile_words = [$1390, $1940, $1AF0, $1FC0, $C0C3],
  block_offsets = [
    { packed_y = $F1, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRandiE6: ActorBodyFrame, {
  header = $02,
  tile_words = [$2CF0, $3BF0, $F391, $C143],
  block_offsets = [
    { packed_y = $F2, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimm00: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $3FF0, $11D0, $3FF0, $11E0, $C023],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm01: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0060, $3FF0, $0070, $3FF0, $0060, $3FF0, $C074],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm02: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1F3, $C103],
  block_offsets = [{ packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $76 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm03: ActorBodyFrame, {
  header = $42,
  tile_words = [$C277],
  block_offsets = [{ packed_y = $F1, packed_x = $79 }, { packed_y = $01, packed_x = $79 }],
  collision_bytes = [$10, $63]
}

dataStruct FramePrimm04: ActorBodyFrame, {
  header = $43,
  tile_words = [$C2F5, $C361, $0350, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 },
    { packed_y = $7E, packed_x = $08 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm05: ActorBodyFrame, {
  header = $43,
  tile_words = [$C144, $3FF0, $01B0, $3FF0, $C191, $C1C1],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F8, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm06: ActorBodyFrame, {
  header = $43,
  tile_words = [$C1E5, $C251, $0240, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 },
    { packed_y = $7E, packed_x = $08 }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FramePrimm07: ActorBodyFrame, {
  header = $43,
  tile_words = [$C391, $C3C3, $F921, $BFF1, $3650, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm08: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0430, $3FF0, $0460, $C441, $C475],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm09: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3290, $3FF0, $37D0, $32A0, $37C0, $F7E1, $C533],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm0A: ActorBodyFrame, {
  header = $42,
  tile_words = [$C581, $C5B3, $C601],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $7A }],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm0B: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0620, $3FF0, $0650, $C631, $C663, $C6B1],
  block_offsets = [
    { packed_y = $F2, packed_x = $6F }, { packed_y = $F2, packed_x = $7F },
    { packed_y = $02, packed_x = $7B }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm0C: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0140, $3FF0, $06D0, $0150, $3FF0, $C6E3, $C731],
  block_offsets = [
    { packed_y = $EC, packed_x = $6E }, { packed_y = $EC, packed_x = $7E },
    { packed_y = $7C, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm0D: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0750, $3FF0, $0780, $C761, $C791, $3FF0, $07B0, $3FF0, $07E0,
    $C7C1, $C7F1
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $6F }, { packed_y = $EC, packed_x = $7F },
    { packed_y = $7C, packed_x = $6D }, { packed_y = $7C, packed_x = $7D }
  ],
  collision_bytes = [$81, $33]
}

dataStruct FramePrimm0E: ActorBodyFrame, {
  header = $43,
  tile_words = [$C431, $C461, $0450, $3FF0, $0480, $3FF0, $C493],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm0F: ActorBodyFrame, {
  header = $43,
  tile_words = [$F291, $F7D1, $37C0, $3FF0, $37F0, $3FF0, $C533],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm10: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0810, $3FF0, $0840, $C821, $C851, $3FF0, $0870, $3FF0, $08A0,
    $C881, $C8B1
  ],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $70 }, { packed_y = $7E, packed_x = $00 }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FramePrimm11: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $F0A2, $BFF1, $30D0, $3FF0, $F0E1, $3FF0, $3110, $3100, $3FF0, $3120, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FramePrimm12: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BFF2, $3130, $30A0, $3FF0, $F141, $3FF0, $3160, $3FF0, $3190, $F171,
    $31A0, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FramePrimm13: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $2010, $3FF0, $2550, $2410, $2540, $2560, $F054],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $78 }
  ]
}

dataStruct FramePrimm14: ActorBodyFrame, {
  header = $42,
  tile_words = [$F1B7],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm15: ActorBodyFrame, {
  header = $42,
  tile_words = [$F1B1, $F235],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm16: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $0430, $3FF0, $0460, $C441, $C471, $F663],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm17: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3290, $3FF0, $37D0, $32A0, $37C0, $F7E1, $F6A3],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimm18: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $3FF0, $11D0, $3FF0, $11E0, $D093],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm19: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $3FF0, $11D0, $3FF0, $11E0, $D0D3],
  block_offsets = [
    { packed_y = $F2, packed_x = $71 }, { packed_y = $F2, packed_x = $81 },
    { packed_y = $02, packed_x = $7A }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm1A: ActorBodyFrame, {
  header = $42,
  tile_words = [$D117],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm1B: ActorBodyFrame, {
  header = $42,
  tile_words = [$D113, $D193],
  block_offsets = [
    { packed_y = $EE, packed_x = $79 }, { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm1C: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1F3, $D003],
  block_offsets = [{ packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm1D: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F3, $D043, $BFF1, $1080, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7B }, { packed_y = $00, packed_x = $79 },
    { packed_y = $00, packed_x = $09 }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimm1E: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $1270, $3FF0, $11D0, $3FF0, $11E0, $D281, $D0B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm1F: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $1270, $3FF0, $11D0, $3FF0, $11E0, $12A0, $1290, $D0F1],
  block_offsets = [
    { packed_y = $EE, packed_x = $71 }, { packed_y = $EE, packed_x = $81 },
    { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm20: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $1320, $12B0, $1150, $12C0, $D171],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm21: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $1320, $12B0, $1190, $12D0, $D1B1],
  block_offsets = [{ packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm22: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1F5, $D021],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm23: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F3, $D251, $D061, $BFF1, $1080, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $76 },
    { packed_y = $00, packed_x = $06 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm24: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $3FF0, $11D0, $3FF0, $11E0, $D301, $D0B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm25: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $3FF0, $11D0, $3FF0, $11E0, $D301, $D0F1],
  block_offsets = [
    { packed_y = $EE, packed_x = $71 }, { packed_y = $EE, packed_x = $81 },
    { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm26: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $D321, $1150, $1340, $D171],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm27: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $D321, $1190, $1340, $D1B1],
  block_offsets = [{ packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm28: ActorBodyFrame, {
  header = $42,
  tile_words = [$D1F3, $D2E1, $D021],
  block_offsets = [{ packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm29: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F3, $D2E1, $D061, $BFF1, $1080, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $76 },
    { packed_y = $00, packed_x = $06 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm2A: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $DB03, $DB51, $1B40, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $7F }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm2B: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $1C10, $3FF0, $1C40, $DC21, $1C50, $1A60, $DC62, $1A50],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $01 }
  ],
  collision_bytes = [$02, $42]
}

dataStruct FramePrimm2C: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $DA91, $3FF0, $1AB0, $3FF0, $1AE0, $DAC1, $1AF0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm2D: ActorBodyFrame, {
  header = $43,
  tile_words = [$D4A1, $DB71, $14C0, $3FF0, $1B90, $3FF0, $DBA2, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $77 }, { packed_y = $ED, packed_x = $07 },
    { packed_y = $FD, packed_x = $7D }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm2E: ActorBodyFrame, {
  header = $43,
  tile_words = [$E825, $3FF0, $2890, $2880, $3FF0, $28A0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimm2F: ActorBodyFrame, {
  header = $43,
  tile_words = [$1670, $3FF0, $16A0, $2070, $DBD3, $D6B2, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $EF }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $80, packed_x = $F8 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm30: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF1, $F313, $F361, $3350, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm31: ActorBodyFrame, {
  header = $43,
  tile_words = [$F385, $F3F1, $33E0, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $76 },
    { packed_y = $00, packed_x = $06 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm32: ActorBodyFrame, {
  header = $42,
  tile_words = [$F415, $F3F1],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $76 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm33: ActorBodyFrame, {
  header = $42,
  tile_words = [$F471, $F4B1, $F491, $F4D1],
  block_offsets = [{ packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }],
  collision_bytes = [$20, $38]
}

dataStruct FramePrimm34: ActorBodyFrame, {
  header = $03,
  tile_words = [$BFF1, $F4F3, $3FF0, $3550, $F531, $F561],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $FE, packed_x = $70 },
    { packed_y = $FE, packed_x = $00 }
  ]
}

dataStruct FramePrimm35: ActorBodyFrame, {
  header = $42,
  tile_words = [$F585, $3FF0, $35E0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$81, $52]
}

dataStruct FramePrimm36: ActorBodyFrame, {
  header = $42,
  tile_words = [$F583, $F5F1, $3FF0, $3610],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$81, $52]
}

dataStruct FramePrimm37: ActorBodyFrame, {
  header = $42,
  tile_words = [$F583, $F621, $3FF0, $3640],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$81, $52]
}

dataStruct FramePrimm3A: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $0000, $3FF0, $0010, $3FF0, $0000, $3FF0, $0010, $F6E3],
  block_offsets = [
    { packed_y = $F5, packed_x = $70 }, { packed_y = $F5, packed_x = $80 },
    { packed_y = $05, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm3B: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $0060, $3FF0, $0070, $3FF0, $0060, $3FF0, $0070, $F783],
  block_offsets = [
    { packed_y = $F7, packed_x = $70 }, { packed_y = $F7, packed_x = $80 },
    { packed_y = $07, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm3C: ActorBodyFrame, {
  header = $23,
  tile_words = [$F383, $3FF0, $3720, $3FF0, $3750, $F731, $F761],
  block_offsets = [
    { packed_y = $F5, packed_x = $71 }, { packed_y = $05, packed_x = $69 },
    { packed_y = $05, packed_x = $79 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimm3D: ActorBodyFrame, {
  header = $03,
  tile_words = [$F311, $F341, $3FF0, $3330, $3FF0, $F361, $BFF2],
  block_offsets = [
    { packed_y = $F8, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $08, packed_x = $00 }
  ]
}

dataStruct FramePrimm3E: ActorBodyFrame, {
  header = $02,
  tile_words = [$F415, $F3F1],
  block_offsets = [{ packed_y = $F0, packed_x = $74 }, { packed_y = $80, packed_x = $76 }]
}

dataStruct FramePrimm3F: ActorBodyFrame, {
  header = $03,
  tile_words = [$BFF2, $38D0, $F891, $3FF0, $3860, $F8B1, $F871],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $80, packed_x = $69 },
    { packed_y = $80, packed_x = $79 }
  ]
}

dataStruct FramePrimm40: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0000, $F8E1, $3FF0, $0000, $F8E1, $3FF0, $3900, $3FF0, $3910, $3FF0, $3900, $3FF0,
    $3910
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm41: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF1, $C4D1, $BFF1, $04F0, $3FF0, $C501, $C411, $0520, $3FF0, $0F40, $3FF0],
  block_offsets = [
    { packed_y = $EB, packed_x = $73 }, { packed_y = $EB, packed_x = $03 },
    { packed_y = $FB, packed_x = $74 }, { packed_y = $FB, packed_x = $04 }
  ]
}

dataStruct FramePrimm42: ActorBodyFrame, {
  header = $44,
  tile_words = [$EDF1, $EE21, $2E10, $3FF0, $2E40, $BFF1, $2E50, $BFF1, $EE63],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $66 }, { packed_y = $00, packed_x = $76 }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FramePrimm43: ActorBodyFrame, {
  header = $42,
  tile_words = [$E397],
  block_offsets = [{ packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }],
  collision_bytes = [$00, $52]
}

dataStruct FramePrimm44: ActorBodyFrame, {
  header = $43,
  tile_words = [$D983, $BFF1, $19C0, $3FF0, $D9D1, $D021],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $F0, packed_x = $0A },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FramePrimm45: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2020, $2000, $3FF0, $E031, $3FF0, $2050, $E081, $E061, $20A0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm46: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0B1, $BFF1, $20D0, $2300, $E0E1, $E111, $22E0, $3FF0, $22F0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm47: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $20B0, $BFF1, $E0C1, $3FF0, $20E0, $3FF0, $2110, $E0F1, $E121],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm48: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $2140, $BFF1, $E153, $3FF0, $2190, $BFF1, $E1A3],
  block_offsets = [
    { packed_y = $F3, packed_x = $6A }, { packed_y = $F3, packed_x = $7A },
    { packed_y = $03, packed_x = $6A }, { packed_y = $03, packed_x = $7A }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm49: ActorBodyFrame, {
  header = $24,
  tile_words = [$E1E1, $E211, $2200, $3FF0, $2230, $3FF0, $E241, $3FF0, $2270, $2260, $BFF2],
  block_offsets = [
    { packed_y = $F7, packed_x = $74 }, { packed_y = $F7, packed_x = $04 },
    { packed_y = $07, packed_x = $74 }, { packed_y = $07, packed_x = $04 }
  ],
  collision_bytes = [$20, $42]
}

dataStruct FramePrimm4A: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E281, $BFF1, $22A0, $3FF0, $2210, $E2B2, $2230, $3FF0, $2260, $3FF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $74 }, { packed_y = $EF, packed_x = $04 },
    { packed_y = $7F, packed_x = $74 }, { packed_y = $7F, packed_x = $04 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimm4B: ActorBodyFrame, {
  header = $22,
  tile_words = [$E317],
  block_offsets = [
    { packed_y = $EE, packed_x = $75 }, { packed_y = $7E, packed_x = $75 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm4C: ActorBodyFrame, {
  header = $22,
  tile_words = [$E397],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm4D: ActorBodyFrame, {
  header = $23,
  tile_words = [$2390, $2420, $E3B1, $BFF1, $2070, $3FF0, $E3D3],
  block_offsets = [
    { packed_y = $EE, packed_x = $79 }, { packed_y = $EE, packed_x = $09 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm4E: ActorBodyFrame, {
  header = $22,
  tile_words = [$3FF0, $39B0, $F9E1, $F9C1, $FA01],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $00 }
  ],
  collision_bytes = [$00, $25]
}

dataStruct FramePrimm4F: ActorBodyFrame, {
  header = $22,
  tile_words = [$FA21, $FA61, $FA41, $FA81],
  block_offsets = [
    { packed_y = $F6, packed_x = $70 }, { packed_y = $F6, packed_x = $00 }
  ],
  collision_bytes = [$00, $25]
}

dataStruct FramePrimm50: ActorBodyFrame, {
  header = $22,
  tile_words = [$FAA1, $FAE1, $FAC1, $FB01],
  block_offsets = [
    { packed_y = $FA, packed_x = $70 }, { packed_y = $FA, packed_x = $00 }
  ],
  collision_bytes = [$00, $25]
}

dataStruct FramePrimm51: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3FB0, $3FF0, $3FC0, $3FF0, $3FB0, $3FF0, $3FC0, $3FF0, $3FD0, $BFF2, $3FD0, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm52: ActorBodyFrame, {
  header = $22,
  tile_words = [$DDA4, $1E30, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $7B }, { packed_y = $80, packed_x = $7B }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm53: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $16E0, $3FF0, $1E50, $3FF0, $16E0, $3FF0, $1E50, $3FF0, $1E60, $BFF2, $1E60, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm54: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3EF0, $BFF2, $3EF0, $3FF0, $3F00, $3FF0, $3F10, $3FF0, $3F00, $3FF0, $3F10
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm55: ActorBodyFrame, {
  header = $22,
  tile_words = [$BFF1, $FF25],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $80, packed_x = $7D }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm56: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3F80, $BFF2, $3F80, $3FF0, $3F90, $3FF0, $3FA0, $3FF0, $3F90, $3FF0, $3FA0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm57: ActorBodyFrame, {
  header = $24,
  tile_words = [$C811, $0840, $3CF0, $0830, $3FF0, $FD01, $FEB3, $3D40, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $6D }, { packed_y = $EE, packed_x = $7D },
    { packed_y = $7E, packed_x = $79 }, { packed_y = $7E, packed_x = $09 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePrimm58: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF2, $3E00, $FDE1, $FE15],
  block_offsets = [
    { packed_y = $F3, packed_x = $68 }, { packed_y = $F3, packed_x = $78 },
    { packed_y = $03, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm59: ActorBodyFrame, {
  header = $23,
  tile_words = [$FD53, $BFF1, $3D90, $3FF0, $FE73],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $72 }
  ],
  collision_bytes = [$0F, $42]
}

dataStruct FramePrimm5A: ActorBodyFrame, {
  header = $24,
  tile_words = [$D353, $BFF1, $1390, $3FF0, $D3B1, $3FF0, $13E0, $13D0, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $71 }, { packed_y = $EE, packed_x = $01 },
    { packed_y = $7E, packed_x = $78 }, { packed_y = $7E, packed_x = $08 }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePrimm5B: ActorBodyFrame, {
  header = $23,
  tile_words = [$D3F3, $BFF1, $D431, $D463],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$10, $24]
}

dataStruct FramePrimm5C: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $15D0, $D5B1, $D5E3, $D631, $1620, $BFF2],
  block_offsets = [
    { packed_y = $ED, packed_x = $6D }, { packed_y = $ED, packed_x = $7D },
    { packed_y = $7D, packed_x = $75 }, { packed_y = $7D, packed_x = $05 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm5D: ActorBodyFrame, {
  header = $23,
  tile_words = [$D651, $D681, $1670, $3FF0, $16A0, $3FF0, $D6B2, $3FF0],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $04 },
    { packed_y = $04, packed_x = $7C }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FramePrimm5E: ActorBodyFrame, {
  header = $24,
  tile_words = [$D4A1, $D4D1, $14C0, $3FF0, $D4F1, $3FF0, $0900, $BFF1, $0EF0, $15A0, $BFF1],
  block_offsets = [
    { packed_y = $F2, packed_x = $76 }, { packed_y = $F2, packed_x = $06 },
    { packed_y = $02, packed_x = $76 }, { packed_y = $02, packed_x = $06 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePrimm5F: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $D521, $1510, $3FF0, $D543, $3FF0, $1590, $1580, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $6C }, { packed_y = $EE, packed_x = $7C },
    { packed_y = $7E, packed_x = $72 }, { packed_y = $7E, packed_x = $02 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm60: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1C10, $3FF0, $1C40, $DC21, $1C50, $1A60, $DC62, $1A50],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $80, packed_x = $00 }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimm61: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $1650, $3FF0, $1680, $D661, $D691, $DA01, $3FF0, $1A20, $16C0, $BFF2],
  block_offsets = [
    { packed_y = $F7, packed_x = $71 }, { packed_y = $F7, packed_x = $01 },
    { packed_y = $87, packed_x = $78 }, { packed_y = $87, packed_x = $08 }
  ],
  collision_bytes = [$22, $42]
}

dataStruct FramePrimm62: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $D521, $1A30, $3FF0, $1540, $1A40, $D561, $3FF0, $1590, $1580, $BFF2],
  block_offsets = [
    { packed_y = $EF, packed_x = $6D }, { packed_y = $EF, packed_x = $7D },
    { packed_y = $FF, packed_x = $72 }, { packed_y = $FF, packed_x = $02 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm63: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF2, $3E00, $FDE1, $FE15],
  block_offsets = [
    { packed_y = $F3, packed_x = $68 }, { packed_y = $F3, packed_x = $78 },
    { packed_y = $83, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm64: ActorBodyFrame, {
  header = $24,
  tile_words = [$C811, $0840, $3800, $0830, $3FF0, $F811, $3FF0, $3830, $BFF1, $F841, $BFF1],
  block_offsets = [
    { packed_y = $EF, packed_x = $6F }, { packed_y = $EF, packed_x = $7F },
    { packed_y = $FF, packed_x = $74 }, { packed_y = $FF, packed_x = $04 }
  ],
  collision_bytes = [$02, $24]
}

dataStruct FramePrimm65: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $3D50, $3FF0, $3D70, $3D60, $3FF0, $FD85],
  block_offsets = [
    { packed_y = $EE, packed_x = $6E }, { packed_y = $EE, packed_x = $7E },
    { packed_y = $FE, packed_x = $78 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimm66: ActorBodyFrame, {
  header = $24,
  tile_words = [$0830, $3FF0, $FD01, $C811, $0840, $3CF0, $FD31, $BFF2, $3D20, $BFF1],
  block_offsets = [
    { packed_y = $EF, packed_x = $F2 }, { packed_y = $EF, packed_x = $82 },
    { packed_y = $FF, packed_x = $EE }, { packed_y = $FF, packed_x = $FE }
  ],
  collision_bytes = [$08, $25]
}

dataStruct FramePrimm67: ActorBodyFrame, {
  header = $04,
  tile_words = [$EDF1, $EE21, $2E10, $3FF0, $2E40, $BFF1, $2E50, $BFF1, $EE63],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $66 }, { packed_y = $00, packed_x = $76 }
  ]
}

dataStruct FramePrimm68: ActorBodyFrame, {
  header = $02,
  tile_words = [$E397],
  block_offsets = [{ packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }]
}

dataStruct FramePrimm69: ActorBodyFrame, {
  header = $03,
  tile_words = [$D983, $BFF1, $19C0, $3FF0, $D9D1, $D021],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $F0, packed_x = $0A },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimm6A: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F1, $C8D1, $CF21, $D061, $BFF1, $1080, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm77: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0910, $3FF0, $0940, $C921, $C951, $3FF0, $0970, $3FF0, $1060,
    $C981, $D071
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm78: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $09A0, $3FF0, $09D0, $C9B1, $C9E1, $3FF0, $0A00, $3FF0, $1060,
    $CA11, $D071
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm79: ActorBodyFrame, {
  header = $42,
  tile_words = [$0A30, $19F0, $CA45],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm7A: ActorBodyFrame, {
  header = $44,
  tile_words = [$11D0, $19F0, $CAB1, $BFF1, $0AD0, $BFF1, $0AE0, $BFF1, $CAF1, $CA81],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F0, packed_x = $06 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm7B: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $0010, $CB71, $CB33, $CA81],
  block_offsets = [
    { packed_y = $F0, packed_x = $6D }, { packed_y = $F0, packed_x = $7D },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm7C: ActorBodyFrame, {
  header = $42,
  tile_words = [$1110, $0B10, $CB91, $CCC1, $D171],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm7D: ActorBodyFrame, {
  header = $43,
  tile_words = [$CBB1, $CBE1, $0BD0, $3FF0, $0C00, $3FF0, $CC11, $D171],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $F0, packed_x = $03 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm7E: ActorBodyFrame, {
  header = $43,
  tile_words = [$CC33, $BFF1, $0C70, $3FF0, $CC83],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $EE, packed_x = $04 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FramePrimm7F: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $3BD0, $BFF1, $FBE1, $3FF0, $3C00, $3FF0, $3C30, $FC11, $FC41],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $80, packed_x = $6C }, { packed_y = $80, packed_x = $7C }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm80: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $3C60, $BFF1, $FC71, $3FF0, $3C90, $3FF0, $3CC0, $FCA1, $FCD1],
  block_offsets = [
    { packed_y = $F1, packed_x = $6E }, { packed_y = $F1, packed_x = $7E },
    { packed_y = $81, packed_x = $6E }, { packed_y = $81, packed_x = $7E }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm81: ActorBodyFrame, {
  header = $24,
  tile_words = [$FBE1, $FC11, $3FF0, $3BD0, $3FF0, $3C00, $FC41, $BFF2, $3C30, $BFF1],
  block_offsets = [
    { packed_y = $EE, packed_x = $F4 }, { packed_y = $EE, packed_x = $84 },
    { packed_y = $FE, packed_x = $F4 }, { packed_y = $FE, packed_x = $84 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePrimm82: ActorBodyFrame, {
  header = $24,
  tile_words = [$FC71, $FCA1, $3FF0, $3C60, $3FF0, $3C90, $FCD1, $BFF2, $3CC0, $BFF1],
  block_offsets = [
    { packed_y = $ED, packed_x = $F5 }, { packed_y = $ED, packed_x = $85 },
    { packed_y = $FD, packed_x = $F5 }, { packed_y = $FD, packed_x = $85 }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePrimm83: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $32E0, $BFF2, $32E0, $3FF0, $3B20, $3FF0, $3B30, $3FF0, $3B20,
    $3FF0, $3B30
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm84: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3B40, $BFF2, $3B40, $3FF0, $3B50, $3FF0, $3B60, $3FF0, $3B50,
    $3FF0, $3B60
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm85: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3B70, $BFF2, $3B70, $3FF0, $3B80, $3FF0, $3B90, $3FF0, $3B80,
    $3FF0, $3B90
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm86: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3BA0, $BFF2, $3BA0, $3FF0, $3BB0, $3FF0, $3BC0, $3FF0, $3BB0,
    $3FF0, $3BC0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePrimm87: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $32E0, $3FF0, $3B20, $3FF0, $32E0, $3FF0, $3B20, $3FF0, $3B30, $BFF2, $3B30, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePrimm88: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3B40, $3FF0, $3B50, $3FF0, $3B40, $3FF0, $3B50, $3FF0, $3B60, $BFF2, $3B60, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePrimm89: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3B70, $3FF0, $3B80, $3FF0, $3B70, $3FF0, $3B80, $3FF0, $3B90, $BFF2, $3B90, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePrimm8A: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3BA0, $3FF0, $3BB0, $3FF0, $3BA0, $3FF0, $3BB0, $3FF0, $3BC0, $BFF2, $3BC0, $BFF1
  ],
  block_offsets = [
    { packed_y = $EB, packed_x = $70 }, { packed_y = $EB, packed_x = $80 },
    { packed_y = $FB, packed_x = $70 }, { packed_y = $FB, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePrimm8B: ActorBodyFrame, {
  header = $24,
  tile_words = [$E0B1, $E0E1, $20D0, $1CC0, $22E0, $1CD0, $E111, $BFF1, $22F0, $BFF2],
  block_offsets = [
    { packed_y = $F8, packed_x = $77 }, { packed_y = $F8, packed_x = $07 },
    { packed_y = $08, packed_x = $77 }, { packed_y = $08, packed_x = $07 }
  ],
  collision_bytes = [$12, $42]
}

dataStruct FramePrimm8C: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2280, $BFF1, $E291, $3FF0, $2210, $3FF0, $1C90, $1CB0, $2230, $1CA0, $2260
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm8D: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2390, $3FF0, $23B0, $DCE1, $23C0, $1D00, $E3D3],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $EE, packed_x = $02 },
    { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimm8E: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F3, $CD21, $D021, $0D40, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm8F: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F3, $CD51, $D061, $0D70, $3FF0, $1080, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $00, packed_x = $74 },
    { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm90: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F1, $0D80, $1220, $3FF0, $0D90, $3FF0, $1060, $CD61, $D071],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $00, packed_x = $6C },
    { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm91: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $3FF0, $11D0, $3FF0, $11E0, $D301, $D0B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm92: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $19F0, $3FF0, $C0E1, $00D0, $1310, $D0F1],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $EE, packed_x = $02 },
    { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimm93: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $11D0, $3FF0, $11E0, $CCE3, $00D0, $1310, $D0F1],
  block_offsets = [
    { packed_y = $EE, packed_x = $72 }, { packed_y = $EE, packed_x = $02 },
    { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimm94: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $D321, $1150, $0CD0, $D171],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm95: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $CDA3, $D1B1],
  block_offsets = [
    { packed_y = $F3, packed_x = $78 }, { packed_y = $03, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm96: ActorBodyFrame, {
  header = $42,
  tile_words = [$D111, $CDE1, $CDC1, $D1B1],
  block_offsets = [
    { packed_y = $F3, packed_x = $77 }, { packed_y = $03, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm97: ActorBodyFrame, {
  header = $22,
  tile_words = [$E445, $D021],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $80, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm98: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E4A1, $3FF0, $24C0, $3FF0, $24F0, $E4D1, $E501],
  block_offsets = [
    { packed_y = $F0, packed_x = $01 }, { packed_y = $00, packed_x = $71 },
    { packed_y = $00, packed_x = $01 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm99: ActorBodyFrame, {
  header = $22,
  tile_words = [$E521, $DF71, $DF51, $D0B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $80, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimm9A: ActorBodyFrame, {
  header = $22,
  tile_words = [$E587],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimm9B: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $11F0, $3FF0, $1210, $ED63, $3FF0, $2DA0, $3FF0, $1060, $EDB1, $D071],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FramePrimm9C: ActorBodyFrame, {
  header = $24,
  tile_words = [$E0B1, $E0E1, $20D0, $3FF0, $2F90, $2300, $E111, $BFF1, $22F0, $BFF2],
  block_offsets = [
    { packed_y = $F8, packed_x = $77 }, { packed_y = $F8, packed_x = $07 },
    { packed_y = $08, packed_x = $77 }, { packed_y = $08, packed_x = $07 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm9D: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $20B0, $BFF1, $E0C1, $3FF0, $20E0, $3FF0, $2110, $20F0, $2DD0, $2120, $2DE0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePrimm9E: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $2DF0, $3FF0, $2E20, $EE01, $EE31, $3FF0, $2E50, $BFF1, $EE63],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimm9F: ActorBodyFrame, {
  header = $23,
  tile_words = [$E823, $3FF0, $2860, $BFF1, $EEA2, $28A0],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimmA0: ActorBodyFrame, {
  header = $23,
  tile_words = [$ED23, $3FF0, $2860, $BFF1, $E873],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimmA1: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2ED0, $3FF0, $2F00, $EEE1, $EF13, $D1B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmA2: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $2F50, $3FF0, $2F70, $2F60, $2EF0, $2F80, $EF21, $2FA0, $D1B1, $2FB0, $BFF2
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmA3: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2FD0, $2FC0, $3FF0, $2FE0, $1720, $3FF0, $1730, $3FF0, $16F0, $D741, $D701
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimmA4: ActorBodyFrame, {
  header = $23,
  tile_words = [$E713, $BFF2, $2770, $E751, $E781],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmA5: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $20B0, $BFF1, $E0C1, $3FF0, $20E0, $3FF0, $2110, $E0F1, $E121],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FramePrimmA6: ActorBodyFrame, {
  header = $24,
  tile_words = [$E0B1, $E0E1, $2430, $2570, $22E0, $3FF0, $E111, $BFF1, $22F0, $BFF2],
  block_offsets = [
    { packed_y = $F8, packed_x = $77 }, { packed_y = $F8, packed_x = $07 },
    { packed_y = $08, packed_x = $77 }, { packed_y = $08, packed_x = $07 }
  ],
  collision_bytes = [$11, $42]
}

dataStruct FramePrimmA7: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2280, $BFF1, $E291, $3FF0, $2210, $3FF0, $22C0, $22B0, $2230, $22D0, $2260
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $6A }, { packed_y = $EF, packed_x = $7A },
    { packed_y = $7F, packed_x = $6A }, { packed_y = $7F, packed_x = $7A }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimmA8: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $E1E1, $2210, $22B0, $2200, $3FF0, $2230, $3FF0, $E241, $3FF0, $2270, $2260, $BFF2
  ],
  block_offsets = [
    { packed_y = $F7, packed_x = $73 }, { packed_y = $F7, packed_x = $03 },
    { packed_y = $07, packed_x = $73 }, { packed_y = $07, packed_x = $03 }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePrimmA9: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $D801, $BFF1, $1820, $3FF0, $1890, $1830, $3FF0, $1860, $D841, $D871],
  block_offsets = [
    { packed_y = $EF, packed_x = $6D }, { packed_y = $EF, packed_x = $7D },
    { packed_y = $7F, packed_x = $6D }, { packed_y = $7F, packed_x = $7D }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePrimmAA: ActorBodyFrame, {
  header = $24,
  tile_words = [$EF53, $2EF0, $3FF0, $2F20, $3FF0, $2F30, $2FA0, $D1B1, $2FB0, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $EE, packed_x = $08 },
    { packed_y = $7E, packed_x = $78 }, { packed_y = $7E, packed_x = $08 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmAB: ActorBodyFrame, {
  header = $22,
  tile_words = [$D765, $D1B1],
  block_offsets = [{ packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmAC: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $17F0, $D7C1, $1770, $3FF0, $17E0, $3FF0, $D7A1, $D1B1],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FramePrimmAD: ActorBodyFrame, {
  header = $22,
  tile_words = [$E605, $D021],
  block_offsets = [{ packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmAE: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $2660, $BFF1, $E675, $E6E1, $26D0, $3FF0, $2700, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $7F }, { packed_y = $00, packed_x = $0F }
  ],
  collision_bytes = [$13, $42]
}

dataStruct FramePrimmAF: ActorBodyFrame, {
  header = $23,
  tile_words = [$E713, $BFF2, $2770, $E751, $E781],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $66 },
    { packed_y = $00, packed_x = $76 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmB0: ActorBodyFrame, {
  header = $22,
  tile_words = [$DFD1, $DFB1, $DF51, $D0B1],
  block_offsets = [{ packed_y = $F0, packed_x = $F8 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmB1: ActorBodyFrame, {
  header = $22,
  tile_words = [$E7A7],
  block_offsets = [{ packed_y = $EE, packed_x = $75 }, { packed_y = $7E, packed_x = $76 }],
  collision_bytes = [$0F, $42]
}

dataStruct FramePrimmB2: ActorBodyFrame, {
  header = $23,
  tile_words = [$E823, $3FF0, $2860, $BFF1, $E873],
  block_offsets = [
    { packed_y = $EF, packed_x = $6F }, { packed_y = $7F, packed_x = $63 },
    { packed_y = $7F, packed_x = $73 }
  ],
  collision_bytes = [$1F, $33]
}

dataStruct FramePrimmB3: ActorBodyFrame, {
  header = $22,
  tile_words = [$DE91, $DE71, $DE11, $DDF1],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmB4: ActorBodyFrame, {
  header = $23,
  tile_words = [$E8B1, $E8E1, $28D0, $3FF0, $2900, $3FF0, $E911, $DDF1],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmB5: ActorBodyFrame, {
  header = $22,
  tile_words = [$2930, $3FF0, $E945],
  block_offsets = [
    { packed_y = $EF, packed_x = $7E }, { packed_y = $7F, packed_x = $7C }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FramePrimmB6: ActorBodyFrame, {
  header = $43,
  tile_words = [$D1F1, $2A80, $1220, $EA91, $D021, $2AB0, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FramePrimmB7: ActorBodyFrame, {
  header = $43,
  tile_words = [$E713, $3FF0, $2AC0, $2770, $2AF0, $EAD1, $2B00, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7E }, { packed_y = $00, packed_x = $76 },
    { packed_y = $00, packed_x = $06 }
  ],
  collision_bytes = [$11, $65]
}

dataStruct FramePrimmB8: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $2B10, $3FF0, $2B40, $EB21, $EB51, $BFF2, $2B90, $EB71, $EBA1],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ],
  collision_bytes = [$12, $63]
}

dataStruct FramePrimmB9: ActorBodyFrame, {
  header = $43,
  tile_words = [$E823, $3FF0, $2860, $BFF1, $E873],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $55]
}

dataStruct FramePrimmBA: ActorBodyFrame, {
  header = $43,
  tile_words = [$ED23, $3FF0, $2860, $BFF1, $E9A3],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $65]
}

dataStruct FramePrimmBB: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF1, $E9E1, $BFF1, $EA01, $3FF0, $2A20, $EA51, $EA31, $2A70, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ],
  collision_bytes = [$10, $64]
}

dataStruct FramePrimmBC: ActorBodyFrame, {
  header = $42,
  tile_words = [$EBC3, $2960, $2C00, $2980, $2C10],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $7A }
  ],
  collision_bytes = [$10, $63]
}

dataStruct FramePrimmBD: ActorBodyFrame, {
  header = $43,
  tile_words = [$EC23, $2960, $2C60, $2980, $2C80, $2C70, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $7A },
    { packed_y = $00, packed_x = $0A }
  ],
  collision_bytes = [$00, $74]
}

dataStruct FramePrimmBE: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $EC92, $BFF1, $ECC5],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$10, $65]
}

dataStruct FramePrimmBF: ActorBodyFrame, {
  header = $22,
  tile_words = [$DF91, $DF71, $DF51, $D0B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmC0: ActorBodyFrame, {
  header = $22,
  tile_words = [$DFD1, $DFB1, $DF51, $D0B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmC1: ActorBodyFrame, {
  header = $22,
  tile_words = [$CE01, $1E70, $1E40, $DE11, $DDF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmC2: ActorBodyFrame, {
  header = $22,
  tile_words = [$DE91, $DE71, $DE11, $DDF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmC3: ActorBodyFrame, {
  header = $22,
  tile_words = [$DEF1, $DED1, $DEB1, $D021],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmC4: ActorBodyFrame, {
  header = $22,
  tile_words = [$DF31, $DF11, $DEB1, $D021],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmC5: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $2660, $BFF1, $E673, $BFF2, $2080, $D2E1, $E091],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $6D }, { packed_y = $00, packed_x = $7D }
  ],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimmC6: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $2B10, $3FF0, $2B40, $EB21, $EB51, $3FF0, $18A0, $EB91, $D8B1,
    $2BB0, $3FF0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $73 }, { packed_y = $F1, packed_x = $03 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$13, $33]
}

dataStruct FramePrimmC7: ActorBodyFrame, {
  header = $22,
  tile_words = [$E7A3, $D8D1, $3FF0, $18F0],
  block_offsets = [{ packed_y = $F7, packed_x = $78 }, { packed_y = $07, packed_x = $78 }],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmC8: ActorBodyFrame, {
  header = $22,
  tile_words = [$E583, $D903],
  block_offsets = [{ packed_y = $F7, packed_x = $78 }, { packed_y = $07, packed_x = $78 }],
  collision_bytes = [$30, $42]
}

dataStruct FramePrimmC9: ActorBodyFrame, {
  header = $22,
  tile_words = [$EC23, $2960, $1940, $2980, $1950],
  block_offsets = [{ packed_y = $EE, packed_x = $7B }, { packed_y = $7E, packed_x = $7B }],
  collision_bytes = [$01, $42]
}

dataStruct FramePrimmCA: ActorBodyFrame, {
  header = $22,
  tile_words = [$D111, $D321, $D961, $D1B1],
  block_offsets = [{ packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }],
  collision_bytes = [$F0, $42]
}

dataStruct FramePrimmCC: ActorBodyFrame, {
  header = $03,
  tile_words = [$C581, $C5B1, $1040, $1A70, $D061, $BFF1, $1080, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $00, packed_x = $73 },
    { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FramePrimmCD: ActorBodyFrame, {
  header = $03,
  tile_words = [
    $3FF0, $32F0, $3FF0, $03B0, $3FF0, $32F0, $3FF0, $03B0, $32B0, $3300,
    $C041
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmCE: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $0400, $3FF0, $0380, $3FF0, $0400, $3FF0, $0380, $CFA1, $C041],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmCF: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $32F0, $3FF0, $0570, $3FF0, $32F0, $3FF0, $0570, $CFA1, $C041],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmD0: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $0400, $3FF0, $0380, $3FF0, $0400, $3FF0, $0380, $CFA1, $C041],
  block_offsets = [
    { packed_y = $F1, packed_x = $70 }, { packed_y = $F1, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmD1: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $06A0, $0720, $0AA0, $1200, $3FF0, $0FC0, $3FF0, $13A0, $1A80, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmD2: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $1D10, $0720, $1D30, $1D20, $3FF0, $00C0, $3FF0, $1D40, $0B20, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmD3: ActorBodyFrame, {
  header = $43,
  tile_words = [$C2F3, $0350, $BFF2, $C331, $C361],
  block_offsets = [
    { packed_y = $EE, packed_x = $F8 }, { packed_y = $7E, packed_x = $E8 },
    { packed_y = $7E, packed_x = $F8 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmD4: ActorBodyFrame, {
  header = $42,
  tile_words = [$C277],
  block_offsets = [{ packed_y = $F1, packed_x = $F7 }, { packed_y = $01, packed_x = $F7 }],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmD5: ActorBodyFrame, {
  header = $43,
  tile_words = [$C631, $C661, $3FF0, $0620, $3FF0, $0650, $C681, $C6B1],
  block_offsets = [
    { packed_y = $F2, packed_x = $F1 }, { packed_y = $F2, packed_x = $81 },
    { packed_y = $02, packed_x = $F5 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePrimmD6: ActorBodyFrame, {
  header = $42,
  tile_words = [$F1B1, $F235],
  block_offsets = [
    { packed_y = $F0, packed_x = $F8 }, { packed_y = $00, packed_x = $F8 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmD7: ActorBodyFrame, {
  header = $42,
  tile_words = [$F1B7],
  block_offsets = [
    { packed_y = $F0, packed_x = $F8 }, { packed_y = $00, packed_x = $F8 }
  ],
  collision_bytes = [$00, $42]
}

dataStruct FramePrimmD8: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $3000, $3FF0, $3010, $3FF0, $3000, $3FF0, $3010, $3FF0, $3020, $BFF2, $3020, $BFF1
  ],
  block_offsets = [
    { packed_y = $F2, packed_x = $70 }, { packed_y = $F2, packed_x = $80 },
    { packed_y = $02, packed_x = $70 }, { packed_y = $02, packed_x = $80 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimmD9: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3030, $3FF0, $3040, $3FF0, $3030, $3FF0, $3040, $F941, $D171],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $7A }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FramePrimmDA: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3030, $3FF0, $3040, $3FF0, $3030, $3FF0, $3040, $F961, $D1B1],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $80 },
    { packed_y = $7E, packed_x = $7A }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FramePrimmDB: ActorBodyFrame, {
  header = $43,
  tile_words = [$F385, $F3F1, $33E0, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FramePrimmDC: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $F291, $F7D1, $37C0, $3FF0, $37F0, $3FF0, $F981, $F921, $39A0, $3FF0, $3650, $3FF0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $74 }, { packed_y = $F1, packed_x = $04 },
    { packed_y = $00, packed_x = $79 }, { packed_y = $00, packed_x = $09 }
  ],
  collision_bytes = [$00, $73]
}

dataStruct FramePrimmDD: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $3000, $3FF0, $3010, $3FF0, $3000, $3FF0, $3010, $3FF0, $3020, $BFF2, $3020, $BFF1
  ],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $80 },
    { packed_y = $04, packed_x = $70 }, { packed_y = $04, packed_x = $80 }
  ],
  collision_bytes = [$00, $63]
}

dataStruct FramePrimmDE: ActorBodyFrame, {
  header = $02,
  tile_words = [$D1F3, $C023],
  block_offsets = [
    { packed_y = $F0, packed_x = $FA }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmDF: ActorBodyFrame, {
  header = $02,
  tile_words = [$D1F3, $C023],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmE0: ActorBodyFrame, {
  header = $02,
  tile_words = [$CE23, $C083],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmE1: ActorBodyFrame, {
  header = $02,
  tile_words = [$CE23, $C083],
  block_offsets = [
    { packed_y = $F0, packed_x = $F6 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmE2: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $0000, $3FF0, $0010, $3FF0, $0000, $3FF0, $0010, $C103],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $76 }
  ]
}

dataStruct FramePrimmE3: ActorBodyFrame, {
  header = $02,
  tile_words = [$CE23, $08F0, $C112],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $76 }
  ]
}

dataStruct FramePrimmE4: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $0E60, $3FF0, $0E70, $3FF0, $0E60, $3FF0, $0E70, $CF01, $C041],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmE5: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $0E80, $3FF0, $0E90, $3FF0, $0E80, $3FF0, $0E90, $C083],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePrimmE6: ActorBodyFrame, {
  header = $02,
  tile_words = [$CEA3, $0100, $0EE0, $C121],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $76 }
  ]
}

dataStruct FramePopoi00: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF1, $C001, $BFF1, $C005, $C023],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi01: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $C061, $3FF0, $0080, $C061, $3FF0, $0080, $3FF0, $0090, $BFF2, $0090,
    $BFF1
  ],
  block_offsets = [
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $80 },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $80 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi02: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $C0A2, $BFF1, $00D0, $3FF0, $C0E1, $C111, $0100, $3FF0, $0130,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi03: ActorBodyFrame, {
  header = $44,
  tile_words = [$C141, $C171, $0160, $3FF0, $0190, $3FF0, $C1A1, $BFF1, $01C0, $BFF2],
  block_offsets = [
    { packed_y = $F6, packed_x = $75 }, { packed_y = $F6, packed_x = $05 },
    { packed_y = $06, packed_x = $75 }, { packed_y = $06, packed_x = $05 }
  ],
  collision_bytes = [$00, $54]
}

dataStruct FramePopoi04: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $01D0, $BFF1, $C1E1, $3FF0, $0200, $3FF0, $0230, $C211, $C241],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $54]
}

dataStruct FramePopoi05: ActorBodyFrame, {
  header = $43,
  tile_words = [$C261, $C291, $0280, $3FF0, $02B0, $3FF0, $C2C1, $BFF1],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $04 },
    { packed_y = $04, packed_x = $79 }
  ],
  collision_bytes = [$00, $54]
}

dataStruct FramePopoi06: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $02E0, $BFF1, $C2F1, $3FF0, $0310, $3FF0, $0340, $C321, $C351],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $54]
}

dataStruct FramePopoi07: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $0390, $BFF1, $C3A1, $3FF0, $03C0, $3FF0, $03F0, $C3D1, $C401],
  block_offsets = [
    { packed_y = $EF, packed_x = $6C }, { packed_y = $EF, packed_x = $7C },
    { packed_y = $7F, packed_x = $6C }, { packed_y = $7F, packed_x = $7C }
  ],
  collision_bytes = [$00, $54]
}

dataStruct FramePopoi08: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $FFE1, $3FF0, $F4E1, $3FF0, $0450, $BFF1, $C463],
  block_offsets = [
    { packed_y = $F0, packed_x = $67 }, { packed_y = $F0, packed_x = $77 },
    { packed_y = $00, packed_x = $66 }, { packed_y = $00, packed_x = $76 }
  ],
  collision_bytes = [$4F, $54]
}

dataStruct FramePopoi09: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $04A0, $BFF1, $C4B1, $3FF0, $04D0, $BFF1, $C4E3],
  block_offsets = [
    { packed_y = $F0, packed_x = $67 }, { packed_y = $F0, packed_x = $77 },
    { packed_y = $00, packed_x = $67 }, { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$10, $54]
}

dataStruct FramePopoi0A: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $3840, $BFF1, $F851, $3FF0, $3870, $3FF0, $38A0, $F881, $F8B1],
  block_offsets = [
    { packed_y = $EE, packed_x = $6B }, { packed_y = $EE, packed_x = $7B },
    { packed_y = $7E, packed_x = $6B }, { packed_y = $7E, packed_x = $7B }
  ],
  collision_bytes = [$00, $54]
}

dataStruct FramePopoi0B: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $05A0, $BFF1, $C5B1, $3FF0, $05D0, $3FF0, $0600, $C5E1, $C611],
  block_offsets = [
    { packed_y = $EA, packed_x = $6C }, { packed_y = $EA, packed_x = $7C },
    { packed_y = $7A, packed_x = $6C }, { packed_y = $7A, packed_x = $7C }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi0C: ActorBodyFrame, {
  header = $43,
  tile_words = [$C631, $C661, $0650, $3FF0, $0680, $3FF0, $C691, $BFF1],
  block_offsets = [
    { packed_y = $F2, packed_x = $74 }, { packed_y = $F2, packed_x = $04 },
    { packed_y = $02, packed_x = $76 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi0D: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $06B0, $3FF0, $06E0, $C6C1, $C6F1, $3FF0, $0710, $BFF1, $C721,
    $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$81, $33]
}

dataStruct FramePopoi0E: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF1, $D171, $BFF1, $1190, $3FF0, $C451, $3FF0, $0480, $0470, $3FF0,
    $0490, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi0F: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF1, $C4A1, $BFF1, $04C0, $3FF0, $C4D1, $3FF0, $0500, $04F0, $3FF0,
    $0510, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi10: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0740, $3FF0, $0770, $C751, $C781, $3FF0, $07A0, $BFF1, $C7B1,
    $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$81, $33]
}

dataStruct FramePopoi11: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $3000, $3FF0, $3030, $F011, $F043, $BFF1],
  block_offsets = [
    { packed_y = $F5, packed_x = $6F }, { packed_y = $F5, packed_x = $7F },
    { packed_y = $85, packed_x = $7B }
  ]
}

dataStruct FramePopoi12: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $3080, $BFF1, $F093, $F0E1, $30D0, $BFF2],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $FF, packed_x = $78 }, { packed_y = $FF, packed_x = $08 }
  ]
}

dataStruct FramePopoi13: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $3100, $BFF1, $F113, $F161, $3150, $BFF2],
  block_offsets = [
    { packed_y = $EE, packed_x = $6D }, { packed_y = $EE, packed_x = $7D },
    { packed_y = $FE, packed_x = $75 }, { packed_y = $FE, packed_x = $05 }
  ]
}

dataStruct FramePopoi14: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3320, $3FF0, $33C0, $F331, $F3D4, $3410],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePopoi15: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3320, $3FF0, $3350, $F331, $F365],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePopoi16: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $FFE1, $3FF0, $F4E1, $3FF0, $0450, $BFF1, $C463],
  block_offsets = [
    { packed_y = $F0, packed_x = $67 }, { packed_y = $F0, packed_x = $77 },
    { packed_y = $00, packed_x = $66 }, { packed_y = $00, packed_x = $76 }
  ],
  collision_bytes = [$73, $54]
}

dataStruct FramePopoi17: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $04A0, $BFF1, $C4B1, $3FF0, $04D0, $BFF1, $C4E3],
  block_offsets = [
    { packed_y = $F0, packed_x = $67 }, { packed_y = $F0, packed_x = $77 },
    { packed_y = $00, packed_x = $67 }, { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$10, $54]
}

dataStruct FramePopoi18: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D061, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 },
    { packed_y = $06, packed_x = $78 }
  ],
  collision_bytes = [$00, $54]
}

dataStruct FramePopoi19: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D083],
  block_offsets = [
    { packed_y = $F8, packed_x = $73 }, { packed_y = $F8, packed_x = $03 },
    { packed_y = $08, packed_x = $77 }
  ],
  collision_bytes = [$10, $54]
}

dataStruct FramePopoi1A: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D5],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $53]
}

dataStruct FramePopoi1B: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D1, $D133],
  block_offsets = [
    { packed_y = $EE, packed_x = $70 }, { packed_y = $EE, packed_x = $00 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$00, $53]
}

dataStruct FramePopoi1C: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $11A0, $3FF0, $11D0, $D1B1, $D1E1],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$11, $54]
}

dataStruct FramePopoi1D: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $1200, $3FF0, $1210, $D1B1, $D221],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ],
  collision_bytes = [$11, $64]
}

dataStruct FramePopoi1E: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D241, $1020, $3FF0, $1050, $3FF0, $D261, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 },
    { packed_y = $06, packed_x = $78 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi1F: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D241, $1020, $3FF0, $1050, $3FF0, $D281, $D0A1],
  block_offsets = [
    { packed_y = $F4, packed_x = $73 }, { packed_y = $F4, packed_x = $03 },
    { packed_y = $04, packed_x = $77 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi20: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D1, $3FF0, $10F0, $3FF0, $1110, $D2A1, $1120, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi21: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D1, $3FF0, $1130, $3FF0, $1150, $D2C1, $1160, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi22: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $12E0, $3FF0, $1300, $12F0, $11C0, $D311],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoi23: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $1170, $BFF1, $D181, $3FF0, $12E0, $3FF0, $1210, $12F0, $11C0,
    $D331
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoi24: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D351, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 },
    { packed_y = $06, packed_x = $78 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi25: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D371, $D0A1],
  block_offsets = [
    { packed_y = $F4, packed_x = $73 }, { packed_y = $F4, packed_x = $03 },
    { packed_y = $04, packed_x = $77 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi26: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D2, $1390, $1110, $13A0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi27: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D1, $1130, $13B0, $1150, $13C0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi28: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $1170, $BFF1, $D181, $3FF0, $13D0, $3FF0, $13F0, $13E0, $11C0, $1400, $1320
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoi29: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $1170, $BFF1, $D181, $3FF0, $13D0, $3FF0, $1410, $13E0, $11C0, $1420, $1340
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoi2A: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $2BA0, $BFF1, $2BB0, $2790, $3FF0, $2BC0, $3FF0, $2BF0, $EBD1,
    $EC01
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePopoi2B: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $3FF0, $0740, $3FF0, $0770, $C751, $C781, $3FF0, $07A0, $BFF1, $C7B1,
    $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ],
  collision_bytes = [$81, $33]
}

dataStruct FramePopoi2C: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $02E0, $BFF1, $C2F1, $3FF0, $0310, $3FF0, $07D0, $C321, $C7E1],
  block_offsets = [
    { packed_y = $F3, packed_x = $6D }, { packed_y = $F3, packed_x = $7D },
    { packed_y = $03, packed_x = $6D }, { packed_y = $03, packed_x = $7D }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi2D: ActorBodyFrame, {
  header = $43,
  tile_words = [$C631, $C661, $0650, $3FF0, $0680, $3FF0, $C691, $BFF1],
  block_offsets = [
    { packed_y = $E9, packed_x = $74 }, { packed_y = $E9, packed_x = $04 },
    { packed_y = $F9, packed_x = $76 }
  ],
  collision_bytes = [$E0, $32]
}

dataStruct FramePopoi2E: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $2990, $BFF1, $E9A1, $3FF0, $29C0, $3FF0, $2A30, $EA11, $2A40, $2980],
  block_offsets = [
    { packed_y = $F3, packed_x = $6D }, { packed_y = $F3, packed_x = $7D },
    { packed_y = $03, packed_x = $6D }, { packed_y = $03, packed_x = $7D }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoi2F: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $05A0, $3FF0, $05D0, $C5B1, $C5E1, $3FF0, $0600, $BFF1, $C611, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $80, packed_x = $6C }, { packed_y = $80, packed_x = $7C }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoi30: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $3230, $BFF1, $F243, $F291, $3280, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi31: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $00B0, $00A0, $3FF0, $C0C1, $3FF0, $00E0, $3FF0, $0110, $F2B2, $0130],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi32: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $00B0, $00A0, $3FF0, $32E0, $00D0, $3FF0, $32F0, $3FF0, $0110, $3300, $0100, $3310,
    $0130
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6B }, { packed_y = $F0, packed_x = $7B },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi33: ActorBodyFrame, {
  header = $42,
  tile_words = [$D601, $D631, $1620, $3FF0, $D651],
  block_offsets = [{ packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }],
  collision_bytes = [$20, $46]
}

dataStruct FramePopoi34: ActorBodyFrame, {
  header = $03,
  tile_words = [$BFF1, $D673, $D6D1, $D6B1, $16F0, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $73 }, { packed_y = $FD, packed_x = $73 },
    { packed_y = $FD, packed_x = $03 }
  ]
}

dataStruct FramePopoi35: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $3520, $3FF0, $3550, $F531, $F563, $3FF0, $35B0, $35A0, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FramePopoi36: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $3520, $3FF0, $3550, $F531, $F561, $F5C1, $3FF0, $35F0, $35E0, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FramePopoi37: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $3520, $3FF0, $3550, $F531, $F561, $F601, $F631, $3620, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FramePopoi3A: ActorBodyFrame, {
  header = $24,
  tile_words = [$C002, $3660, $C002, $3660, $3FF0, $3670, $BFF2, $3670, $BFF1],
  block_offsets = [
    { packed_y = $FA, packed_x = $70 }, { packed_y = $FA, packed_x = $80 },
    { packed_y = $0A, packed_x = $70 }, { packed_y = $0A, packed_x = $80 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi3B: ActorBodyFrame, {
  header = $24,
  tile_words = [$C061, $F681, $C061, $F681, $3FF0, $36A0, $BFF2, $36A0, $BFF1],
  block_offsets = [
    { packed_y = $FD, packed_x = $70 }, { packed_y = $FD, packed_x = $80 },
    { packed_y = $0D, packed_x = $70 }, { packed_y = $0D, packed_x = $80 }
  ],
  collision_bytes = [$20, $32]
}

dataStruct FramePopoi3C: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $00B0, $00A0, $3FF0, $C0C2, $36B0, $F6D1, $36C0, $3FF0, $36F0,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F2, packed_x = $6A }, { packed_y = $F2, packed_x = $7A },
    { packed_y = $02, packed_x = $72 }, { packed_y = $02, packed_x = $02 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi3D: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $3230, $BFF1, $F243, $F291, $3280, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FramePopoi3E: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $3710, $3700, $3FF0, $F721, $3FF0, $3740, $BFF1, $F753],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $80, packed_x = $68 }, { packed_y = $80, packed_x = $78 }
  ]
}

dataStruct FramePopoi3F: ActorBodyFrame, {
  header = $02,
  tile_words = [$F791, $F7D1, $F7B1, $37F0, $3FF0],
  block_offsets = [{ packed_y = $80, packed_x = $6E }, { packed_y = $80, packed_x = $7E }]
}

dataStruct FramePopoiCaught: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF1, $C001, $BFF1, $C001, $F803, $F803],
  block_offsets = [
    { packed_y = $6A, packed_x = $70 }, { packed_y = $6A, packed_x = $80 },
    { packed_y = $7A, packed_x = $70 }, { packed_y = $7A, packed_x = $80 }
  ],
  collision_bytes = [$00, $54]
}

dataStruct FramePopoi41: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $0520, $BFF1, $C531, $3FF0, $0550, $3FF0, $0580, $C561, $0590, $0FB0],
  block_offsets = [
    { packed_y = $ED, packed_x = $6D }, { packed_y = $ED, packed_x = $7D },
    { packed_y = $FD, packed_x = $6D }, { packed_y = $FD, packed_x = $7D }
  ]
}

dataStruct FramePopoi42: ActorBodyFrame, {
  header = $43,
  tile_words = [$E901, $E931, $2920, $3FF0, $2950, $3FF0, $E961, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FramePopoi43: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $EA52, $BFF1, $2A80, $BFF1, $2A90, $BFF1, $EAA1, $FF81],
  block_offsets = [
    { packed_y = $ED, packed_x = $73 }, { packed_y = $ED, packed_x = $03 },
    { packed_y = $7D, packed_x = $6B }, { packed_y = $7D, packed_x = $7B }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FramePopoi44: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3100, $3FF0, $3130, $38D0, $3120, $F8E1, $F161, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $52]
}

dataStruct FramePopoi45: ActorBodyFrame, {
  header = $24,
  tile_words = [$E001, $E031, $2020, $3FF0, $E053, $BFF1, $2090, $BFF2],
  block_offsets = [
    { packed_y = $F6, packed_x = $77 }, { packed_y = $F6, packed_x = $07 },
    { packed_y = $06, packed_x = $77 }, { packed_y = $06, packed_x = $07 }
  ],
  collision_bytes = [$01, $32]
}

dataStruct FramePopoi46: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0A1, $BFF1, $E0C3, $3FF0, $2110, $2100, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F0, packed_x = $06 },
    { packed_y = $00, packed_x = $76 }, { packed_y = $00, packed_x = $06 }
  ],
  collision_bytes = [$01, $32]
}

dataStruct FramePopoi47: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $20A0, $BFF1, $E0B1, $3FF0, $20E0, $BFF1, $20F0, $2120, $2110, $2130],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoi48: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $E171, $E1A1, $2190, $3FF0, $21C0, $BFF1, $21D0, $3FF0, $21F0, $21E0,
    $BFF2
  ],
  block_offsets = [
    { packed_y = $F7, packed_x = $73 }, { packed_y = $F7, packed_x = $03 },
    { packed_y = $87, packed_x = $72 }, { packed_y = $87, packed_x = $02 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi49: ActorBodyFrame, {
  header = $23,
  tile_words = [$E181, $E1B1, $3FF0, $2170, $3FF0, $2220, $E1D2, $3FF0],
  block_offsets = [
    { packed_y = $F6, packed_x = $F4 }, { packed_y = $F6, packed_x = $84 },
    { packed_y = $86, packed_x = $F5 }
  ],
  collision_bytes = [$1F, $32]
}

dataStruct FramePopoi4A: ActorBodyFrame, {
  header = $23,
  tile_words = [$E181, $E1B1, $3FF0, $2170, $3FF0, $2220, $E201, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $F4 }, { packed_y = $F6, packed_x = $84 },
    { packed_y = $86, packed_x = $75 }
  ],
  collision_bytes = [$1F, $32]
}

dataStruct FramePopoi4B: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3440, $3420, $3FF0, $F451, $3FF0, $3470, $3FF0, $34A0, $F481,
    $F4B1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi4C: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $3460, $BFF1, $3420, $F441, $3490, $3FF0, $3510, $3FF0, $F471, $3FF0, $3500
  ],
  block_offsets = [
    { packed_y = $EE, packed_x = $F4 }, { packed_y = $EE, packed_x = $84 },
    { packed_y = $7E, packed_x = $F4 }, { packed_y = $7E, packed_x = $84 }
  ],
  collision_bytes = [$81, $32]
}

dataStruct FramePopoi4D: ActorBodyFrame, {
  header = $23,
  tile_words = [$F451, $F481, $3FF0, $34D0, $3FF0, $3430, $F501, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $FC }, { packed_y = $F6, packed_x = $8C },
    { packed_y = $06, packed_x = $FC }
  ],
  collision_bytes = [$01, $32]
}

dataStruct FramePopoi4E: ActorBodyFrame, {
  header = $24,
  tile_words = [$F951, $F981, $3970, $3FF0, $39A0, $3FF0, $F9B1, $BFF1, $F9D1, $BFF1],
  block_offsets = [
    { packed_y = $EE, packed_x = $75 }, { packed_y = $EE, packed_x = $05 },
    { packed_y = $FE, packed_x = $74 }, { packed_y = $FE, packed_x = $04 }
  ],
  collision_bytes = [$00, $25]
}

dataStruct FramePopoi4F: ActorBodyFrame, {
  header = $22,
  tile_words = [$F9F1, $FA31, $FA11, $FA51],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 }
  ],
  collision_bytes = [$01, $25]
}

dataStruct FramePopoi50: ActorBodyFrame, {
  header = $22,
  tile_words = [$FA71, $FAB1, $FA91, $FAD1],
  block_offsets = [
    { packed_y = $F7, packed_x = $74 }, { packed_y = $F7, packed_x = $04 }
  ],
  collision_bytes = [$00, $25]
}

dataStruct FramePopoi51: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3BB0, $3FF0, $3BC0, $3FF0, $3BB0, $3FF0, $3BC0, $3FF0, $3BD0, $BFF2, $3BD0, $BFF1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePopoi52: ActorBodyFrame, {
  header = $22,
  tile_words = [$FBE5, $BFF1],
  block_offsets = [
    { packed_y = $70, packed_x = $7C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePopoi53: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3C40, $3FF0, $3C50, $3FF0, $3C40, $3FF0, $3C50, $3FF0, $3C60, $BFF2, $3C60, $BFF1
  ],
  block_offsets = [
    { packed_y = $F2, packed_x = $70 }, { packed_y = $F2, packed_x = $80 },
    { packed_y = $82, packed_x = $70 }, { packed_y = $82, packed_x = $80 }
  ],
  collision_bytes = [$F0, $42]
}

dataStruct FramePopoi54: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3AF0, $BFF2, $3AF0, $3FF0, $3B00, $3FF0, $3B10, $3FF0, $3B00, $3FF0, $3B10
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePopoi55: ActorBodyFrame, {
  header = $22,
  tile_words = [$BFF1, $FB25],
  block_offsets = [
    { packed_y = $F0, packed_x = $7D }, { packed_y = $80, packed_x = $7D }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePopoi56: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3B80, $BFF2, $3B80, $3FF0, $3B90, $3FF0, $3BA0, $3FF0, $3B90, $3FF0, $3BA0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $70 }, { packed_y = $F1, packed_x = $80 },
    { packed_y = $81, packed_x = $70 }, { packed_y = $81, packed_x = $80 }
  ],
  collision_bytes = [$20, $42]
}

dataStruct FramePopoi57: ActorBodyFrame, {
  header = $23,
  tile_words = [$E321, $E3C1, $2340, $23B0, $E3E1, $F931, $3E40, $3FF0],
  block_offsets = [
    { packed_y = $F5, packed_x = $73 }, { packed_y = $F5, packed_x = $03 },
    { packed_y = $85, packed_x = $7B }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoi58: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $24B0, $3FF0, $24E0, $E4C1, $E4F3, $3FF0, $2530],
  block_offsets = [
    { packed_y = $F7, packed_x = $6D }, { packed_y = $F7, packed_x = $7D },
    { packed_y = $87, packed_x = $75 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoi59: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $25E0, $25D0, $3FF0, $E5F1, $3FF0, $2610, $BFF1, $3920, $2630, $F901],
  block_offsets = [
    { packed_y = $EC, packed_x = $68 }, { packed_y = $EC, packed_x = $78 },
    { packed_y = $FC, packed_x = $65 }, { packed_y = $FC, packed_x = $75 }
  ],
  collision_bytes = [$0F, $42]
}

dataStruct FramePopoi5A: ActorBodyFrame, {
  header = $24,
  tile_words = [$E321, $E351, $2340, $3FF0, $2370, $3FF0, $E381, $BFF1, $23A0, $BFF2],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $00 },
    { packed_y = $04, packed_x = $70 }, { packed_y = $04, packed_x = $00 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoi5B: ActorBodyFrame, {
  header = $23,
  tile_words = [$E321, $E3C1, $2340, $23B0, $E3E2, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$F1, $24]
}

dataStruct FramePopoi5C: ActorBodyFrame, {
  header = $24,
  tile_words = [$3FF0, $2410, $3FF0, $2440, $E421, $E451, $3FF0, $2470, $BFF1, $E482, $3FF0],
  block_offsets = [
    { packed_y = $F5, packed_x = $6E }, { packed_y = $F5, packed_x = $7E },
    { packed_y = $05, packed_x = $6E }, { packed_y = $05, packed_x = $7E }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoi5D: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $24B0, $3FF0, $24E0, $E4C1, $E4F3, $3FF0, $2530],
  block_offsets = [
    { packed_y = $F7, packed_x = $70 }, { packed_y = $F7, packed_x = $00 },
    { packed_y = $87, packed_x = $78 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi5E: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E541, $BFF1, $2560, $3FF0, $E571, $3FF0, $25B0, $E591, $25C0, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $70 }, { packed_y = $ED, packed_x = $00 },
    { packed_y = $7D, packed_x = $70 }, { packed_y = $7D, packed_x = $00 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoi5F: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $25E0, $25D0, $3FF0, $E5F1, $3FF0, $2610, $BFF1, $E623],
  block_offsets = [
    { packed_y = $EB, packed_x = $6A }, { packed_y = $EB, packed_x = $7A },
    { packed_y = $7B, packed_x = $68 }, { packed_y = $7B, packed_x = $78 }
  ],
  collision_bytes = [$F0, $32]
}

dataStruct FramePopoi60: ActorBodyFrame, {
  header = $24,
  tile_words = [$E321, $E351, $2340, $3FF0, $D831, $E381, $BFF1, $D811, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 },
    { packed_y = $86, packed_x = $74 }, { packed_y = $86, packed_x = $04 }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FramePopoi61: ActorBodyFrame, {
  header = $24,
  tile_words = [$D8D1, $D901, $18F0, $3FF0, $1920, $3FF0, $D8B1, $D891, $1950, $BFF2],
  block_offsets = [
    { packed_y = $F5, packed_x = $76 }, { packed_y = $F5, packed_x = $06 },
    { packed_y = $85, packed_x = $F6 }, { packed_y = $85, packed_x = $06 }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoi62: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $1980, $D871, $D851, $D9B1, $3FF0, $19F0, $D9D1, $1A00, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $6D }, { packed_y = $ED, packed_x = $7D },
    { packed_y = $FD, packed_x = $6D }, { packed_y = $FD, packed_x = $7D }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoi63: ActorBodyFrame, {
  header = $24,
  tile_words = [$D8D1, $D901, $18F0, $3FF0, $1920, $3FF0, $D931, $3FF0, $1960, $1950, $BFF2],
  block_offsets = [
    { packed_y = $F2, packed_x = $74 }, { packed_y = $F2, packed_x = $04 },
    { packed_y = $82, packed_x = $74 }, { packed_y = $82, packed_x = $04 }
  ],
  collision_bytes = [$10, $42]
}

dataStruct FramePopoi64: ActorBodyFrame, {
  header = $23,
  tile_words = [$D7E1, $D7A1, $1800, $3FF0, $D7C1, $3FF0, $1790, $BFF1],
  block_offsets = [
    { packed_y = $F5, packed_x = $72 }, { packed_y = $F5, packed_x = $02 },
    { packed_y = $85, packed_x = $76 }
  ],
  collision_bytes = [$02, $24]
}

dataStruct FramePopoi65: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $1980, $1970, $3FF0, $D993, $3FF0, $19F0, $D9D1, $1A00, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $6C }, { packed_y = $ED, packed_x = $7C },
    { packed_y = $FD, packed_x = $6C }, { packed_y = $FD, packed_x = $7C }
  ],
  collision_bytes = [$E0, $42]
}

dataStruct FramePopoi66: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $1A30, $3FF0, $DA11, $DA43, $1A90, $BFF1, $1A80, $BFF1],
  block_offsets = [
    { packed_y = $ED, packed_x = $EE }, { packed_y = $F5, packed_x = $FE },
    { packed_y = $FD, packed_x = $EE }, { packed_y = $85, packed_x = $FE }
  ],
  collision_bytes = [$0E, $24]
}

dataStruct FramePopoi67: ActorBodyFrame, {
  header = $03,
  tile_words = [$E901, $E931, $2920, $3FF0, $2950, $3FF0, $E961, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePopoi68: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $EA52, $BFF1, $2A80, $BFF1, $2A90, $BFF1, $EAA1, $FF81],
  block_offsets = [
    { packed_y = $ED, packed_x = $73 }, { packed_y = $ED, packed_x = $03 },
    { packed_y = $7D, packed_x = $6B }, { packed_y = $7D, packed_x = $7B }
  ]
}

dataStruct FramePopoi69: ActorBodyFrame, {
  header = $03,
  tile_words = [$3FF0, $3100, $3FF0, $3130, $38D0, $3120, $F8E1, $F161, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePopoi6A: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $1170, $BFF1, $0960, $1190, $3FF0, $0970, $3FF0, $09A0, $C981,
    $C9B1
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $6B }, { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi77: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $09D0, $1190, $3FF0, $0970, $3FF0, $09A0, $C9E3],
  block_offsets = [
    { packed_y = $F0, packed_x = $6B }, { packed_y = $F0, packed_x = $7B },
    { packed_y = $00, packed_x = $6B }, { packed_y = $00, packed_x = $7B }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi78: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF1, $D171, $BFF1, $0A20, $3FF0, $CA31, $3FF0, $0A60, $0A50, $3FF0,
    $CA71
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi79: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $0840, $BFF1, $D011, $3FF0, $0850, $3FF0, $0880, $C861, $0890, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi7A: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1000, $BFF1, $D011, $C8A1, $C8D1, $08C0, $3FF0, $08F0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi7B: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1000, $BFF1, $0900, $1020, $3FF0, $0910, $BFF1, $C923],
  block_offsets = [
    { packed_y = $F0, packed_x = $6D }, { packed_y = $F0, packed_x = $7D },
    { packed_y = $00, packed_x = $6A }, { packed_y = $00, packed_x = $7A }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi7C: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D2, $0A90, $D111, $0AA0, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $00, packed_x = $08 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi7D: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D1, $CAB1, $3FF0, $1110, $CAD1, $1120, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi7E: ActorBodyFrame, {
  header = $42,
  tile_words = [$BFF1, $CAF3, $1110, $0B30],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi7F: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $3C70, $3FF0, $3CA0, $FC81, $FCB3, $BFF1],
  block_offsets = [
    { packed_y = $FB, packed_x = $6F }, { packed_y = $FB, packed_x = $7F },
    { packed_y = $8B, packed_x = $77 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoi80: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $3D50, $BFF1, $FD61, $3FF0, $3D20, $3FF0, $3D00, $FD31, $3D10, $3CF0],
  block_offsets = [
    { packed_y = $F2, packed_x = $6D }, { packed_y = $F2, packed_x = $7D },
    { packed_y = $82, packed_x = $6D }, { packed_y = $82, packed_x = $7D }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoi81: ActorBodyFrame, {
  header = $23,
  tile_words = [$FC81, $FCB1, $3FF0, $3C70, $3FF0, $3CA0, $FCD1, $BFF1],
  block_offsets = [
    { packed_y = $EE, packed_x = $F4 }, { packed_y = $EE, packed_x = $84 },
    { packed_y = $FE, packed_x = $FC }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePopoi82: ActorBodyFrame, {
  header = $24,
  tile_words = [$3D70, $3FF0, $3D40, $3FF0, $FD51, $FD21, $3CF0, $BFF2, $FD01, $BFF1],
  block_offsets = [
    { packed_y = $EF, packed_x = $ED }, { packed_y = $EF, packed_x = $FD },
    { packed_y = $FF, packed_x = $ED }, { packed_y = $FF, packed_x = $FD }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePopoi83: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3D80, $BFF2, $3D80, $3FF0, $3D90, $3FF0, $3DA0, $3FF0, $3D90,
    $3FF0, $3DA0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoi84: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3DB0, $BFF2, $3DB0, $3FF0, $3DC0, $3FF0, $3DD0, $3FF0, $3DC0,
    $3FF0, $3DD0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePopoi85: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3DE0, $BFF2, $3DE0, $3FF0, $3DF0, $3FF0, $3E00, $3FF0, $3DF0,
    $3FF0, $3E00
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePopoi86: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $3E10, $BFF2, $3E10, $3FF0, $3E20, $3FF0, $3E30, $3FF0, $3E20,
    $3FF0, $3E30
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePopoi87: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3DE0, $3FF0, $3DF0, $3FF0, $3DE0, $3FF0, $3DF0, $3FF0, $3E00,
    $BFF2, $3E00, $BFF1
  ],
  block_offsets = [
    { packed_y = $EB, packed_x = $70 }, { packed_y = $EB, packed_x = $80 },
    { packed_y = $FB, packed_x = $70 }, { packed_y = $FB, packed_x = $80 }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePopoi88: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3E10, $3FF0, $3E20, $3FF0, $3E10, $3FF0, $3E20, $3FF0, $3E30,
    $BFF2, $3E30, $BFF1
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $70 }, { packed_y = $EC, packed_x = $80 },
    { packed_y = $FC, packed_x = $70 }, { packed_y = $FC, packed_x = $80 }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePopoi89: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3D80, $3FF0, $3D90, $3FF0, $3D80, $3FF0, $3D90, $3FF0, $3DA0,
    $BFF2, $3DA0, $BFF1
  ],
  block_offsets = [
    { packed_y = $ED, packed_x = $70 }, { packed_y = $ED, packed_x = $80 },
    { packed_y = $FD, packed_x = $70 }, { packed_y = $FD, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePopoi8A: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $3FF0, $3DB0, $3FF0, $3DC0, $3FF0, $3DB0, $3FF0, $3DC0, $3FF0, $3DD0,
    $BFF2, $3DD0, $BFF1
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $70 }, { packed_y = $EC, packed_x = $80 },
    { packed_y = $FC, packed_x = $70 }, { packed_y = $FC, packed_x = $80 }
  ],
  collision_bytes = [$80, $33]
}

dataStruct FramePopoi8B: ActorBodyFrame, {
  header = $23,
  tile_words = [$E0A1, $E0E1, $20C0, $1B80, $DB61, $3FF0, $2110, $BFF1],
  block_offsets = [
    { packed_y = $F8, packed_x = $77 }, { packed_y = $F8, packed_x = $07 },
    { packed_y = $08, packed_x = $77 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoi8C: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2170, $BFF1, $E183, $3FF0, $1B40, $21C0, $3FF0, $1B50, $3FF0],
  block_offsets = [
    { packed_y = $F2, packed_x = $6B }, { packed_y = $F2, packed_x = $7B },
    { packed_y = $02, packed_x = $73 }, { packed_y = $02, packed_x = $03 }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePopoi8D: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1AA0, $3FF0, $1AF0, $DB21, $DB01, $DAD1, $DAB1],
  block_offsets = [
    { packed_y = $EE, packed_x = $71 }, { packed_y = $EE, packed_x = $01 },
    { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$F0, $33]
}

dataStruct FramePopoi8E: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $0B40, $3FF0, $0B70, $CB51, $D311],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi8F: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $0B80, $3FF0, $0BB0, $CB91, $CBC1],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi90: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $0BE0, $3FF0, $0BB0, $CB91, $CBC1],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi91: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $D031, $1020, $3FF0, $1050, $3FF0, $D351, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 },
    { packed_y = $06, packed_x = $78 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi92: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $0BF0, $1040, $1020, $3FF0, $1050, $3FF0, $D371, $D0A1],
  block_offsets = [
    { packed_y = $F4, packed_x = $75 }, { packed_y = $F4, packed_x = $05 },
    { packed_y = $04, packed_x = $78 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi93: ActorBodyFrame, {
  header = $43,
  tile_words = [$D001, $0BF0, $1040, $0C10, $3FF0, $1050, $3FF0, $D371, $D0A1],
  block_offsets = [
    { packed_y = $F4, packed_x = $76 }, { packed_y = $F4, packed_x = $06 },
    { packed_y = $04, packed_x = $78 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoi94: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D5],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi95: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D2, $0C20, $1110, $1160],
  block_offsets = [
    { packed_y = $F2, packed_x = $6D }, { packed_y = $F2, packed_x = $7D },
    { packed_y = $02, packed_x = $76 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi96: ActorBodyFrame, {
  header = $43,
  tile_words = [$BFF2, $10C0, $BFF1, $D0D2, $0C30, $1110, $1160],
  block_offsets = [
    { packed_y = $F2, packed_x = $6D }, { packed_y = $F2, packed_x = $7D },
    { packed_y = $02, packed_x = $76 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoi97: ActorBodyFrame, {
  header = $23,
  tile_words = [$E664, $3FF0, $26D0, $3FF0, $E6B1, $3FF0, $26E0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F8, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }
  ],
  collision_bytes = [$8F, $32]
}

dataStruct FramePopoi98: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $26F0, $BFF1, $E701, $3FF0, $2720, $3FF0, $2750, $E731, $E761],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$21, $33]
}

dataStruct FramePopoi99: ActorBodyFrame, {
  header = $22,
  tile_words = [$E2B6, $3FF0],
  block_offsets = [
    { packed_y = $EC, packed_x = $78 }, { packed_y = $FC, packed_x = $78 }
  ],
  collision_bytes = [$F0, $32]
}

dataStruct FramePopoi9A: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF2, $2140, $BFF2, $E142, $E231],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoi9B: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E871, $2860, $3FF0, $2890, $3FF0, $E8A1, $3FF0, $28E0, $E8C1, $28F0, $3FF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $EF, packed_x = $08 },
    { packed_y = $7F, packed_x = $78 }, { packed_y = $7F, packed_x = $08 }
  ],
  collision_bytes = [$01, $33]
}

dataStruct FramePopoi9C: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $E0A2, $3FF0, $1780, $E0D2, $3FF0, $2110],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F8, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoi9D: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E0A1, $BFF1, $20C0, $3FF0, $E0E1, $3FF0, $E111, $3FF0, $2130, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoi9E: ActorBodyFrame, {
  header = $23,
  tile_words = [$E901, $E931, $2920, $3FF0, $2950, $3FF0, $E961, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F0, packed_x = $06 },
    { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$81, $32]
}

dataStruct FramePopoi9F: ActorBodyFrame, {
  header = $23,
  tile_words = [$E991, $E9C1, $29B0, $3FF0, $29E0, $3FF0, $29F0, $BFF2],
  block_offsets = [
    { packed_y = $F6, packed_x = $73 }, { packed_y = $F6, packed_x = $03 },
    { packed_y = $06, packed_x = $7E }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoiA0: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E991, $BFF1, $2A00, $3FF0, $29C0, $2A10, $EA31, $2A20, $3FF0, $2980, $3FF0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $6D }, { packed_y = $F1, packed_x = $7D },
    { packed_y = $01, packed_x = $6D }, { packed_y = $01, packed_x = $7D }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePopoiA1: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $EA53, $3FF0, $2AB0, $3FF0, $EA91, $3FF0, $2AC0],
  block_offsets = [
    { packed_y = $EB, packed_x = $6E }, { packed_y = $F3, packed_x = $7E },
    { packed_y = $7B, packed_x = $6E }
  ],
  collision_bytes = [$8F, $32]
}

dataStruct FramePopoiA2: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $EA71, $3FF0, $2A60, $3FF0, $2A90, $EAE2, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $7F }, { packed_y = $F5, packed_x = $6F },
    { packed_y = $7D, packed_x = $7F }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiA3: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2B10, $BFF1, $EB21, $3FF0, $2B40, $3FF0, $2B70, $EB51, $EB81],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoiA4: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2BA0, $BFF1, $2BB0, $2790, $3FF0, $2BC0, $3FF0, $2BF0, $EBD1, $EC01],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$21, $32]
}

dataStruct FramePopoiA5: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2BA0, $BFF1, $2BB0, $2790, $3FF0, $2C20, $3FF0, $2C50, $EC31, $EC61],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ],
  collision_bytes = [$21, $33]
}

dataStruct FramePopoiA6: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2C80, $BFF1, $EC91, $3FF0, $2CB0, $3FF0, $2CE0, $ECC1, $ECF1],
  block_offsets = [
    { packed_y = $ED, packed_x = $77 }, { packed_y = $ED, packed_x = $07 },
    { packed_y = $7D, packed_x = $74 }, { packed_y = $7D, packed_x = $04 }
  ],
  collision_bytes = [$02, $33]
}

dataStruct FramePopoiA7: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $D001, $BFF1, $2D10, $3FF0, $ED21, $3FF0, $2D50, $2D40, $3FF0, $2D60, $3FF0
  ],
  block_offsets = [
    { packed_y = $F3, packed_x = $6C }, { packed_y = $F3, packed_x = $7C },
    { packed_y = $03, packed_x = $6C }, { packed_y = $03, packed_x = $7C }
  ],
  collision_bytes = [$28, $33]
}

dataStruct FramePopoiA8: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $D001, $BFF1, $2D10, $3FF0, $2D20, $2D70, $3FF0, $2D90, $2D80, $3FF0, $2DA0, $3FF0
  ],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $00 },
    { packed_y = $04, packed_x = $71 }, { packed_y = $04, packed_x = $01 }
  ],
  collision_bytes = [$28, $33]
}

dataStruct FramePopoiA9: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $D001, $BFF1, $2DB0, $3FF0, $2D20, $2DC0, $3FF0, $2850, $2DD0, $3FF0, $2DE0, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoiAA: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $EA71, $3FF0, $2A60, $3FF0, $EA91, $2E50, $2B00, $3FF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $7F }, { packed_y = $F7, packed_x = $6F },
    { packed_y = $7F, packed_x = $7F }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoiAB: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2860, $EDF1, $BFF1, $2E10, $3FF0, $EE21, $3FF0, $2E40],
  block_offsets = [
    { packed_y = $EA, packed_x = $6F }, { packed_y = $EA, packed_x = $7F },
    { packed_y = $7A, packed_x = $73 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiAC: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $2840, $2E00, $BFF1, $2E10, $3FF0, $EE21, $3FF0, $2E40],
  block_offsets = [
    { packed_y = $EB, packed_x = $71 }, { packed_y = $EB, packed_x = $01 },
    { packed_y = $7B, packed_x = $75 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiAD: ActorBodyFrame, {
  header = $23,
  tile_words = [$2870, $EE62, $2890, $3FF0, $E8C3, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $7A }
  ],
  collision_bytes = [$81, $32]
}

dataStruct FramePopoiAE: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF1, $E001, $BFF1, $2020, $3FF0, $E031, $E071, $E051, $2090, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $F0, packed_x = $0A },
    { packed_y = $00, packed_x = $7A }, { packed_y = $00, packed_x = $0A }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoiAF: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2BA0, $BFF1, $2BB0, $2790, $3FF0, $2BC0, $3FF0, $2BF0, $EBD1,
    $EC01
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$21, $32]
}

dataStruct FramePopoiB0: ActorBodyFrame, {
  header = $22,
  tile_words = [$E2B6, $3FF0],
  block_offsets = [
    { packed_y = $EE, packed_x = $78 }, { packed_y = $7E, packed_x = $78 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiB1: ActorBodyFrame, {
  header = $23,
  tile_words = [$E991, $29C0, $2EB0, $29B0, $3FF0, $29E0, $3FF0, $EE91, $BFF1],
  block_offsets = [
    { packed_y = $F3, packed_x = $70 }, { packed_y = $F3, packed_x = $00 },
    { packed_y = $03, packed_x = $72 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoiB2: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E991, $BFF1, $2A00, $3FF0, $29C0, $2A10, $EA31, $2A20, $3FF0, $2980, $3FF0
  ],
  block_offsets = [
    { packed_y = $F3, packed_x = $6D }, { packed_y = $F3, packed_x = $7D },
    { packed_y = $03, packed_x = $6D }, { packed_y = $03, packed_x = $7D }
  ],
  collision_bytes = [$28, $33]
}

dataStruct FramePopoiB3: ActorBodyFrame, {
  header = $22,
  tile_words = [$EEC5, $3FF0, $2F20],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $7E, packed_x = $73 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiB4: ActorBodyFrame, {
  header = $23,
  tile_words = [$EA61, $2A90, $2F30, $2A80, $3FF0, $2F40, $3FF0, $2B00, $2F50, $BFF1],
  block_offsets = [
    { packed_y = $EE, packed_x = $73 }, { packed_y = $EE, packed_x = $03 },
    { packed_y = $7E, packed_x = $7B }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiB5: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $2B10, $BFF1, $EB21, $3FF0, $2B40, $3FF0, $2B70, $EF61, $EB81],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoiB6: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $EBA3, $2790, $3FF0, $2BE0, $3FF0, $EF81, $BFF1, $2FA0, $3FF0, $2FB0,
    $3FF0
  ],
  block_offsets = [
    { packed_y = $F5, packed_x = $75 }, { packed_y = $F5, packed_x = $05 },
    { packed_y = $05, packed_x = $72 }, { packed_y = $05, packed_x = $02 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoiB7: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2BA0, $BFF1, $2BB0, $2790, $3FF0, $2FC0, $3FF0, $2C50, $2FD0,
    $2C40, $2FE0, $2C70
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $73 }, { packed_y = $F0, packed_x = $03 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoiB8: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2000, $BFF1, $E011, $3FF0, $2030, $3FF0, $2800, $2040, $2830,
    $E811
  ],
  block_offsets = [
    { packed_y = $ED, packed_x = $74 }, { packed_y = $ED, packed_x = $04 },
    { packed_y = $7D, packed_x = $74 }, { packed_y = $7D, packed_x = $04 }
  ],
  collision_bytes = [$02, $33]
}

dataStruct FramePopoiB9: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E991, $BFF1, $29B0, $3FF0, $29C0, $2A10, $EA31, $2A20, $3FF0,
    $2980, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ],
  collision_bytes = [$18, $33]
}

dataStruct FramePopoiBA: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2990, $3FF0, $29C0, $E9A1, $2EB0, $29E0, $EE91, $BFF1],
  block_offsets = [
    { packed_y = $F9, packed_x = $6D }, { packed_y = $F9, packed_x = $7D },
    { packed_y = $09, packed_x = $77 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FramePopoiBB: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $2900, $3FF0, $2930, $E7E1, $E7C1, $E7A1, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $75 }, { packed_y = $F6, packed_x = $05 },
    { packed_y = $06, packed_x = $05 }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoiBC: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF2, $2A60, $BFF1, $EA71, $3FF0, $1FC0, $3FF0, $1F00, $DFD1, $1F10,
    $1FB0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6E }, { packed_y = $F0, packed_x = $7E },
    { packed_y = $00, packed_x = $6E }, { packed_y = $00, packed_x = $7E }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoiBD: ActorBodyFrame, {
  header = $23,
  tile_words = [$DF81, $DF61, $3FF0, $1F20, $BFF1, $DF41, $BFF1],
  block_offsets = [
    { packed_y = $F7, packed_x = $78 }, { packed_y = $F7, packed_x = $88 },
    { packed_y = $07, packed_x = $7B }
  ],
  collision_bytes = [$11, $32]
}

dataStruct FramePopoiBE: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1F20, $BFF1, $DF81, $DF61, $DF41, $BFF1],
  block_offsets = [
    { packed_y = $F7, packed_x = $67 }, { packed_y = $F7, packed_x = $F7 },
    { packed_y = $07, packed_x = $77 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiBF: ActorBodyFrame, {
  header = $23,
  tile_words = [$E901, $E931, $2920, $3FF0, $2950, $3FF0, $E961, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiC0: ActorBodyFrame, {
  header = $23,
  tile_words = [$2900, $1EE0, $E931, $1EF0, $3FF0, $1ED0, $3FF0, $E961, $BFF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiC1: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $DF91, $1E60, $3FF0, $1E50, $3FF0, $DF61, $2780, $22A0],
  block_offsets = [
    { packed_y = $ED, packed_x = $F0 }, { packed_y = $ED, packed_x = $00 },
    { packed_y = $7D, packed_x = $F8 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiC2: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $DF91, $1E40, $3FF0, $1E30, $3FF0, $DF61, $2780, $22A0],
  block_offsets = [
    { packed_y = $ED, packed_x = $F0 }, { packed_y = $ED, packed_x = $00 },
    { packed_y = $7D, packed_x = $F8 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiC3: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E871, $2860, $3FF0, $2890, $3FF0, $E8A1, $3FF0, $28E0, $E8C1, $28F0, $3FF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $6D }, { packed_y = $EF, packed_x = $7D },
    { packed_y = $7F, packed_x = $6D }, { packed_y = $7F, packed_x = $7D }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiC4: ActorBodyFrame, {
  header = $24,
  tile_words = [
    $BFF1, $E871, $1EC0, $3FF0, $2890, $3FF0, $E8A1, $3FF0, $28E0, $E8C1, $28F0, $3FF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $6D }, { packed_y = $EF, packed_x = $7D },
    { packed_y = $7F, packed_x = $6D }, { packed_y = $7F, packed_x = $7D }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiC5: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $1170, $BFF1, $D181, $3FF0, $1E10, $3FF0, $1DE0, $1E20, $11C0, $DDF1],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoiC6: ActorBodyFrame, {
  header = $24,
  tile_words = [$BFF2, $1DB0, $BFF1, $DDC1, $3FF0, $1D80, $DD41, $DD91, $DD61],
  block_offsets = [
    { packed_y = $F0, packed_x = $75 }, { packed_y = $F0, packed_x = $05 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ],
  collision_bytes = [$12, $33]
}

dataStruct FramePopoiC7: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1D30, $DD11, $3FF0, $1D30, $DD11, $1D00, $1CF0, $DCD1],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $80 },
    { packed_y = $84, packed_x = $78 }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoiC8: ActorBodyFrame, {
  header = $23,
  tile_words = [$3FF0, $1D30, $DD11, $3FF0, $1D30, $DD11, $DCB1, $DC91],
  block_offsets = [
    { packed_y = $F7, packed_x = $72 }, { packed_y = $F7, packed_x = $82 },
    { packed_y = $87, packed_x = $7A }
  ],
  collision_bytes = [$20, $33]
}

dataStruct FramePopoiC9: ActorBodyFrame, {
  header = $23,
  tile_words = [$BFF1, $DC71, $DC41, $DC11, $1C60, $3FF0, $1C30, $3FF0],
  block_offsets = [
    { packed_y = $ED, packed_x = $7E }, { packed_y = $7D, packed_x = $76 },
    { packed_y = $7D, packed_x = $06 }
  ],
  collision_bytes = [$01, $32]
}

dataStruct FramePopoiCA: ActorBodyFrame, {
  header = $22,
  tile_words = [$DBF1, $DBD1, $DBB1, $DB91],
  block_offsets = [
    { packed_y = $ED, packed_x = $7E }, { packed_y = $7D, packed_x = $7E }
  ],
  collision_bytes = [$02, $32]
}

dataStruct FramePopoiCC: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $3E70, $BFF1, $FE81, $3FF0, $3EA0, $3FF0, $3ED0, $FEB1, $FEE1],
  block_offsets = [
    { packed_y = $F0, packed_x = $69 }, { packed_y = $F0, packed_x = $79 },
    { packed_y = $00, packed_x = $69 }, { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FramePopoiCD: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF1, $C001, $BFF1, $C002, $0800, $C041, $0020, $0800, $C041],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FramePopoiCE: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0F70, $0810, $0F80, $0820, $0F70, $0810, $0F80, $0820, $C371, $C421, $C371, $C421
  ],
  block_offsets = [
    { packed_y = $F7, packed_x = $70 }, { packed_y = $F7, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FramePopoiCF: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BFF1, $0000, $0830, $BFF1, $0000, $0830, $0020, $0C00, $C041, $0020, $0C00, $C041
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FramePopoiD0: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BFF1, $0F70, $0810, $BFF1, $0F70, $0810, $0F80, $0440, $C421, $0F80, $0440, $C421
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FramePopoiD1: ActorBodyFrame, {
  header = $02,
  tile_words = [$FF03, $FF03],
  block_offsets = [
    { packed_y = $F2, packed_x = $70 }, { packed_y = $F2, packed_x = $80 }
  ]
}

dataStruct FramePopoiD2: ActorBodyFrame, {
  header = $02,
  tile_words = [$FF41, $3F20, $3F60, $FF41, $3F20, $3F60],
  block_offsets = [
    { packed_y = $F2, packed_x = $70 }, { packed_y = $F2, packed_x = $80 }
  ]
}

dataStruct FramePopoiD3: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF1, $01F0, $BFF2, $C1D1, $0220, $3FF0, $0250, $3FF0, $C201, $C231],
  block_offsets = [
    { packed_y = $F0, packed_x = $EC }, { packed_y = $F0, packed_x = $FC },
    { packed_y = $00, packed_x = $EC }, { packed_y = $00, packed_x = $FC }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoiD4: ActorBodyFrame, {
  header = $44,
  tile_words = [$0160, $3FF0, $0190, $3FF0, $C141, $C171, $01C0, $BFF2, $C1A1, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $EB }, { packed_y = $F6, packed_x = $FB },
    { packed_y = $06, packed_x = $EB }, { packed_y = $06, packed_x = $FB }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoiD5: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF1, $C5B1, $BFF2, $05A0, $C5E1, $C611, $3FF0, $05D0, $3FF0, $0600],
  block_offsets = [
    { packed_y = $EA, packed_x = $F4 }, { packed_y = $EA, packed_x = $84 },
    { packed_y = $7A, packed_x = $F4 }, { packed_y = $7A, packed_x = $84 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiD6: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3320, $3FF0, $3350, $F331, $F365],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $79 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FramePopoiD7: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3320, $3FF0, $33C0, $F331, $F3D4, $3410],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $77 }
  ],
  collision_bytes = [$80, $52]
}

dataStruct FramePopoiD8: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $15F0, $D701, $3FF0, $15F0, $D701, $3FF0, $1720, $BFF2, $1720, $BFF1],
  block_offsets = [
    { packed_y = $F2, packed_x = $70 }, { packed_y = $F2, packed_x = $80 },
    { packed_y = $82, packed_x = $70 }, { packed_y = $82, packed_x = $80 }
  ],
  collision_bytes = [$80, $32]
}

dataStruct FramePopoiD9: ActorBodyFrame, {
  header = $43,
  tile_words = [$F321, $F351, $3340, $3FF0, $3370, $3FF0, $D761, $BFF1],
  block_offsets = [
    { packed_y = $F6, packed_x = $74 }, { packed_y = $F6, packed_x = $04 },
    { packed_y = $06, packed_x = $77 }
  ],
  collision_bytes = [$10, $32]
}

dataStruct FramePopoiDA: ActorBodyFrame, {
  header = $43,
  tile_words = [$3FF0, $3320, $3FF0, $33C0, $F331, $F3D1, $D731, $3FF0, $1750],
  block_offsets = [
    { packed_y = $F2, packed_x = $6C }, { packed_y = $F2, packed_x = $7C },
    { packed_y = $02, packed_x = $78 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiDB: ActorBodyFrame, {
  header = $44,
  tile_words = [
    $BFF2, $00B0, $00A0, $3FF0, $C0C1, $3FF0, $00E0, $3FF0, $0110, $F2B2,
    $0130
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$10, $33]
}

dataStruct FramePopoiDC: ActorBodyFrame, {
  header = $44,
  tile_words = [$BFF1, $F841, $BFF1, $3860, $3FF0, $FFA1, $F8A1, $FFC1, $38C0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ],
  collision_bytes = [$11, $33]
}

dataStruct FramePopoiDD: ActorBodyFrame, {
  header = $44,
  tile_words = [$3FF0, $15F0, $D701, $3FF0, $15F0, $D701, $3FF0, $1720, $BFF2, $1720, $BFF1],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $80 },
    { packed_y = $84, packed_x = $70 }, { packed_y = $84, packed_x = $80 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FramePopoiDE: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0C40, $3FF0, $0C70, $CC51, $CC81, $0CB0, $0CA0, $BFF1, $CCC1, $BFF1],
  block_offsets = [
    { packed_y = $F8, packed_x = $6F }, { packed_y = $F8, packed_x = $7F },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $00 }
  ]
}

dataStruct FramePopoiDF: ActorBodyFrame, {
  header = $04,
  tile_words = [$CC51, $CC81, $3FF0, $0C40, $3FF0, $0C70, $CCC1, $BFF1, $0CB0, $0CA0, $BFF1],
  block_offsets = [
    { packed_y = $F8, packed_x = $F1 }, { packed_y = $F8, packed_x = $81 },
    { packed_y = $08, packed_x = $F0 }, { packed_y = $08, packed_x = $80 }
  ]
}

dataStruct FramePopoiE0: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0D00, $3FF0, $0D30, $CD11, $CD41, $3FF0, $0090, $BFF2, $0090, $BFF1],
  block_offsets = [
    { packed_y = $F8, packed_x = $6D }, { packed_y = $F8, packed_x = $7D },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $80 }
  ]
}

dataStruct FramePopoiE1: ActorBodyFrame, {
  header = $04,
  tile_words = [$CD11, $CD41, $3FF0, $0D00, $3FF0, $0D30, $3FF0, $0090, $BFF2, $0090, $BFF1],
  block_offsets = [
    { packed_y = $F8, packed_x = $F3 }, { packed_y = $F8, packed_x = $83 },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $80 }
  ]
}

dataStruct FramePopoiE2: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BFF1, $CD61, $BFF1, $0D80, $3FF0, $CD91, $0CE0, $0120, $0DB0, $3FF0, $0130, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FramePopoiE3: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BFF1, $CDC1, $BFF1, $0DE0, $3FF0, $CE01, $0E30, $0CF0, $0E20, $3FF0, $0DF0, $3FF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FramePopoiE4: ActorBodyFrame, {
  header = $04,
  tile_words = [$CE43, $CE43, $C041, $BFF1, $C041, $BFF1],
  block_offsets = [
    { packed_y = $F9, packed_x = $70 }, { packed_y = $F9, packed_x = $80 },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $80 }
  ]
}

dataStruct FramePopoiE5: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BFF1, $CE81, $BFF1, $CE81, $3FF0, $0EA0, $3FF0, $0EB0, $3FF0, $0EA0, $3FF0, $0EB0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FramePopoiE6: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $0EC0, $BFF1, $CED1, $3FF0, $0EF0, $3FF0, $0F20, $CF01, $CF31],
  block_offsets = [
    { packed_y = $F0, packed_x = $6C }, { packed_y = $F0, packed_x = $7C },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ]
}

dataStruct FramePygmyRandi00: ActorBodyFrame, {
  header = $41,
  tile_words = [$C001, $C101],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$10, $22]
}

dataStruct FramePygmyRandi01: ActorBodyFrame, {
  header = $41,
  tile_words = [$C021, $C121],
  block_offsets = [{ packed_y = $00, packed_x = $F8 }],
  collision_bytes = [$10, $22]
}

dataStruct FramePygmyRandi02: ActorBodyFrame, {
  header = $41,
  tile_words = [$C041, $C141],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$10, $22]
}

dataStruct FramePygmyRandi03: ActorBodyFrame, {
  header = $41,
  tile_words = [$C001, $C061],
  block_offsets = [{ packed_y = $7D, packed_x = $F9 }],
  collision_bytes = [$10, $22]
}

dataStruct FramePygmyRandi04: ActorBodyFrame, {
  header = $41,
  tile_words = [$C021, $C161],
  block_offsets = [{ packed_y = $7D, packed_x = $F7 }],
  collision_bytes = [$10, $22]
}

dataStruct FramePygmyRandi05: ActorBodyFrame, {
  header = $41,
  tile_words = [$C081, $C181],
  block_offsets = [{ packed_y = $7D, packed_x = $79 }],
  collision_bytes = [$11, $22]
}

dataStruct FramePygmyRandi06: ActorBodyFrame, {
  header = $01,
  tile_words = [$0000, $00F0, $C1C1],
  block_offsets = [
    { packed_y = $04, packed_x = $FA }
  ]
}

dataStruct FramePygmyRandi07: ActorBodyFrame, {
  header = $02,
  tile_words = [$9C71, $00C0, $1C70, $C0D1, $C121],
  block_offsets = [
    { packed_y = $6E, packed_x = $F3 }, { packed_y = $7E, packed_x = $F7 }
  ]
}

dataStruct FramePygmyRandi08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C081, $C181, $0220, $9C72],
  block_offsets = [{ packed_y = $00, packed_x = $7B }, { packed_y = $02, packed_x = $0B }]
}

dataStruct FramePygmyRandi09: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C231, $1C70, $0250, $9C71],
  block_offsets = [
    { packed_y = $05, packed_x = $FF }, { packed_y = $15, packed_x = $FF }
  ]
}

dataStruct FramePygmyRandi0A: ActorBodyFrame, {
  header = $02,
  tile_words = [$9C72, $00C0, $C0A1, $C1A1],
  block_offsets = [
    { packed_y = $70, packed_x = $F7 }, { packed_y = $00, packed_x = $73 }
  ]
}

dataStruct FramePygmyRandi0B: ActorBodyFrame, {
  header = $02,
  tile_words = [$9C71, $0200, $1C70, $C081, $C1E1],
  block_offsets = [{ packed_y = $7E, packed_x = $0C }, { packed_y = $00, packed_x = $7C }]
}

dataStruct FramePygmyRandi0C: ActorBodyFrame, {
  header = $01,
  tile_words = [$9C73],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPrimm00: ActorBodyFrame, {
  header = $41,
  tile_words = [$C001, $C101],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPrimm01: ActorBodyFrame, {
  header = $41,
  tile_words = [$C021, $C121],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPrimm02: ActorBodyFrame, {
  header = $41,
  tile_words = [$C041, $C141],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPrimm03: ActorBodyFrame, {
  header = $41,
  tile_words = [$C001, $C061],
  block_offsets = [{ packed_y = $7D, packed_x = $F9 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPrimm04: ActorBodyFrame, {
  header = $41,
  tile_words = [$C021, $C161],
  block_offsets = [{ packed_y = $7D, packed_x = $F7 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPrimm05: ActorBodyFrame, {
  header = $41,
  tile_words = [$C081, $C181],
  block_offsets = [{ packed_y = $7D, packed_x = $79 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPrimm06: ActorBodyFrame, {
  header = $01,
  tile_words = [$0000, $00C0, $C1C1],
  block_offsets = [
    { packed_y = $06, packed_x = $77 }
  ]
}

dataStruct FramePygmyPrimm07: ActorBodyFrame, {
  header = $02,
  tile_words = [$9A12, $00E0, $0020, $01E0, $C121],
  block_offsets = [
    { packed_y = $6C, packed_x = $FA }, { packed_y = $7C, packed_x = $F8 }
  ]
}

dataStruct FramePygmyPrimm08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C081, $C181, $00D0, $9A12],
  block_offsets = [{ packed_y = $00, packed_x = $7D }, { packed_y = $02, packed_x = $0D }]
}

dataStruct FramePygmyPrimm09: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C211, $1A10, $0230, $9A11],
  block_offsets = [
    { packed_y = $06, packed_x = $FB }, { packed_y = $16, packed_x = $FB }
  ]
}

dataStruct FramePygmyPrimm0A: ActorBodyFrame, {
  header = $02,
  tile_words = [$9A11, $0240, $1A10, $0020, $C252],
  block_offsets = [
    { packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $74 }
  ]
}

dataStruct FramePygmyPrimm0B: ActorBodyFrame, {
  header = $02,
  tile_words = [$9A11, $0200, $1A10, $C081, $00F0, $01F0],
  block_offsets = [{ packed_y = $7E, packed_x = $0C }, { packed_y = $00, packed_x = $7C }]
}

dataStruct FramePygmyPrimm0C: ActorBodyFrame, {
  header = $01,
  tile_words = [$C283],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPrimm0D: ActorBodyFrame, {
  header = $01,
  tile_words = [$C283],
  block_offsets = [
    { packed_y = $01, packed_x = $F7 }
  ]
}

dataStruct FramePygmyPrimm0E: ActorBodyFrame, {
  header = $02,
  tile_words = [$9A12, $0310, $C2E2, $0130],
  block_offsets = [
    { packed_y = $70, packed_x = $77 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPrimm0F: ActorBodyFrame, {
  header = $02,
  tile_words = [$9A12, $0310, $C2E2, $0130],
  block_offsets = [
    { packed_y = $6F, packed_x = $F9 }, { packed_y = $7F, packed_x = $F8 }
  ]
}

dataStruct FramePygmyPrimm10: ActorBodyFrame, {
  header = $01,
  tile_words = [$C321, $C2C1],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPrimm11: ActorBodyFrame, {
  header = $01,
  tile_words = [$C0A1, $C1A1],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPopoi00: ActorBodyFrame, {
  header = $41,
  tile_words = [$C001, $C101],
  block_offsets = [{ packed_y = $00, packed_x = $77 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPopoi01: ActorBodyFrame, {
  header = $41,
  tile_words = [$C021, $C121],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPopoi02: ActorBodyFrame, {
  header = $41,
  tile_words = [$C041, $C141],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $22]
}

dataStruct FramePygmyPopoi03: ActorBodyFrame, {
  header = $41,
  tile_words = [$C001, $C061],
  block_offsets = [{ packed_y = $7A, packed_x = $F8 }],
  collision_bytes = [$00, $22]
}

dataStruct FramePygmyPopoi04: ActorBodyFrame, {
  header = $41,
  tile_words = [$C081, $C181],
  block_offsets = [{ packed_y = $7A, packed_x = $F8 }],
  collision_bytes = [$00, $22]
}

dataStruct FramePygmyPopoi05: ActorBodyFrame, {
  header = $41,
  tile_words = [$C0A1, $C1A1],
  block_offsets = [{ packed_y = $7C, packed_x = $7C }],
  collision_bytes = [$11, $22]
}

dataStruct FramePygmyPopoi06: ActorBodyFrame, {
  header = $02,
  tile_words = [$C0C1, $C1C1, $0160, $96D2],
  block_offsets = [
    { packed_y = $06, packed_x = $77 }, { packed_y = $16, packed_x = $78 }
  ]
}

dataStruct FramePygmyPopoi07: ActorBodyFrame, {
  header = $02,
  tile_words = [$96D1, $0170, $16D0, $01F0, $00F0, $C121],
  block_offsets = [
    { packed_y = $69, packed_x = $F6 }, { packed_y = $79, packed_x = $F8 }
  ]
}

dataStruct FramePygmyPopoi08: ActorBodyFrame, {
  header = $01,
  tile_words = [$00A0, $00E0, $01A0, $01E0],
  block_offsets = [{ packed_y = $7F, packed_x = $7F }]
}

dataStruct FramePygmyPopoi09: ActorBodyFrame, {
  header = $02,
  tile_words = [$C0C1, $C201, $0300, $96D2],
  block_offsets = [
    { packed_y = $06, packed_x = $7E }, { packed_y = $16, packed_x = $7F }
  ]
}

dataStruct FramePygmyPopoi0A: ActorBodyFrame, {
  header = $02,
  tile_words = [$96D1, $0310, $16D0, $0020, $C222],
  block_offsets = [
    { packed_y = $6B, packed_x = $7A }, { packed_y = $7B, packed_x = $72 }
  ]
}

dataStruct FramePygmyPopoi0B: ActorBodyFrame, {
  header = $02,
  tile_words = [$00A0, $0320, $01A0, $C331, $96D2],
  block_offsets = [{ packed_y = $7F, packed_x = $7E }, { packed_y = $01, packed_x = $0E }]
}

dataStruct FramePygmyPopoi0C: ActorBodyFrame, {
  header = $01,
  tile_words = [$C253],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPopoi0D: ActorBodyFrame, {
  header = $01,
  tile_words = [$C253],
  block_offsets = [
    { packed_y = $01, packed_x = $F9 }
  ]
}

dataStruct FramePygmyPopoi0E: ActorBodyFrame, {
  header = $01,
  tile_words = [$0020, $02D0, $C121],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPopoi0F: ActorBodyFrame, {
  header = $01,
  tile_words = [$0020, $02D0, $C121],
  block_offsets = [
    { packed_y = $7C, packed_x = $F8 }
  ]
}

dataStruct FramePygmyPopoi10: ActorBodyFrame, {
  header = $01,
  tile_words = [$C2B1, $C291],
  block_offsets = [
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePygmyPopoi11: ActorBodyFrame, {
  header = $02,
  tile_words = [$96D1, $0040, $02E0, $0140, $02F0, $96D1],
  block_offsets = [
    { packed_y = $78, packed_x = $76 }, { packed_y = $08, packed_x = $77 }
  ]
}

dataStruct FrameSnowman00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0EB0, $0000, $C021, $0010, $0EB0, $0040, $0EB0, $C051, $C081, $0070,
    $0EB0, $00A0, $0EB0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FrameSnowman01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0EB0, $00B0, $C0D1, $00C0, $0EB0, $00F0, $0EB0, $C101, $C131, $0120,
    $0EB0, $0150, $0EB0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FrameSmallSnowman00: ActorBodyFrame, {
  header = $01,
  tile_words = [$C163],
  block_offsets = [{ packed_y = $80, packed_x = $78 }]
}

dataStruct FrameSmallSnowman01: ActorBodyFrame, {
  header = $01,
  tile_words = [$C1A3],
  block_offsets = [{ packed_y = $80, packed_x = $78 }]
}

dataStruct FrameActorED00: ActorBodyFrame, {
  header = $41,
  tile_words = [$C082, $0F70],
  block_offsets = [
    { packed_y = $00, packed_x = $7C }
  ],
  collision_bytes = [$20, $32]
}

dataStruct FrameActorEC00: ActorBodyFrame, {
  header = $42,
  tile_words = [$C007],
  block_offsets = [
    { packed_y = $70, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ],
  collision_bytes = [$00, $33]
}

dataStruct FrameGnomeStanding1: ActorBodyFrame, {
  header = $04,
  tile_words = [$C004, $3FF0, $0050, $3FF0, $C061, $BFF1, $0080, $BFF2],
  block_offsets = [
    { packed_y = $78, packed_x = $74 }, { packed_y = $78, packed_x = $04 },
    { packed_y = $08, packed_x = $74 }, { packed_y = $08, packed_x = $04 }
  ]
}

dataStruct FrameGnomeStanding2: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $C093, $3FF0, $00D0, $3FF0, $C0E1, $BFF2, $00E0, $BFF1],
  block_offsets = [
    { packed_y = $78, packed_x = $74 }, { packed_y = $78, packed_x = $04 },
    { packed_y = $08, packed_x = $74 }, { packed_y = $08, packed_x = $84 }
  ]
}

dataStruct FrameGnomeStanding3: ActorBodyFrame, {
  header = $04,
  tile_words = [$C004, $3FF0, $0050, $3FF0, $C071, $BFF2, $0060, $BFF1],
  block_offsets = [
    { packed_y = $78, packed_x = $74 }, { packed_y = $78, packed_x = $04 },
    { packed_y = $08, packed_x = $F4 }, { packed_y = $08, packed_x = $84 }
  ]
}

dataStruct FrameUndineStanding0: ActorBodyFrame, {
  header = $04,
  tile_words = [$C009, $3E90, $C0A3, $3E90],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameUndineStanding1: ActorBodyFrame, {
  header = $04,
  tile_words = [$C0E9, $3E90, $C183, $3E90],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameUndineStanding2: ActorBodyFrame, {
  header = $04,
  tile_words = [$C0E9, $3E90, $01C0, $C191, $01D0, $3E90],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameUndineStanding3: ActorBodyFrame, {
  header = $04,
  tile_words = [$C008, $01E0, $3E90, $C1F1, $00C0, $0210, $3E90],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSalamando00: ActorBodyFrame, {
  header = $04,
  tile_words = [$3C70, $C003, $3C70, $0040, $3C70, $C057],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSalamando01: ActorBodyFrame, {
  header = $04,
  tile_words = [$3C70, $C0D3, $3C70, $C119],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSalamando02: ActorBodyFrame, {
  header = $04,
  tile_words = [$0100, $3C70, $C111, $3C70, $C0D2, $0050, $C146],
  block_offsets = [
    { packed_y = $6F, packed_x = $F0 }, { packed_y = $6F, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSalamando03: ActorBodyFrame, {
  header = $04,
  tile_words = [$0030, $3C70, $0040, $BC71, $C002, $0130, $C066],
  block_offsets = [
    { packed_y = $70, packed_x = $F0 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSylphid0: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $3AB0, $0000, $3AB0, $0020, $C041, $BAB2, $0040, $BAB1],
  block_offsets = [
    { packed_y = $72, packed_x = $74 }, { packed_y = $72, packed_x = $84 },
    { packed_y = $02, packed_x = $74 }, { packed_y = $02, packed_x = $84 }
  ]
}

dataStruct FrameSylphid1: ActorBodyFrame, {
  header = $04,
  tile_words = [$C063, $3AB0, $0060, $3AB0, $0080, $C0A1, $BAB2, $00A0, $BAB1],
  block_offsets = [
    { packed_y = $70, packed_x = $74 }, { packed_y = $70, packed_x = $84 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $84 }
  ]
}

dataStruct FrameLumina00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C004, $39F0, $0050, $39F0, $C061, $B9F1, $0080, $B9F2],
  block_offsets = [
    { packed_y = $6E, packed_x = $74 }, { packed_y = $6E, packed_x = $04 },
    { packed_y = $7E, packed_x = $74 }, { packed_y = $7E, packed_x = $04 }
  ]
}

dataStruct FrameLumina01: ActorBodyFrame, {
  header = $04,
  tile_words = [$C094, $39F0, $00E0, $39F0, $C0F1, $B9F1, $0110, $B9F2],
  block_offsets = [
    { packed_y = $6E, packed_x = $74 }, { packed_y = $6E, packed_x = $04 },
    { packed_y = $7E, packed_x = $74 }, { packed_y = $7E, packed_x = $04 }
  ]
}

dataStruct FrameShade00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C007, $C043],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameShade01: ActorBodyFrame, {
  header = $04,
  tile_words = [$C083, $C087, $C0C3],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameLuna00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C005, $37D0, $0060, $C041, $37D0, $0060],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameLuna01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0070, $0010, $C081, $0070, $0010, $C082, $0050, $37D0, $0060, $00A0, $0050, $37D0, $0060
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameDryad00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C009, $3710, $C0A3, $3710],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameDryad01: ActorBodyFrame, {
  header = $04,
  tile_words = [$C0E9, $3710, $C183, $3710],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameDryad02: ActorBodyFrame, {
  header = $04,
  tile_words = [$C123, $C0E3, $C192, $3710, $C161, $3710, $0180],
  block_offsets = [
    { packed_y = $70, packed_x = $F0 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameActorD800: ActorBodyFrame, {
  header = $02,
  tile_words = [$0F90, $0000, $0F90, $0010, $0F90, $0020, $0F90, $0030],
  block_offsets = [
    { packed_y = $64, packed_x = $78 }, { packed_y = $74, packed_x = $78 }
  ]
}

dataStruct FrameActorD801: ActorBodyFrame, {
  header = $02,
  tile_words = [$0F90, $0000, $0F90, $0010, $0F90, $0040, $0F90, $0050],
  block_offsets = [
    { packed_y = $64, packed_x = $78 }, { packed_y = $74, packed_x = $78 }
  ]
}

dataStruct FrameActorD802: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C0B1, $8F92, $00B0, $8F91, $0F90, $0000, $0F90, $0010, $0F90, $0060, $0F90, $0070
  ],
  block_offsets = [
    { packed_y = $78, packed_x = $76 }, { packed_y = $78, packed_x = $86 },
    { packed_y = $64, packed_x = $78 }, { packed_y = $74, packed_x = $78 }
  ]
}

dataStruct FrameActorD803: ActorBodyFrame, {
  header = $03,
  tile_words = [$00A0, $8F92, $0F90, $0000, $0F90, $0010, $0F90, $0080, $0F90, $0090],
  block_offsets = [
    { packed_y = $78, packed_x = $7C }, { packed_y = $64, packed_x = $78 },
    { packed_y = $74, packed_x = $78 }
  ]
}

dataStruct FrameCannonTopLeft: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A1D, $C001],
  block_offsets = [
    { packed_y = $40, packed_x = $60 }, { packed_y = $40, packed_x = $70 },
    { packed_y = $50, packed_x = $60 }, { packed_y = $50, packed_x = $6C }
  ]
}

; In an incrementing tile token, bits 4-13 store half the byte offset from the descriptor
; graphics base. Keep bit 14, bit 15 and the stored run counts even when the frame clips a run.
CANNON_MIDDLE_LEFT_FIRST_RUN = ($C009|(((CannonMiddleLeftFirstRunTiles)-(CannonBodyTileBase))>>1))
CANNON_MIDDLE_LEFT_LAST_RUN = ($C004|(((CannonMiddleLeftLastRunTiles)-(CannonBodyTileBase))>>1))

dataStruct FrameCannonMiddleLeft: ActorBodyFrame, {
  header = $04,
  tile_words = [CANNON_MIDDLE_LEFT_FIRST_RUN, $0A10, CANNON_MIDDLE_LEFT_LAST_RUN],
  block_offsets = [
    { packed_y = $60, packed_x = $60 }, { packed_y = $60, packed_x = $70 },
    { packed_y = $70, packed_x = $60 }, { packed_y = $70, packed_x = $70 }
  ]
}

dataStruct FrameCannonMiddleRight: ActorBodyFrame, {
  header = $04,
  tile_words = [$0110, $0A10, $C121, $8A13, $C144, $0A10, $C191],
  block_offsets = [
    { packed_y = $60, packed_x = $00 }, { packed_y = $60, packed_x = $10 },
    { packed_y = $70, packed_x = $00 }, { packed_y = $70, packed_x = $10 }
  ]
}

dataStruct FrameCannonBottomLeft: ActorBodyFrame, {
  header = $04,
  tile_words = [$0A10, $01B0, $8A11, $C1C3, $0A10, $0200, $0A10, $C214],
  block_offsets = [
    { packed_y = $00, packed_x = $60 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $10, packed_x = $60 }, { packed_y = $10, packed_x = $70 }
  ]
}

dataStruct FrameCannonBottomRight: ActorBodyFrame, {
  header = $04,
  tile_words = [$C26F],
  block_offsets = [
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 },
    { packed_y = $10, packed_x = $00 }, { packed_y = $10, packed_x = $10 }
  ]
}

dataStruct FrameCannonRight03: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A11, $C381, $8A1B],
  block_offsets = [
    { packed_y = $68, packed_x = $1B }, { packed_y = $70, packed_x = $10 },
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 }
  ]
}

dataStruct FrameCannonRight04: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A11, $C3A1, $8A1B],
  block_offsets = [
    { packed_y = $67, packed_x = $1B }, { packed_y = $70, packed_x = $10 },
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 }
  ]
}

dataStruct FrameCannonRight05: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A11, $03C0, $8A1C],
  block_offsets = [
    { packed_y = $6A, packed_x = $1B }, { packed_y = $70, packed_x = $10 },
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 }
  ]
}

dataStruct FrameCannonRight06: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A11, $03D0, $8A1C],
  block_offsets = [
    { packed_y = $69, packed_x = $1B }, { packed_y = $70, packed_x = $10 },
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 }
  ]
}

dataStruct FrameCannonRight07: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A1F],
  block_offsets = [
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 },
    { packed_y = $10, packed_x = $00 }, { packed_y = $10, packed_x = $10 }
  ]
}

dataStruct FrameWhiteSmokePuff00: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A1F],
  block_offsets = [
    { packed_y = $60, packed_x = $60 }, { packed_y = $60, packed_x = $70 },
    { packed_y = $70, packed_x = $60 }, { packed_y = $70, packed_x = $70 }
  ]
}

dataStruct FrameWhiteSmokePuff01: ActorBodyFrame, {
  header = $04,
  tile_words = [$C50F],
  block_offsets = [
    { packed_y = $60, packed_x = $4F }, { packed_y = $60, packed_x = $5F },
    { packed_y = $70, packed_x = $4F }, { packed_y = $70, packed_x = $5F }
  ]
}

dataStruct FrameWhiteSmokePuff02: ActorBodyFrame, {
  header = $04,
  tile_words = [$0650, $8A12, $C613, $C613, $0A10, $0650, $8A11],
  block_offsets = [
    { packed_y = $5A, packed_x = $4E }, { packed_y = $62, packed_x = $5D },
    { packed_y = $65, packed_x = $CE }, { packed_y = $73, packed_x = $51 }
  ]
}

dataStruct FrameWhiteSmokePuff03: ActorBodyFrame, {
  header = $04,
  tile_words = [$03F0, $8A11, $0650, $C613, $8A12, $0650, $8A12, $03F0],
  block_offsets = [
    { packed_y = $59, packed_x = $4D }, { packed_y = $5C, packed_x = $5E },
    { packed_y = $65, packed_x = $49 }, { packed_y = $69, packed_x = $5A }
  ]
}

dataStruct FrameWhiteSmokePuff04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $03F0, $8A13, $0650, $0A10, $03E0, $0A10, $03F0, $0A10, $03E0, $8A12,
    $03E0
  ],
  block_offsets = [
    { packed_y = $57, packed_x = $4E }, { packed_y = $5D, packed_x = $5C },
    { packed_y = $62, packed_x = $4D }, { packed_y = $6A, packed_x = $63 }
  ]
}

dataStruct FrameWhiteSmokePuff05: ActorBodyFrame, {
  header = $04,
  tile_words = [$0A10, $03E0, $8A12, $0600, $03F0, $8A11, $03F0, $8A14, $0600],
  block_offsets = [
    { packed_y = $4F, packed_x = $49 }, { packed_y = $55, packed_x = $5F },
    { packed_y = $66, packed_x = $4C }, { packed_y = $6A, packed_x = $5B }
  ]
}

dataStruct FrameWhiteSmokePuff06: ActorBodyFrame, {
  header = $04,
  tile_words = [$0A10, $0600, $8A12, $8601, $8A11, $0600, $8A14, $0600],
  block_offsets = [
    { packed_y = $4E, packed_x = $46 }, { packed_y = $51, packed_x = $5D },
    { packed_y = $61, packed_x = $47 }, { packed_y = $6A, packed_x = $57 }
  ]
}

dataStruct FrameWhiteSmokePuff07: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A1F],
  block_offsets = [
    { packed_y = $60, packed_x = $60 }, { packed_y = $60, packed_x = $70 },
    { packed_y = $70, packed_x = $60 }, { packed_y = $70, packed_x = $70 }
  ]
}

dataStruct FrameWhiteSmokePuff08: ActorBodyFrame, {
  header = $04,
  tile_words = [$C40F],
  block_offsets = [
    { packed_y = $47, packed_x = $4A }, { packed_y = $47, packed_x = $5A },
    { packed_y = $57, packed_x = $4A }, { packed_y = $57, packed_x = $5A }
  ]
}

dataStruct FrameWhiteSmokePuff09: ActorBodyFrame, {
  header = $04,
  tile_words = [$C50F],
  block_offsets = [
    { packed_y = $45, packed_x = $4A }, { packed_y = $45, packed_x = $5A },
    { packed_y = $55, packed_x = $4A }, { packed_y = $55, packed_x = $5A }
  ]
}

dataStruct FrameWhiteSmokePuff0A: ActorBodyFrame, {
  header = $04,
  tile_words = [$0A10, $03F0, $0A10, $0650, $C613, $C613, $03F0, $8A11, $0650],
  block_offsets = [
    { packed_y = $78, packed_x = $43 }, { packed_y = $42, packed_x = $54 },
    { packed_y = $46, packed_x = $C4 }, { packed_y = $4E, packed_x = $52 }
  ]
}

dataStruct FrameWhiteSmokePuff0B: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0A10, $03F0, $0A10, $0650, $0A10, $0650, $03F0, $0A10, $03F0, $0600,
    $0A10, $0650, $8A12, $03F0
  ],
  block_offsets = [
    { packed_y = $74, packed_x = $43 }, { packed_y = $42, packed_x = $53 },
    { packed_y = $43, packed_x = $43 }, { packed_y = $48, packed_x = $4F }
  ]
}

dataStruct FrameWhiteSmokePuff0C: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $03F0, $8A11, $0600, $0A10, $03F0, $8A12, $03F0, $0A10, $05D0, $03E0,
    $8A11, $05F0
  ],
  block_offsets = [
    { packed_y = $73, packed_x = $48 }, { packed_y = $7E, packed_x = $51 },
    { packed_y = $7F, packed_x = $41 }, { packed_y = $48, packed_x = $53 }
  ]
}

dataStruct FrameCannonFragment: ActorBodyFrame, {
  header = $04,
  tile_words = [$8A11, $C381, $8A1B],
  block_offsets = [
    { packed_y = $68, packed_x = $1B }, { packed_y = $70, packed_x = $10 },
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 }
  ]
}

dataStruct FrameNekoSitting1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C00B],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $70 },
    { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameNekoSitting2: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3550, $0000, $C0C1, $0010, $3550, $C101, $C0E1, $3550, $0140, $C121,
    $0150, $3550
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameNekoSitting3: ActorBodyFrame, {
  header = $04,
  tile_words = [$C169, $3550, $0140, $C201, $0150, $3550],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameNeko03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C224, $3550, $0270, $3550, $C284, $B552],
  block_offsets = [
    { packed_y = $F0, packed_x = $75 }, { packed_y = $F0, packed_x = $05 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameNeko04: ActorBodyFrame, {
  header = $04,
  tile_words = [$C169, $3550, $02D0, $02F0, $0210, $02E0, $3550],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameNeko05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C304, $3550, $0350, $3550, $C364, $3550, $03B0, $3550],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F0, packed_x = $06 },
    { packed_y = $00, packed_x = $76 }, { packed_y = $00, packed_x = $06 }
  ]
}

dataStruct FrameNeko06: ActorBodyFrame, {
  header = $04,
  tile_words = [$C3C2, $0330, $03F0, $3550, $0400, $3550, $C414, $B552],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F0, packed_x = $06 },
    { packed_y = $00, packed_x = $76 }, { packed_y = $00, packed_x = $06 }
  ]
}

dataStruct FrameDwarfSouth1: ActorBodyFrame, {
  header = $04,
  tile_words = [$C391, $C411, $C3D1, $C431, $30F0, $00E0, $B0F1, $04D0, $00A0, $B0F1],
  block_offsets = [
    { packed_y = $F7, packed_x = $70 }, { packed_y = $F7, packed_x = $00 },
    { packed_y = $07, packed_x = $70 }, { packed_y = $07, packed_x = $00 }
  ]
}

dataStruct FrameDwarfNorth1: ActorBodyFrame, {
  header = $04,
  tile_words = [$C391, $C491, $C3D1, $C4B1, $30F0, $0200, $B0F1, $C231, $B0F1],
  block_offsets = [
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $00 },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $00 }
  ]
}

dataStruct FrameDwarfSide1: ActorBodyFrame, {
  header = $02,
  tile_words = [$30F0, $C4E2, $C531, $C2F1],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameDwarfSouth2: ActorBodyFrame, {
  header = $04,
  tile_words = [$C397, $30F0, $0590, $B0F1, $05A0, $00A0, $B0F1],
  block_offsets = [
    { packed_y = $F8, packed_x = $6F }, { packed_y = $F8, packed_x = $7F },
    { packed_y = $08, packed_x = $6F }, { packed_y = $08, packed_x = $7F }
  ]
}

dataStruct FrameDwarfNorth2: ActorBodyFrame, {
  header = $04,
  tile_words = [$C391, $C451, $C3D1, $C471, $30F0, $01B0, $B0F1, $01C0, $00A0, $B0F1],
  block_offsets = [
    { packed_y = $F8, packed_x = $6F }, { packed_y = $F8, packed_x = $7F },
    { packed_y = $08, packed_x = $6F }, { packed_y = $08, packed_x = $7F }
  ]
}

dataStruct FrameDwarfSide2: ActorBodyFrame, {
  header = $03,
  tile_words = [$30F0, $C4E4, $C2A1, $B0F1, $02C0, $30F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameDwarfSide3: ActorBodyFrame, {
  header = $02,
  tile_words = [$30F0, $C4E2, $C551, $C331],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameDwarfSide4: ActorBodyFrame, {
  header = $03,
  tile_words = [$30F0, $C4E2, $C571, $C371, $01D0, $B0F2],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameDwarfElder00: ActorBodyFrame, {
  header = $04,
  tile_words = [$2B30, $00D0, $C011, $2B30, $00D0, $C011, $C101, $2B30, $C123, $0430],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameDwarfElder01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2B30, $00D0, $0010, $0440, $2B30, $00D0, $0010, $0440, $0180, $0410, $2B30, $0240, $0420,
    $0190, $0250, $2B30
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameDwarfElder02: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C261, $C311, $02A0, $2B30, $02B0, $2B30, $C331, $2B30, $0350, $02D0,
    $2B30, $0360, $2B30
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameDwarfElder03: ActorBodyFrame, {
  header = $04,
  tile_words = [$2B30, $C003, $2B30, $C043, $2B30, $C083, $0430],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameDwarfElder04: ActorBodyFrame, {
  header = $04,
  tile_words = [$2B30, $00D0, $C011, $00E0, $2B30, $00F0, $0050, $C101, $2B30, $C123, $0430],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameDwarfElder05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2B30, $00D0, $0010, $0160, $00E0, $2B30, $0170, $0050, $0180, $01A0, $2B30, $01C0, $01B0,
    $0190, $01D0, $2B30
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameDwarfElder06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2B30, $00D0, $0010, $01E0, $00E0, $2B30, $01F0, $0050, $0220, $0200, $2B30, $0240, $0210,
    $0230, $0250, $2B30
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameDwarfElder07: ActorBodyFrame, {
  header = $04,
  tile_words = [$C264, $2B30, $02B0, $2B30, $C2C3, $AB31, $0300, $2B30],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameDwarfElder08: ActorBodyFrame, {
  header = $04,
  tile_words = [$C261, $C371, $02A0, $2B30, $02B0, $AB31, $0400, $AB31, $0390, $02D0, $C3B1],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $68 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameDwarfElder09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C261, $0450, $03D0, $02A0, $2B30, $02B0, $2B30, $02C0, $03A0, $C3E1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameWattsSouth1: ActorBodyFrame, {
  header = $04,
  tile_words = [$B0F1, $C041, $B0F1, $C041, $C0B1, $30F0, $00D0, $C0F3],
  block_offsets = [
    { packed_y = $6F, packed_x = $F0 }, { packed_y = $6F, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameWattsNorth1: ActorBodyFrame, {
  header = $04,
  tile_words = [$B0F1, $C131, $B0F1, $C171, $C1E1, $30F0, $C204],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameWattsSide1: ActorBodyFrame, {
  header = $02,
  tile_words = [$30F0, $C252, $C2D3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameWattsSouth2: ActorBodyFrame, {
  header = $04,
  tile_words = [$B0F1, $C001, $B0F1, $C041, $C021, $30F0, $0080, $C061, $C091],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameWattsNorth2: ActorBodyFrame, {
  header = $04,
  tile_words = [$C137, $30F0, $01B0, $B0F1, $01C0, $00A0, $B0F1],
  block_offsets = [
    { packed_y = $F8, packed_x = $6F }, { packed_y = $F8, packed_x = $7F },
    { packed_y = $08, packed_x = $6F }, { packed_y = $08, packed_x = $7F }
  ]
}

dataStruct FrameWattsSide2: ActorBodyFrame, {
  header = $03,
  tile_words = [$30F0, $C256, $B0F1, $02C0, $30F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameWattsSide3: ActorBodyFrame, {
  header = $02,
  tile_words = [$30F0, $C252, $C313],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameWattsSide4: ActorBodyFrame, {
  header = $03,
  tile_words = [$30F0, $C252, $C353, $01D0, $B0F2],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameGrandpaStanding0: ActorBodyFrame, {
  header = $04,
  tile_words = [$26D0, $C002, $26D0, $C006, $0030, $0070, $0050, $0080],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $80 },
    { packed_y = $04, packed_x = $70 }, { packed_y = $04, packed_x = $80 }
  ]
}

dataStruct FrameGrandpaStanding1: ActorBodyFrame, {
  header = $04,
  tile_words = [$26D0, $C092, $26D0, $C092, $C033, $0030, $0070, $0050, $0080],
  block_offsets = [
    { packed_y = $F4, packed_x = $70 }, { packed_y = $F4, packed_x = $80 },
    { packed_y = $04, packed_x = $70 }, { packed_y = $04, packed_x = $80 }
  ]
}

dataStruct FrameWalrusResident00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $A551, $0040, $A552, $0040, $2550, $C051, $0130, $0180, $C051, $0130,
    $0180
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $F0 }, { packed_y = $6F, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameWalrusResident01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $01D0, $0150, $01F0, $0210, $01D0, $0150, $01F0, $0210, $2550, $0230,
    $A552, $0230, $A551
  ],
  block_offsets = [
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $80 },
    { packed_y = $08, packed_x = $70 }, { packed_y = $08, packed_x = $80 }
  ]
}

dataStruct FrameWalrusResident02: ActorBodyFrame, {
  header = $02,
  tile_words = [$A551, $C251, $C2C3],
  block_offsets = [{ packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameWalrusResident03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C004, $2550, $C053, $A551, $0180, $A552],
  block_offsets = [
    { packed_y = $F8, packed_x = $6F }, { packed_y = $F8, packed_x = $7F },
    { packed_y = $08, packed_x = $77 }, { packed_y = $08, packed_x = $07 }
  ]
}

dataStruct FrameWalrusResident04: ActorBodyFrame, {
  header = $04,
  tile_words = [$C094, $2550, $C0E3, $A551, $0120, $A552],
  block_offsets = [
    { packed_y = $F7, packed_x = $70 }, { packed_y = $F7, packed_x = $00 },
    { packed_y = $07, packed_x = $78 }, { packed_y = $07, packed_x = $08 }
  ]
}

dataStruct FrameWalrusResident05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C143, $03B0, $2550, $C193, $A551, $0380, $A552],
  block_offsets = [
    { packed_y = $F8, packed_x = $6F }, { packed_y = $F8, packed_x = $7F },
    { packed_y = $08, packed_x = $77 }, { packed_y = $08, packed_x = $07 }
  ]
}

dataStruct FrameWalrusResident06: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1D2, $0210, $03B0, $2550, $0220, $0200, $C231, $A551],
  block_offsets = [
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $00 },
    { packed_y = $08, packed_x = $78 }
  ]
}

dataStruct FrameWalrusResident07: ActorBodyFrame, {
  header = $03,
  tile_words = [$A552, $0270, $C251, $C283, $A551],
  block_offsets = [
    { packed_y = $78, packed_x = $68 }, { packed_y = $F8, packed_x = $78 },
    { packed_y = $08, packed_x = $77 }
  ]
}

dataStruct FrameWalrusResident08: ActorBodyFrame, {
  header = $02,
  tile_words = [$A551, $C251, $C303],
  block_offsets = [{ packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameWalrusResident09: ActorBodyFrame, {
  header = $03,
  tile_words = [$2550, $0250, $0340, $0390, $0260, $2550, $03A0, $C352, $A551],
  block_offsets = [
    { packed_y = $78, packed_x = $70 }, { packed_y = $F8, packed_x = $00 },
    { packed_y = $08, packed_x = $77 }
  ]
}

dataStruct FrameWalrusResident0A: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1D2, $0210, $C1D2, $0210, $C1B1, $A551],
  block_offsets = [
    { packed_y = $F7, packed_x = $6F }, { packed_y = $F7, packed_x = $FF },
    { packed_y = $07, packed_x = $77 }
  ]
}

dataStruct FrameWalrusResident0B: ActorBodyFrame, {
  header = $03,
  tile_words = [$03B0, $2550, $0220, $0200, $03B0, $2550, $0220, $0200, $C231, $A551],
  block_offsets = [
    { packed_y = $76, packed_x = $F0 }, { packed_y = $F6, packed_x = $00 },
    { packed_y = $06, packed_x = $78 }
  ]
}

dataStruct FrameJemaStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2190, $0000, $C0E1, $2190, $0000, $C0E1, $0120, $0380, $05F0, $0480,
    $0120, $0380, $05F0, $0480
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameJemaStandingUp: ActorBodyFrame, {
  header = $04,
  tile_words = [$01D0, $2190, $C2A1, $01D0, $2190, $C2A1, $C303, $C303],
  block_offsets = [
    { packed_y = $EF, packed_x = $F0 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameJemaWalkingSide1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C341, $C406, $2190, $0470, $2190],
  block_offsets = [
    { packed_y = $EF, packed_x = $77 }, { packed_y = $7F, packed_x = $72 },
    { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameJemaWalkingDown1: ActorBodyFrame, {
  header = $04,
  tile_words = [$2190, $C003, $2190, $C049],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameJemaWalkingDown2: ActorBodyFrame, {
  header = $04,
  tile_words = [$2190, $0000, $C0E1, $0030, $2190, $C109],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameJema05: ActorBodyFrame, {
  header = $04,
  tile_words = [$2190, $C1A3, $2190, $C1E6, $2190, $0250, $2190],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameJema06: ActorBodyFrame, {
  header = $04,
  tile_words = [$2190, $01A0, $C281, $01D0, $2190, $C2A9],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameJemaWalkingSide2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C343, $2190, $C396],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $6E },
    { packed_y = $00, packed_x = $7E }
  ]
}

dataStruct FrameJema08: ActorBodyFrame, {
  header = $04,
  tile_words = [$2190, $0340, $C491, $0350, $2190, $C4B6, $2190, $0520, $2190],
  block_offsets = [
    { packed_y = $EF, packed_x = $6F }, { packed_y = $EF, packed_x = $7F },
    { packed_y = $7F, packed_x = $72 }, { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameActorD700: ActorBodyFrame, {
  header = $04,
  tile_words = [$2190, $0340, $C531, $0350, $2190, $C551, $2190, $C576],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6C }, { packed_y = $00, packed_x = $7C }
  ]
}

dataStruct FrameActorD701: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0260, $2190, $0270, $02B0, $0260, $2190, $0270, $02B0, $05E0, $C312, $05E0, $C312
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $F7 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $00, packed_x = $F7 }, { packed_y = $00, packed_x = $07 }
  ]
}

dataStruct FrameLuka00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1B90, $0000, $1B90, $0020, $1B90, $0000, $1B90, $C022, $1B90, $0050,
    $C031, $1B90, $0050
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameLuka01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1B90, $0150, $1B90, $0160, $1B90, $0150, $1B90, $C162, $1B90, $0190,
    $C171, $1B90, $0190
  ],
  block_offsets = [
    { packed_y = $71, packed_x = $70 }, { packed_y = $F1, packed_x = $80 },
    { packed_y = $01, packed_x = $70 }, { packed_y = $01, packed_x = $80 }
  ]
}

dataStruct FrameLuka02: ActorBodyFrame, {
  header = $03,
  tile_words = [$9B92, $0440, $C271, $C325],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameLuka03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C001, $C061, $9B92, $0440, $C084, $9B92],
  block_offsets = [
    { packed_y = $F1, packed_x = $77 }, { packed_y = $F1, packed_x = $87 },
    { packed_y = $01, packed_x = $77 }, { packed_y = $01, packed_x = $07 }
  ]
}

dataStruct FrameLuka04: ActorBodyFrame, {
  header = $03,
  tile_words = [$C001, $C0D3, $1B90, $C113, $1B90],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameLuka05: ActorBodyFrame, {
  header = $03,
  tile_words = [$0150, $0450, $C1A6, $9B92],
  block_offsets = [
    { packed_y = $F1, packed_x = $77 }, { packed_y = $01, packed_x = $77 },
    { packed_y = $01, packed_x = $07 }
  ]
}

dataStruct FrameLuka06: ActorBodyFrame, {
  header = $02,
  tile_words = [$0150, $0450, $C215],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameLuka07: ActorBodyFrame, {
  header = $04,
  tile_words = [$9B92, $02B0, $C273, $C2C4, $1B90, $0310, $1B90],
  block_offsets = [
    { packed_y = $F1, packed_x = $68 }, { packed_y = $F1, packed_x = $78 },
    { packed_y = $01, packed_x = $71 }, { packed_y = $01, packed_x = $01 }
  ]
}

dataStruct FrameLuka08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C271, $0380, $0330, $C393],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameLuka09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C271, $C3D1, $C403, $9B91, $03F0, $1B90],
  block_offsets = [
    { packed_y = $F1, packed_x = $78 }, { packed_y = $01, packed_x = $76 },
    { packed_y = $01, packed_x = $06 }
  ]
}

dataStruct FrameJochTrialOldMan00: ActorBodyFrame, {
  header = $04,
  tile_words = [$9732, $0000, $9731, $0010, $0060, $C023, $C073],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameJochTrialOldMan01: ActorBodyFrame, {
  header = $04,
  tile_words = [$9732, $00B0, $9731, $00C0, $0060, $C0D1, $0040, $C0F1, $0080, $0110, $00A0],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameJehk00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1610, $C002, $1610, $C002, $0060, $01C0, $0080, $01E0, $0060, $01C0,
    $0080, $01E0
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameJehk01: ActorBodyFrame, {
  header = $04,
  tile_words = [$1610, $C0E2, $1610, $C0E2, $0140, $01F0, $C1D1, $0140, $01F0, $C1D1],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameJehk02: ActorBodyFrame, {
  header = $04,
  tile_words = [$1610, $C003, $1610, $C049],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameJehk03: ActorBodyFrame, {
  header = $04,
  tile_words = [$1610, $C0E3, $1610, $C129],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameScorpionArmyLeader00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1410, $0000, $0060, $0100, $0010, $1410, $0110, $0070, $C594, $1410,
    $05E0, $1410
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FrameScorpionArmyLeader01: ActorBodyFrame, {
  header = $04,
  tile_words = [$1410, $0190, $C251, $01A0, $1410, $C276, $1410, $02E0, $1410],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $FF, packed_x = $75 }, { packed_y = $FF, packed_x = $05 }
  ]
}

dataStruct FrameScorpionArmyLeader02: ActorBodyFrame, {
  header = $03,
  tile_words = [$C311, $0470, $0400, $9412, $04C0, $C483],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $66 },
    { packed_y = $7F, packed_x = $76 }
  ]
}

dataStruct FrameScorpionArmyLeader03: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1410, $0000, $0040, $0020, $0010, $1410, $0030, $C075, $1410, $00D0,
    $1410
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FrameScorpionArmyLeader04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1410, $0000, $0060, $0100, $0010, $1410, $0030, $0070, $C124, $1410,
    $0170, $1410
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $FF, packed_x = $71 }, { packed_y = $FF, packed_x = $01 }
  ]
}

dataStruct FrameScorpionArmyLeader05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0600, $1410, $0180, $0070, $1410, $05F0, $0060, $0610, $0160, $1410,
    $0170, $1410, $C123
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $F0 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $FF, packed_x = $F0 }, { packed_y = $FF, packed_x = $80 }
  ]
}

dataStruct FrameScorpionArmyLeader06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0600, $1410, $00F0, $0070, $1410, $05F0, $0040, $00E0, $00C0, $1410,
    $00D0, $1410, $C083
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $F1 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $80, packed_x = $F1 }, { packed_y = $00, packed_x = $81 }
  ]
}

dataStruct FrameScorpionArmyLeader07: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1410, $0190, $01D0, $01B0, $01A0, $1410, $01C0, $C1E5, $1410, $0240,
    $1410
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FrameScorpionArmyLeader08: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0570, $1410, $C271, $1410, $0560, $C251, $02D0, $1410, $02E0, $1410,
    $0290, $02F0, $C2B1
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $F0 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $FF, packed_x = $EB }, { packed_y = $FF, packed_x = $FB }
  ]
}

dataStruct FrameScorpionArmyLeader09: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0570, $1410, $01C0, $01E0, $1410, $0560, $01D0, $01B0, $0230, $1410,
    $0240, $1410, $01F0, $0300, $C211
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $EF }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $80, packed_x = $EA }, { packed_y = $80, packed_x = $FA }
  ]
}

dataStruct FrameScorpionArmyLeader0A: ActorBodyFrame, {
  header = $03,
  tile_words = [$C311, $C4E1, $1410, $0540, $1410, $0550, $C503],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $69 },
    { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameScorpionArmyLeader0B: ActorBodyFrame, {
  header = $03,
  tile_words = [$C311, $C3F6, $1410, $0460, $1410],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $70 },
    { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameScorpionArmyLeader0C: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1410, $0310, $0350, $0330, $0320, $1410, $0340, $C365, $1410, $03C0,
    $1410
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameScorpionArmySoldier00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C005, $0DF0, $0170, $C041, $0DF0, $0170],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameScorpionArmySoldier01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0000, $0190, $0020, $01B0, $0000, $0190, $0020, $01B0, $C041, $0DF0,
    $01F0, $C041, $0DF0, $01F0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameScorpionArmySoldier02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C201, $02C0, $0230, $C2D3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameScorpionArmySoldier03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C073, $C041, $0DF0, $0060, $C0B2, $0DF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameScorpionArmySoldier04: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C004, $00E0, $0DF0, $0100, $00F0, $0150, $0110, $0DF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameScorpionArmySoldier05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0000, $0190, $0020, $01B0, $01A0, $0080, $01C0, $00A0, $C041, $0DF0,
    $01D0, $C0B2, $0DF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameScorpionArmySoldier06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0000, $0190, $0020, $01B0, $0000, $0190, $0020, $01B0, $0040, $00E0,
    $0DF0, $0100, $00F0, $0150, $0110, $0DF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameScorpionArmySoldier07: ActorBodyFrame, {
  header = $04,
  tile_words = [$8DF2, $0240, $C203, $C254, $0DF0, $C2A1],
  block_offsets = [
    { packed_y = $70, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameScorpionArmySoldier08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C201, $02C0, $0230, $C313],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameScorpionArmySoldier09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C201, $02C0, $0350, $0DF0, $0360, $C271, $0370, $0DF0, $C2A1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FramePhanna00: ActorBodyFrame, {
  header = $04,
  tile_words = [$0A70, $0000, $C0B1, $0010, $0A70, $00D0, $0120, $C0E3, $0130, $8A72],
  block_offsets = [
    { packed_y = $6F, packed_x = $6F }, { packed_y = $EF, packed_x = $7F },
    { packed_y = $7F, packed_x = $77 }, { packed_y = $7F, packed_x = $07 }
  ]
}

dataStruct FramePhanna01: ActorBodyFrame, {
  header = $04,
  tile_words = [$0A70, $0140, $0200, $01E0, $0150, $0A70, $01F0, $C215, $8A72],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $76 }, { packed_y = $00, packed_x = $06 }
  ]
}

dataStruct FramePhanna02: ActorBodyFrame, {
  header = $03,
  tile_words = [$0A70, $C322, $02B0, $0A70, $02C0, $0A70, $C353],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FramePhanna03: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $0090, $0A70, $00A0, $0A70, $C053],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F8, packed_x = $06 },
    { packed_y = $00, packed_x = $76 }
  ]
}

dataStruct FramePhanna04: ActorBodyFrame, {
  header = $03,
  tile_words = [$C144, $0A70, $01D0, $0A70, $C193],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F8, packed_x = $06 },
    { packed_y = $00, packed_x = $76 }
  ]
}

dataStruct FramePhanna05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C274, $0A70, $02C0, $8A73, $0310, $C2D3],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FramePhanna06: ActorBodyFrame, {
  header = $03,
  tile_words = [$0A70, $C322, $02B0, $0A70, $02C0, $0A70, $0390, $0360, $C3A1],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FramePhanna07: ActorBodyFrame, {
  header = $04,
  tile_words = [$C274, $0A70, $02C0, $8A73, $0310, $C3C3],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameKrissie00: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $0090, $0030, $C343],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }]
}

dataStruct FrameKrissie01: ActorBodyFrame, {
  header = $03,
  tile_words = [
    $C1E1, $0180, $0130, $0670, $0040, $0670, $0270, $0670, $0040, $0670,
    $0270
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $6F },
    { packed_y = $00, packed_x = $FF }
  ]
}

dataStruct FrameKrissie02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1E3, $C2C1, $C2A1],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }]
}

dataStruct FrameKrissie03: ActorBodyFrame, {
  header = $02,
  tile_words = [$C003, $C053],
  block_offsets = [{ packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $74 }]
}

dataStruct FrameKrissie04: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $C0C3, $00B0, $8672],
  block_offsets = [
    { packed_y = $EE, packed_x = $77 }, { packed_y = $7E, packed_x = $76 },
    { packed_y = $7E, packed_x = $06 }
  ]
}

dataStruct FrameKrissie05: ActorBodyFrame, {
  header = $03,
  tile_words = [$C001, $C092, $8672, $C0C3],
  block_offsets = [
    { packed_y = $EE, packed_x = $79 }, { packed_y = $7E, packed_x = $EA },
    { packed_y = $7E, packed_x = $FA }
  ]
}

dataStruct FrameKrissie06: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C091, $C053],
  block_offsets = [{ packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $FC }]
}

dataStruct FrameKrissie07: ActorBodyFrame, {
  header = $03,
  tile_words = [$C107, $00B0, $8672],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $00, packed_x = $7A },
    { packed_y = $00, packed_x = $0A }
  ]
}

dataStruct FrameKrissie08: ActorBodyFrame, {
  header = $03,
  tile_words = [$C101, $0180, $0130, $C1A3, $00B0, $8672],
  block_offsets = [
    { packed_y = $EE, packed_x = $79 }, { packed_y = $7E, packed_x = $79 },
    { packed_y = $7E, packed_x = $09 }
  ]
}

dataStruct FrameKrissie09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C101, $0180, $0130, $00B0, $8672, $C1A3],
  block_offsets = [
    { packed_y = $EE, packed_x = $77 }, { packed_y = $7E, packed_x = $E7 },
    { packed_y = $7E, packed_x = $F7 }
  ]
}

dataStruct FrameKrissie0A: ActorBodyFrame, {
  header = $03,
  tile_words = [$C101, $C181, $00B0, $8672, $C143],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $E6 },
    { packed_y = $00, packed_x = $F6 }
  ]
}

dataStruct FrameKrissie0B: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1E3, $8672, $0260, $C223],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameKrissie0C: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1E3, $C283],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameKrissie0D: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1E3, $C2C3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameKrissie0E: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1E3, $8672, $0260, $C303],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $00, packed_x = $69 },
    { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameSergo00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $00C0, $01A0, $0180, $00F0, $3FF0, $C101, $C151, $0510, $3FF0,
    $C151, $0510, $3FF0
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSergo01: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0200, $C2B1, $C211, $C371, $C5C1, $3FF0, $C5B2, $3FF0, $05B0],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameSergo02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C3C1, $0460, $03F0, $C473],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameSergo03: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $C003, $3FF0, $C043, $3FF0, $C083, $3FF0],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameSergo04: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $C0C3, $3FF0, $C103, $3FF0, $C143, $3FF0],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSergo05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $00C0, $01A0, $0180, $00F0, $3FF0, $0190, $01B0, $C152, $3FF0,
    $C121, $3FF0, $0140
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameSergo06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $0000, $01E0, $01C0, $0030, $3FF0, $01D0, $01F0, $C092, $3FF0,
    $C061, $3FF0, $0080
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $F1 }, { packed_y = $00, packed_x = $81 }
  ]
}

dataStruct FrameSergo07: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0200, $02B0, $02A0, $C213, $02D0, $0250, $3FF0, $C263, $3FF0],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameSergo08: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0200, $C2B1, $C211, $C301, $C2D1, $3FF0, $02F0, $C322, $3FF0],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSergo09: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0200, $C351, $C211, $C371, $C322, $3FF0, $C2D1, $3FF0, $02F0],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameSergo0A: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $0200, $C391, $C211, $03B0, $0380, $C272, $3FF0, $02D0, $0250,
    $3FF0, $0260
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $F1 }, { packed_y = $00, packed_x = $81 }
  ]
}

dataStruct FrameSergo0B: ActorBodyFrame, {
  header = $03,
  tile_words = [$C3C3, $3FF0, $C403, $3FF0, $C441],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSergo0C: ActorBodyFrame, {
  header = $02,
  tile_words = [$C3C1, $04B0, $03F0, $C4C3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $77 }]
}

dataStruct FrameSergo0D: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $0540, $C3C1, $C521, $C554, $3FF0, $05A0, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FrameHelmetedRuinsResident00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3A10, $0000, $00E0, $0020, $3A10, $0000, $00E0, $0020, $C0F1, $3A10,
    $0110, $C0F1, $3A10, $0110
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameHelmetedRuinsResident01: ActorBodyFrame, {
  header = $04,
  tile_words = [$3A10, $C152, $3A10, $C152, $C1E1, $3A10, $0200, $C1E1, $3A10, $0200],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameHelmetedRuinsResident02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C241, $02D0, $0270, $C2F3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $77 }]
}

dataStruct FrameHelmetedRuinsResident03: ActorBodyFrame, {
  header = $04,
  tile_words = [$3A10, $C003, $3A10, $C049],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameHelmetedRuinsResident04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3A10, $0000, $00E0, $0020, $3A10, $0000, $00E0, $0020, $C0F1, $3A10,
    $C113, $3A10
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameHelmetedRuinsResident05: ActorBodyFrame, {
  header = $04,
  tile_words = [$3A10, $C152, $3A10, $C154, $0080, $C1A3, $00D0],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameHelmetedRuinsResident06: ActorBodyFrame, {
  header = $04,
  tile_words = [$3A10, $C152, $3A10, $C152, $C1E1, $3A10, $C203, $3A10],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameHelmetedRuinsResident07: ActorBodyFrame, {
  header = $04,
  tile_words = [$BA12, $02E0, $C243, $3A10, $0330, $3A10, $02C0, $C283],
  block_offsets = [
    { packed_y = $70, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameHelmetedRuinsResident08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C241, $C345],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $77 }]
}

dataStruct FrameHelmetedRuinsResident09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C241, $C3A1, $BA12, $02C0, $C3C3],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameMonkAndPecard00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3610, $0000, $C0A1, $3610, $0000, $C0A1, $C0D1, $3610, $03D0, $C0D1,
    $3610, $03D0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $FF }
  ]
}

dataStruct FrameMonkAndPecard01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3610, $0130, $C1D1, $3610, $0130, $C1D3, $3610, $03E0, $C1F1, $3610,
    $03E0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameMonkAndPecard02: ActorBodyFrame, {
  header = $02,
  tile_words = [$0260, $0010, $C281, $C2F3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameMonkAndPecard03: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $3610, $0040, $3610, $C054],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $F8, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameMonkAndPecard04: ActorBodyFrame, {
  header = $04,
  tile_words = [$B612, $00A0, $C001, $C0B3, $3610, $0120, $C0F2, $3610],
  block_offsets = [
    { packed_y = $EF, packed_x = $69 }, { packed_y = $EF, packed_x = $79 },
    { packed_y = $7F, packed_x = $71 }, { packed_y = $7F, packed_x = $01 }
  ]
}

dataStruct FrameMonkAndPecard05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3610, $0130, $01D0, $0150, $0140, $3610, $C161, $0270, $01B0, $3610,
    $01C0, $C182, $3610
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameMonkAndPecard06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3610, $0130, $C1D1, $0140, $3610, $0250, $0170, $C1F1, $3610, $C213,
    $3610
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameMonkAndPecard07: ActorBodyFrame, {
  header = $03,
  tile_words = [$0260, $0010, $C286, $B612],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $08, packed_x = $08 }
  ]
}

dataStruct FrameMonkAndPecard08: ActorBodyFrame, {
  header = $02,
  tile_words = [$0260, $0010, $C281, $C333],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameMonkAndPecard09: ActorBodyFrame, {
  header = $03,
  tile_words = [$0260, $0010, $C281, $C374, $3610, $03C0, $3610],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameDyluck00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $0000, $C161, $0030, $2DF0, $C0E1, $C131, $03B0, $2DF0, $C131,
    $03B0, $2DF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameDyluck01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $01E0, $00C0, $0270, $01F0, $2DF0, $0280, $0190, $C291, $2DF0,
    $04F0, $C291, $2DF0, $04F0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameDyluck02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C331, $C3D5],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameDyluck03: ActorBodyFrame, {
  header = $04,
  tile_words = [$2DF0, $C003, $2DF0, $C043, $2DF0, $C083, $2DF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameDyluck04: ActorBodyFrame, {
  header = $04,
  tile_words = [$2DF0, $0000, $C0C1, $0030, $2DF0, $C0E3, $2DF0, $C123, $2DF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameDyluck05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $0000, $C161, $0030, $2DF0, $C181, $C132, $2DF0, $C101, $2DF0,
    $0120
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameDyluck06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $0000, $C1A1, $0030, $2DF0, $C1C1, $C092, $2DF0, $C061, $2DF0,
    $0080
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $F1 }, { packed_y = $00, packed_x = $81 }
  ]
}

dataStruct FrameDyluck07: ActorBodyFrame, {
  header = $04,
  tile_words = [$2DF0, $01E0, $0010, $0200, $01F0, $2DF0, $0210, $0050, $C224, $ADF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ]
}

dataStruct FrameDyluck08: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $01E0, $00C0, $0270, $01F0, $2DF0, $0280, $00F0, $C291, $2DF0,
    $C2B3, $2DF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameDyluck09: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $01E0, $0160, $02F0, $01F0, $2DF0, $0300, $0190, $C2C2, $2DF0,
    $C291, $2DF0, $02B0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameDyluck0A: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2DF0, $01E0, $01A0, $0310, $01F0, $2DF0, $0320, $01D0, $0260, $ADF2,
    $C223
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $E9 }, { packed_y = $00, packed_x = $F9 }
  ]
}

dataStruct FrameDyluck0B: ActorBodyFrame, {
  header = $03,
  tile_words = [$C337, $03C0, $ADF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $76 },
    { packed_y = $08, packed_x = $06 }
  ]
}

dataStruct FrameDyluck0C: ActorBodyFrame, {
  header = $02,
  tile_words = [$C331, $C435],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameDyluck0D: ActorBodyFrame, {
  header = $02,
  tile_words = [$C331, $C495],
  block_offsets = [{ packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 }]
}

dataStruct FrameReindeer00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $28F0, $03F0, $28F0, $0400, $28F0, $03F0, $28F0, $0400, $28F0, $0410,
    $28F0, $0420, $28F0, $0410, $28F0, $0420
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameReindeer01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $28F0, $00C0, $28F0, $0140, $28F0, $00C0, $28F0, $0140, $28F0, $0430, $28F0, $0220, $28F0,
    $0430, $28F0, $0220
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameReindeer02: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1A3, $C233, $C1E3],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameReindeer03: ActorBodyFrame, {
  header = $02,
  tile_words = [$C007],
  block_offsets = [{ packed_y = $F1, packed_x = $77 }, { packed_y = $01, packed_x = $77 }]
}

dataStruct FrameReindeer04: ActorBodyFrame, {
  header = $02,
  tile_words = [$C003, $C083],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameReindeer05: ActorBodyFrame, {
  header = $02,
  tile_words = [$C0C7],
  block_offsets = [{ packed_y = $F1, packed_x = $77 }, { packed_y = $01, packed_x = $77 }]
}

dataStruct FrameReindeer06: ActorBodyFrame, {
  header = $02,
  tile_words = [$C0C1, $C145],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameReindeer07: ActorBodyFrame, {
  header = $04,
  tile_words = [$A8F2, $0320, $C273, $C2E3, $C2B2, $0210],
  block_offsets = [
    { packed_y = $6F, packed_x = $68 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameReindeer08: ActorBodyFrame, {
  header = $04,
  tile_words = [$A8F2, $0320, $C273, $C333, $C2B1, $0380, $0210],
  block_offsets = [
    { packed_y = $6F, packed_x = $68 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameReindeer09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1A3, $C394, $01F0, $03E0, $0210],
  block_offsets = [
    { packed_y = $F0, packed_x = $00 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSanta00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $24B0, $0000, $C021, $24B0, $0000, $C023, $24B0, $0060, $C041, $24B0,
    $0060
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameSanta01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $24B0, $0070, $0020, $0080, $24B0, $0070, $0020, $0080, $0040, $0090,
    $24B0, $00A0, $0040, $0090, $24B0, $00A0
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameSanta02: ActorBodyFrame, {
  header = $04,
  tile_words = [$C341, $C401, $0380, $24B0, $0390, $A4B1, $0420, $24B0, $C434],
  block_offsets = [
    { packed_y = $EF, packed_x = $75 }, { packed_y = $EF, packed_x = $05 },
    { packed_y = $7F, packed_x = $6D }, { packed_y = $7F, packed_x = $7D }
  ]
}

dataStruct FrameSanta03: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $24B0, $0000, $C0B1, $0010, $24B0, $C101, $C0D1, $24B0, $00F0, $C122,
    $24B0
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameSanta04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $24B0, $0000, $C151, $0010, $24B0, $C1A1, $C171, $24B0, $0190, $C1C1,
    $0330, $24B0
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSanta05: ActorBodyFrame, {
  header = $04,
  tile_words = [$24B0, $0070, $C201, $01F0, $24B0, $C281, $C223, $0270, $A4B2],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $76 }, { packed_y = $00, packed_x = $06 }
  ]
}

dataStruct FrameSanta06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $24B0, $0070, $C2A1, $01F0, $24B0, $C2E1, $C2C1, $24B0, $01E0, $C302,
    $24B0
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSanta07: ActorBodyFrame, {
  header = $04,
  tile_words = [$C344, $24B0, $0390, $24B0, $C3A4, $24B0, $03F0, $24B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $75 }, { packed_y = $F0, packed_x = $05 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameSanta08: ActorBodyFrame, {
  header = $04,
  tile_words = [$C341, $C481, $0380, $24B0, $0390, $24B0, $C4A4, $24B0, $04F0, $24B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $75 }, { packed_y = $EF, packed_x = $05 },
    { packed_y = $7F, packed_x = $75 }, { packed_y = $7F, packed_x = $05 }
  ]
}

dataStruct FrameSanta09: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C341, $C501, $0380, $24B0, $0390, $24B0, $C532, $0260, $0520, $24B0,
    $03F0, $24B0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $75 }, { packed_y = $F0, packed_x = $05 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameEmperorVandole00: ActorBodyFrame, {
  header = $04,
  tile_words = [$1F50, $C002, $1F50, $C005, $0570, $C032, $0570],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameEmperorVandole01: ActorBodyFrame, {
  header = $04,
  tile_words = [$1F50, $01A0, $C281, $0210, $1F50, $C2E1, $C2A3, $C303],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameEmperorVandole02: ActorBodyFrame, {
  header = $04,
  tile_words = [$9F52, $03F0, $C341, $0400, $0370, $C414, $1F50, $0460, $1F50],
  block_offsets = [
    { packed_y = $EF, packed_x = $6A }, { packed_y = $EF, packed_x = $7A },
    { packed_y = $7F, packed_x = $72 }, { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameEmperorVandole03: ActorBodyFrame, {
  header = $04,
  tile_words = [$1F50, $C002, $0070, $1F50, $C081, $C033, $C0A3],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameEmperorVandole04: ActorBodyFrame, {
  header = $04,
  tile_words = [$1F50, $0000, $C0E1, $0070, $1F50, $C141, $C103, $C163],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameEmperorVandole05: ActorBodyFrame, {
  header = $04,
  tile_words = [$1F50, $C1A2, $0210, $1F50, $C221, $C1D3, $C243],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameEmperorVandole06: ActorBodyFrame, {
  header = $04,
  tile_words = [$9F52, $0380, $C343, $1F50, $03D0, $1F50, $03E0, $C393],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $6A }, { packed_y = $00, packed_x = $7A }
  ]
}

dataStruct FrameEmperorVandole07: ActorBodyFrame, {
  header = $04,
  tile_words = [$9F52, $03F0, $C341, $C471, $1F50, $04D0, $1F50, $04E0, $C493],
  block_offsets = [
    { packed_y = $EF, packed_x = $6A }, { packed_y = $EF, packed_x = $7A },
    { packed_y = $7F, packed_x = $6A }, { packed_y = $7F, packed_x = $7A }
  ]
}

dataStruct FrameEmperorVandole08: ActorBodyFrame, {
  header = $04,
  tile_words = [$9F52, $03F0, $C341, $C4F1, $1F50, $0550, $1F50, $0560, $C513],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $6A }, { packed_y = $00, packed_x = $7A }
  ]
}

dataStruct FrameGeshtar00: ActorBodyFrame, {
  header = $04,
  tile_words = [$19B0, $00E0, $C381, $0110, $19B0, $C331, $C3E3, $C181, $0670, $01B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameGeshtar01: ActorBodyFrame, {
  header = $04,
  tile_words = [$19B0, $0370, $C351, $19B0, $0370, $C351, $C3A3, $C3A3],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameGeshtar02: ActorBodyFrame, {
  header = $04,
  tile_words = [$99B2, $0520, $C421, $C501, $C534, $19B0, $0580, $19B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $68 }, { packed_y = $EF, packed_x = $78 },
    { packed_y = $7F, packed_x = $71 }, { packed_y = $7F, packed_x = $01 }
  ]
}

dataStruct FrameGeshtar03: ActorBodyFrame, {
  header = $04,
  tile_words = [$19B0, $C003, $19B0, $C049],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameGeshtar04: ActorBodyFrame, {
  header = $04,
  tile_words = [$19B0, $C0E3, $19B0, $C129],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameGeshtar05: ActorBodyFrame, {
  header = $04,
  tile_words = [$01D0, $19B0, $01F0, $0130, $19B0, $01C0, $00F0, $01E0, $C183, $C143],
  block_offsets = [
    { packed_y = $EF, packed_x = $F0 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameGeshtar06: ActorBodyFrame, {
  header = $04,
  tile_words = [$0210, $19B0, $0230, $0050, $19B0, $0200, $0010, $0220, $C0A3, $C063],
  block_offsets = [
    { packed_y = $F0, packed_x = $F1 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $F1 }, { packed_y = $00, packed_x = $81 }
  ]
}

dataStruct FrameGeshtar07: ActorBodyFrame, {
  header = $04,
  tile_words = [$19B0, $C253, $19B0, $C2A6, $0190, $0320, $01B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameGeshtar09: ActorBodyFrame, {
  header = $04,
  tile_words = [$99B2, $0460, $C423, $04C0, $0470, $04D0, $0490, $0480, $19B0, $C4A1],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameGeshtar0A: ActorBodyFrame, {
  header = $04,
  tile_words = [$99B2, $05D0, $C421, $C5B1, $C5E4, $19B0, $0630, $19B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $68 }, { packed_y = $EF, packed_x = $78 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameGeshtar0B: ActorBodyFrame, {
  header = $04,
  tile_words = [$19B0, $0420, $C651, $0430, $19B0, $C687, $C591],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameFanha00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $12B0, $0000, $C151, $0010, $12B0, $0030, $0190, $C171, $12B0, $01E0,
    $C1A3
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameFanha01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $12B0, $02A0, $C421, $02B0, $12B0, $C481, $C442, $0780, $C4A1, $0370,
    $12B0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameFanha02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C591, $C655],
  block_offsets = [{ packed_y = $EF, packed_x = $7A }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameFanha03: ActorBodyFrame, {
  header = $04,
  tile_words = [$92B2, $0040, $C003, $12B0, $0050, $12B0, $00A0, $C063],
  block_offsets = [
    { packed_y = $F0, packed_x = $67 }, { packed_y = $F0, packed_x = $77 },
    { packed_y = $00, packed_x = $69 }, { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameFanha04: ActorBodyFrame, {
  header = $04,
  tile_words = [$92B2, $00C0, $C001, $00D0, $0030, $C0E1, $12B0, $0140, $C103],
  block_offsets = [
    { packed_y = $EF, packed_x = $68 }, { packed_y = $EF, packed_x = $78 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameFanha05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $12B0, $0000, $C151, $0010, $12B0, $0030, $0190, $C171, $12B0, $01E0,
    $C1A3
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameFanha06: ActorBodyFrame, {
  header = $04,
  tile_words = [$12B0, $0000, $01F0, $0160, $0010, $12B0, $C251, $C213, $C272, $12B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameFanha07: ActorBodyFrame, {
  header = $04,
  tile_words = [$12B0, $02A0, $C2C1, $02B0, $12B0, $C2E8, $12B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameFanha08: ActorBodyFrame, {
  header = $04,
  tile_words = [$12B0, $02A0, $02C0, $0380, $02B0, $12B0, $C3D1, $C393, $C3F2, $12B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameFanha09: ActorBodyFrame, {
  header = $04,
  tile_words = [$12B0, $02A0, $C421, $02B0, $12B0, $C481, $C443, $C4A2, $12B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameFanha0A: ActorBodyFrame, {
  header = $04,
  tile_words = [$12B0, $02A0, $C4D1, $02B0, $12B0, $C531, $C4F3, $C553],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameFanha0B: ActorBodyFrame, {
  header = $04,
  tile_words = [$C593, $92B2, $02C0, $C5D7],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $F0, packed_x = $8A },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameFanha0C: ActorBodyFrame, {
  header = $02,
  tile_words = [$C591, $C651, $C6B3],
  block_offsets = [{ packed_y = $EF, packed_x = $7A }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameFanha0D: ActorBodyFrame, {
  header = $04,
  tile_words = [$92B2, $0700, $C591, $C713, $12B0, $0760, $0750, $00B0, $0770, $06F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameWhiteCloakedFigure00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0100, $0010, $C111, $0100, $0010, $C111, $C171, $04D0, $01A0, $C171,
    $04D0, $01A0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameWhiteCloakedFigure01: ActorBodyFrame, {
  header = $04,
  tile_words = [$0000, $01B0, $C281, $01E0, $02C0, $C2A1, $C2D4, $0B10, $0320, $0B10],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FrameWhiteCloakedFigure02: ActorBodyFrame, {
  header = $04,
  tile_words = [$8B12, $0430, $C371, $0440, $03A0, $0B10, $03C0, $0B10, $03E0, $C453],
  block_offsets = [
    { packed_y = $6F, packed_x = $68 }, { packed_y = $EF, packed_x = $78 },
    { packed_y = $7F, packed_x = $68 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameWhiteCloakedFigure03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C00F],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameWhiteCloakedFigure04: ActorBodyFrame, {
  header = $04,
  tile_words = [$0100, $0010, $C111, $0100, $0010, $C119],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameWhiteCloakedFigure05: ActorBodyFrame, {
  header = $04,
  tile_words = [$0B10, $C1BB, $0B10, $0270, $0B10],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FrameWhiteCloakedFigure06: ActorBodyFrame, {
  header = $04,
  tile_words = [$8B12, $03B0, $C373, $C3C4, $0B10, $C411],
  block_offsets = [
    { packed_y = $70, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameWhiteCloakedFigure07: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $8B12, $0430, $C371, $0440, $03A0, $0B10, $03C0, $0B10, $04E0, $0450,
    $C4A2
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $68 }, { packed_y = $EF, packed_x = $78 },
    { packed_y = $7F, packed_x = $68 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameWhiteCloakedFigure08: ActorBodyFrame, {
  header = $04,
  tile_words = [$8B12, $0430, $C371, $C4F1, $0B10, $03C0, $0B10, $04E0, $C513],
  block_offsets = [
    { packed_y = $70, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameWhiteCloakedFigure09: ActorBodyFrame, {
  header = $04,
  tile_words = [$C042, $0550, $C042, $0550, $C333, $C333],
  block_offsets = [
    { packed_y = $F0, packed_x = $F0 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSheex00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $02D0, $0000, $02E0, $0020, $0010, $0890, $0030, $0210, $C261, $0880,
    $0290, $C261, $0880, $0290
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSheex01: ActorBodyFrame, {
  header = $04,
  tile_words = [$01F0, $0310, $07A0, $0330, $0320, $0890, $0340, $07B0, $C3F3, $C3B3],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameSheex02: ActorBodyFrame, {
  header = $04,
  tile_words = [$A532, $0640, $0570, $0630, $C651, $2530, $0680, $2530, $C694],
  block_offsets = [
    { packed_y = $EF, packed_x = $6A }, { packed_y = $EF, packed_x = $7A },
    { packed_y = $7F, packed_x = $68 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameSheex03: ActorBodyFrame, {
  header = $04,
  tile_words = [$0100, $0000, $0120, $0020, $0010, $2530, $0030, $C168],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameSheex04: ActorBodyFrame, {
  header = $04,
  tile_words = [$01F0, $0040, $0200, $0060, $0050, $0890, $0070, $C218],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameSheex05: ActorBodyFrame, {
  header = $04,
  tile_words = [$02D0, $0080, $0390, $00A0, $0090, $02F0, $00B0, $03A0, $C263, $C223],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameSheex06: ActorBodyFrame, {
  header = $04,
  tile_words = [$2530, $00C0, $02A0, $00E0, $00D0, $02B0, $00F0, $0430, $C1B3, $C173],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $F1 }, { packed_y = $00, packed_x = $81 }
  ]
}

dataStruct FrameSheex07: ActorBodyFrame, {
  header = $04,
  tile_words = [$0100, $0310, $0670, $0330, $0320, $2530, $0340, $0160, $C483, $C443],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $EF }, { packed_y = $00, packed_x = $FF }
  ]
}

dataStruct FrameSheex08: ActorBodyFrame, {
  header = $04,
  tile_words = [$02D0, $0310, $0390, $0330, $0320, $02F0, $0340, $C3A8],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameSheex09: ActorBodyFrame, {
  header = $04,
  tile_words = [$2530, $0310, $02A0, $0330, $0320, $02B0, $0340, $C438],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameSheex0A: ActorBodyFrame, {
  header = $04,
  tile_words = [$A532, $05B0, $C573, $0790, $C5D2, $0790, $C602],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameSheex0B: ActorBodyFrame, {
  header = $04,
  tile_words = [$2530, $0570, $C6F1, $0630, $2530, $C716, $2530, $0780, $2530],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameSheex0C: ActorBodyFrame, {
  header = $04,
  tile_words = [$2530, $0570, $C7C1, $0630, $2530, $C7E9],
  block_offsets = [
    { packed_y = $F0, packed_x = $72 }, { packed_y = $F0, packed_x = $02 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameFlammieHead0: ActorBodyFrame, {
  header = $03,
  tile_words = [$C009, $8EB1],
  block_offsets = [
    { packed_y = $DA, packed_x = $70 }, { packed_y = $DA, packed_x = $00 },
    { packed_y = $EA, packed_x = $78 }
  ]
}

dataStruct FrameFlammieHead1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C007, $C0A1, $8EB1],
  block_offsets = [
    { packed_y = $DB, packed_x = $70 }, { packed_y = $DB, packed_x = $00 },
    { packed_y = $EB, packed_x = $78 }
  ]
}

dataStruct FrameEmpireSoldier00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0170, $0BD0, $01B0, $0110, $0170, $0BD0, $01B0, $C112, $05E0, $0BD0,
    $C121, $05E0, $0BD0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $F0 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameEmpireSoldier01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0330, $0BD0, $0360, $02A0, $0330, $0BD0, $0360, $02A0, $02C0, $02F0,
    $05F0, $0BD0, $02C0, $02F0, $05F0, $0BD0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $F0 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameEmpireSoldier02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C571, $0410, $05A0, $C433],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameEmpireSoldier03: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0BD0, $0160, $0020, $0180, $0170, $0BD0, $0190, $0070, $C041, $0BD0,
    $0090, $0080, $8BD2
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameEmpireSoldier04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0BD0, $0160, $00C0, $01A0, $0170, $0BD0, $01B0, $0110, $C0E1, $0BD0,
    $0140, $C121, $0150, $0BD0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameEmpireSoldier05: ActorBodyFrame, {
  header = $04,
  tile_words = [$0BD0, $0310, $01D0, $C321, $0BD0, $0340, $C215, $8BD2],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $79 }, { packed_y = $00, packed_x = $09 }
  ]
}

dataStruct FrameEmpireSoldier06: ActorBodyFrame, {
  header = $04,
  tile_words = [$0BD0, $0310, $0270, $0350, $0330, $0BD0, $0360, $C2A5, $8BD2],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $78 }, { packed_y = $7F, packed_x = $08 }
  ]
}

dataStruct FrameEmpireSoldier07: ActorBodyFrame, {
  header = $04,
  tile_words = [$C571, $0390, $0590, $8BD2, $03F0, $C3B3, $0400, $8BD2],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $08, packed_x = $08 }
  ]
}

dataStruct FrameEmpireSoldier08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C571, $0470, $05B0, $C493],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameEmpireSoldier09: ActorBodyFrame, {
  header = $04,
  tile_words = [$0BD0, $0570, $C4D1, $0580, $0BD0, $05C0, $C506, $0300, $0400],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameArmoredGuard00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0010, $0BD0, $C061, $0010, $0BD0, $C061, $C121, $05E0, $0BD0, $C121,
    $05E0, $0BD0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $F0 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameArmoredGuard01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $01F0, $0BD0, $C291, $01F0, $0BD0, $C291, $02C0, $02F0, $05F0, $0BD0,
    $02C0, $02F0, $05F0, $0BD0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $F0 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameArmoredGuard02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C371, $C415],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameArmoredGuard03: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0BD0, $0000, $C021, $0010, $0BD0, $C061, $C041, $0BD0, $0090, $0080,
    $8BD2
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameArmoredGuard04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0BD0, $0000, $C0C1, $0010, $0BD0, $C101, $C0E1, $0BD0, $0140, $C121,
    $0150, $0BD0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameArmoredGuard05: ActorBodyFrame, {
  header = $04,
  tile_words = [$0BD0, $C1C3, $0BD0, $C206, $8BD2],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $01 },
    { packed_y = $00, packed_x = $79 }, { packed_y = $00, packed_x = $09 }
  ]
}

dataStruct FrameArmoredGuard06: ActorBodyFrame, {
  header = $04,
  tile_words = [$0BD0, $01C0, $C271, $01F0, $0BD0, $C296, $8BD2],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $78 }, { packed_y = $7F, packed_x = $08 }
  ]
}

dataStruct FrameArmoredGuard07: ActorBodyFrame, {
  header = $04,
  tile_words = [$C373, $8BD2, $03F0, $C3B3, $0400, $8BD2],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }, { packed_y = $08, packed_x = $08 }
  ]
}

dataStruct FrameArmoredGuard08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C371, $C475],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameArmoredGuard09: ActorBodyFrame, {
  header = $04,
  tile_words = [$0BD0, $0370, $C4D1, $0380, $0BD0, $C4F7, $0300, $0400],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameMeria00: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $0000, $C0E1, $05B0, $0000, $C0E1, $C122, $0420, $C122, $0420],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameMeria01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $05B0, $01A0, $C241, $05B0, $01A0, $C241, $0280, $0560, $02A0, $0570,
    $0280, $0560, $02A0, $0570
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameMeria02: ActorBodyFrame, {
  header = $04,
  tile_words = [$85B2, $03B0, $C301, $03C0, $0330, $85B2, $0410, $C3D3],
  block_offsets = [
    { packed_y = $EF, packed_x = $69 }, { packed_y = $EF, packed_x = $79 },
    { packed_y = $7F, packed_x = $65 }, { packed_y = $7F, packed_x = $75 }
  ]
}

dataStruct FrameMeria03: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $C003, $05B0, $C049],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameMeria04: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $0000, $C0E1, $0030, $05B0, $C109],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMeria05: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $C1A3, $05B0, $C1E5, $C581, $C541],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameMeria06: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $01A0, $C241, $01D0, $05B0, $C269],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameMeria07: ActorBodyFrame, {
  header = $04,
  tile_words = [$85B2, $0340, $C303, $C354, $05B0, $03A0, $05B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $69 }, { packed_y = $F0, packed_x = $79 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameMeria08: ActorBodyFrame, {
  header = $04,
  tile_words = [$85B2, $0430, $C301, $0440, $0330, $05B0, $0450, $05B0, $C464],
  block_offsets = [
    { packed_y = $EF, packed_x = $69 }, { packed_y = $EF, packed_x = $79 },
    { packed_y = $7F, packed_x = $69 }, { packed_y = $7F, packed_x = $79 }
  ]
}

dataStruct FrameMeria09: ActorBodyFrame, {
  header = $04,
  tile_words = [$85B2, $04B0, $C301, $C4C1, $05B0, $04E0, $05B0, $C4F4],
  block_offsets = [
    { packed_y = $F0, packed_x = $69 }, { packed_y = $F0, packed_x = $79 },
    { packed_y = $00, packed_x = $69 }, { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameMorie00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0030, $3B70, $C041, $0030, $3B70, $C041, $C091, $02A0, $3B70, $C091,
    $02A0, $3B70
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $F0 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $F0 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMorie01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3B70, $0160, $C201, $3B70, $0160, $C201, $C4A1, $3B70, $02B0, $C4A1, $3B70, $02B0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameMorie02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C2C1, $C365],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameMorie03: ActorBodyFrame, {
  header = $04,
  tile_words = [$3B70, $C003, $3B70, $C043, $3B70, $C083, $3B70],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMorie04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3B70, $0000, $C0C1, $0030, $3B70, $C111, $C0E1, $3B70, $0100, $C132,
    $3B70
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameMorie05: ActorBodyFrame, {
  header = $03,
  tile_words = [$C163, $3B70, $01A0, $3B70, $C1B4],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $F8, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameMorie06: ActorBodyFrame, {
  header = $04,
  tile_words = [$3B70, $0160, $C201, $0170, $3B70, $C251, $C221, $3B70, $0240, $C272, $3B70],
  block_offsets = [
    { packed_y = $EF, packed_x = $71 }, { packed_y = $EF, packed_x = $01 },
    { packed_y = $7F, packed_x = $71 }, { packed_y = $7F, packed_x = $01 }
  ]
}

dataStruct FrameMorie07: ActorBodyFrame, {
  header = $03,
  tile_words = [$C2C3, $3B70, $C303, $3B70, $C341],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameMorie08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C2C1, $C3C5],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameMorie09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C2C1, $C426, $3B70, $0490, $3B70],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $75 },
    { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameElineeFrontFacing: ActorBodyFrame, {
  header = $04,
  tile_words = [$36B0, $C002, $36B0, $C006, $C033],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameElineeBackFacing: ActorBodyFrame, {
  header = $04,
  tile_words = [$36B0, $0070, $0010, $0080, $36B0, $0070, $0010, $C084, $C093],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameElineeSideFacing: ActorBodyFrame, {
  header = $03,
  tile_words = [$C0D3, $B6B2, $0150, $C113],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameElineeArmsRaised: ActorBodyFrame, {
  header = $04,
  tile_words = [$0160, $0000, $C171, $0160, $0000, $C175, $C193],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameElineeHandRaised: ActorBodyFrame, {
  header = $04,
  tile_words = [$36B0, $0000, $C1D1, $C223, $C1F1, $02D0, $0210, $C261, $C1B1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameElinee05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $36B0, $0280, $01D0, $0290, $36B0, $0280, $01D0, $0290, $0030, $02A0,
    $C051, $0030, $02A0, $C051
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameElinee06: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $36B0, $02E0, $0010, $02B0, $36B0, $02E0, $0010, $02B0, $0030, $02C0,
    $C051, $0030, $02C0, $C051
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameVillageElder00: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $0340, $C371, $1C30, $0340, $C371, $C0B1, $1C30, $C0D3, $1C30],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameVillageElder01: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $0390, $C3C1, $1C30, $0390, $C3C1, $C1C1, $1C30, $C1E3, $1C30],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameVillageElder02: ActorBodyFrame, {
  header = $03,
  tile_words = [$C3E3, $9C32, $02A0, $C261, $C2C1],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $77, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameVillageElder03: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $C342, $1C30, $C342, $C031, $1C30, $C053, $1C30],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameVillageElder04: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $C392, $1C30, $C392, $C141, $1C30, $C163, $1C30],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameVillageElder05: ActorBodyFrame, {
  header = $03,
  tile_words = [$C3E3, $1C30, $02A0, $1C30, $02B0, $C263],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameVillageElder06: ActorBodyFrame, {
  header = $03,
  tile_words = [$C3E3, $9C32, $02A0, $C261, $C2E1],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $77, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameVillageElder07: ActorBodyFrame, {
  header = $03,
  tile_words = [$C3E3, $1C30, $02A0, $1C30, $0330, $0260, $C302],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameGoldCityResident00: ActorBodyFrame, {
  header = $03,
  tile_words = [$C001, $C093, $33B0, $C0D3, $33B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $70 },
    { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameGoldCityResident01: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1B5, $33B0, $C213, $33B0],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $70 },
    { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameGoldCityResident02: ActorBodyFrame, {
  header = $03,
  tile_words = [$33B0, $0350, $33B0, $0360, $C313, $C373],
  block_offsets = [
    { packed_y = $6F, packed_x = $68 }, { packed_y = $EF, packed_x = $78 },
    { packed_y = $7F, packed_x = $76 }
  ]
}

dataStruct FrameGoldCityResident03: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $B3B2, $0080, $C043],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $78, packed_x = $67 },
    { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameGoldCityResident04: ActorBodyFrame, {
  header = $04,
  tile_words = [$C113, $B3B1, $0150, $33B0, $C164, $B3B2],
  block_offsets = [
    { packed_y = $F0, packed_x = $79 }, { packed_y = $F0, packed_x = $09 },
    { packed_y = $00, packed_x = $79 }, { packed_y = $00, packed_x = $09 }
  ]
}

dataStruct FrameGoldCityResident05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C254, $33B0, $02A0, $B3B1, $02F0, $33B0, $0300, $C2B3],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameGoldCityResident06: ActorBodyFrame, {
  header = $03,
  tile_words = [$0350, $C3C2, $0320, $33B0, $03F0, $33B0, $C403],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $76 }
  ]
}

dataStruct FrameGoldCityResident07: ActorBodyFrame, {
  header = $04,
  tile_words = [$33B0, $0350, $33B0, $0360, $C443, $B3B2, $03B0, $C483],
  block_offsets = [
    { packed_y = $F0, packed_x = $68 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameKing00: ActorBodyFrame, {
  header = $04,
  tile_words = [$2EF0, $C002, $2EF0, $C002, $C043, $C043],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameKing01: ActorBodyFrame, {
  header = $04,
  tile_words = [$2EF0, $C082, $2EF0, $C082, $0040, $C0C2, $0040, $C0C2],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameKing02: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $2EF0, $0330, $C461, $0340, $2EF0, $0360, $2EF0, $C484, $2EF0, $04D0,
    $2EF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $72 }, { packed_y = $EF, packed_x = $02 },
    { packed_y = $7F, packed_x = $72 }, { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameKing03: ActorBodyFrame, {
  header = $04,
  tile_words = [$2EF0, $C003, $2EF0, $C131, $C0F3, $C153],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameKing04: ActorBodyFrame, {
  header = $04,
  tile_words = [$2EF0, $C003, $2EF0, $C131, $C197],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameKing05: ActorBodyFrame, {
  header = $04,
  tile_words = [$2EF0, $C083, $2EF0, $C219],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameKing06: ActorBodyFrame, {
  header = $04,
  tile_words = [$2EF0, $C083, $2EF0, $C211, $C2B7],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameKing07: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $AEF2, $0460, $C331, $04E0, $0360, $C4F2, $0530, $0520, $2EF0, $03E0,
    $2EF0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameKing08: ActorBodyFrame, {
  header = $04,
  tile_words = [$AEF2, $0370, $C331, $03F0, $0360, $C404, $2EF0, $0450, $2EF0],
  block_offsets = [
    { packed_y = $EF, packed_x = $6A }, { packed_y = $EF, packed_x = $7A },
    { packed_y = $7F, packed_x = $72 }, { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameKing09: ActorBodyFrame, {
  header = $04,
  tile_words = [$AEF2, $0370, $C333, $C384, $2EF0, $03D0, $2EF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FrameThanatos00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0070, $05B0, $C141, $0070, $05B0, $C141, $0570, $0170, $0580, $0190,
    $0570, $0170, $0580, $0190
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $F0 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $F0 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameThanatos01: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $01B0, $0270, $01D0, $05B0, $01B0, $0270, $01D0, $C283, $C283],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameThanatos02: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $05B0, $0310, $C3D1, $0320, $05B0, $C431, $C3F3, $0450, $05B0, $0460,
    $05B0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $72 }, { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameThanatos03: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $C012, $0070, $05B0, $C081, $C041, $05B0, $0060, $C0A3],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameThanatos04: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $0010, $C0E1, $0070, $05B0, $C141, $C103, $C163],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameThanatos05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C1A3, $0220, $05B0, $C231, $C1E3, $0250, $05B0, $0260, $05B0],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameThanatos06: ActorBodyFrame, {
  header = $04,
  tile_words = [$05B0, $01B0, $0270, $01D0, $0220, $05B0, $0230, $02C0, $C283, $C2D3],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameThanatos07: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $05B0, $0310, $C331, $0320, $05B0, $C391, $C353, $03B0, $05B0, $03C0,
    $05B0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FrameThanatos08: ActorBodyFrame, {
  header = $03,
  tile_words = [$C311, $C471, $85B2, $04D0, $C493],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7B, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameThanatos09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C551, $C4E1, $85B2, $0540, $C503],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $7E, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameElliottStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $0000, $C461, $3FF0, $0000, $C463, $3FF0, $04A0, $C481, $3FF0,
    $04A0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameElliottStandingUp: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $0140, $0460, $04B0, $3FF0, $0140, $0460, $C4B2, $3FF0, $04E0,
    $C4C1, $3FF0, $04E0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameElliott02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C291, $0330, $02C0, $C353],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameElliott03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $3FF0, $0040, $3FF0, $0060, $0050, $3FF0, $0070, $3FF0, $C083],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $78, packed_x = $67 },
    { packed_y = $F8, packed_x = $07 }, { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameElliott04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3FF0, $0000, $C0C1, $0010, $3FF0, $C0E2, $04F0, $3FF0, $0120, $03F0,
    $0110, $0130, $3FF0
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $00 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameElliottWalkingUp1: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $0140, $0180, $0160, $0150, $3FF0, $0170, $C195, $BFF2],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $7F },
    { packed_y = $00, packed_x = $77 }, { packed_y = $00, packed_x = $07 }
  ]
}

dataStruct FrameElliottWalkingUp2: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C141, $C201, $3FF0, $01F0, $3FF0, $0230, $0220, $3FF0, $0240, $3FF0,
    $C253
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $77, packed_x = $68 },
    { packed_y = $F7, packed_x = $08 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameElliott07: ActorBodyFrame, {
  header = $03,
  tile_words = [$C293, $3FF0, $02D0, $0310, $02F0, $02E0, $3FF0, $0300, $0320],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameElliott08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C291, $0390, $0340, $C3A3],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameElliott09: ActorBodyFrame, {
  header = $03,
  tile_words = [$C291, $03E0, $0340, $C404, $3FF0, $0450, $3FF0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameTimothyStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3AF0, $0000, $3AF0, $0010, $3AF0, $0000, $3AF0, $0010, $3AF0, $02B0,
    $3AF0, $02C0, $3AF0, $02B0, $3AF0, $02C0
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameTimothy01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3AF0, $00C0, $3AF0, $00D0, $3AF0, $00C0, $3AF0, $00D0, $3AF0, $02D0,
    $3AF0, $02E0, $3AF0, $02D0, $3AF0, $02E0
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameTimothyStandingSideSelector02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C183, $C213],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameTimothyWalkingDown1: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3AF0, $0000, $3AF0, $0010, $3AF0, $0000, $3AF0, $0010, $3AF0, $0020,
    $BAF1, $C033
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $67 }, { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameTimothyWalkingDown2: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3AF0, $0000, $3AF0, $0010, $3AF0, $0000, $3AF0, $0010, $3AF0, $0070,
    $BAF1, $C083
  ],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $68 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameTimothy05: ActorBodyFrame, {
  header = $04,
  tile_words = [$3AF0, $00C0, $3AF0, $00D0, $3AF0, $00C0, $3AF0, $C0D5, $BAF2],
  block_offsets = [
    { packed_y = $70, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $79 }, { packed_y = $00, packed_x = $09 }
  ]
}

dataStruct FrameTimothy06: ActorBodyFrame, {
  header = $04,
  tile_words = [$3AF0, $00C0, $3AF0, $00D0, $3AF0, $00C0, $3AF0, $00D0, $C134, $BAF2],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $76 }, { packed_y = $7F, packed_x = $06 }
  ]
}

dataStruct FrameTimothyWalkingSide1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C183, $BAF2, $0200, $C1C3],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameTimothyStandingSideSelector08: ActorBodyFrame, {
  header = $02,
  tile_words = [$C183, $C253],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameTimothyWalkingSide2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C183, $BAF2, $0200, $C291, $C1E1],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRebelSewerGuard00: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C095],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameRebelSewerGuard01: ActorBodyFrame, {
  header = $03,
  tile_words = [$C0F1, $C176, $B752],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $76 },
    { packed_y = $7F, packed_x = $06 }
  ]
}

dataStruct FrameRebelSewerGuard02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1E1, $C2D5],
  block_offsets = [{ packed_y = $EF, packed_x = $77 }, { packed_y = $7F, packed_x = $77 }]
}

dataStruct FrameRebelSewerGuard03: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $3750, $0040, $B751, $C053],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $79, packed_x = $67 },
    { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameRebelSewerGuard04: ActorBodyFrame, {
  header = $02,
  tile_words = [$C0F7],
  block_offsets = [{ packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $76 }]
}

dataStruct FrameRebelSewerGuard05: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1E1, $C335, $B751, $0390, $3750],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameRebelSewerGuard06: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1E1, $C275],
  block_offsets = [{ packed_y = $EF, packed_x = $77 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameRebelSewerGuard07: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1E7, $B751, $0260, $3750],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameResistanceGirl00: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C095],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $FF, packed_x = $78 }]
}

dataStruct FrameResistanceGirl01: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C165],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $FF, packed_x = $78 }]
}

dataStruct FrameResistanceGirl02: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1C1, $C255],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $FF, packed_x = $78 }]
}

dataStruct FrameResistanceGirl03: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $B3B2, $C044],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F3, packed_x = $67 },
    { packed_y = $80, packed_x = $77 }
  ]
}

dataStruct FrameResistanceGirl04: ActorBodyFrame, {
  header = $02,
  tile_words = [$C001, $C105],
  block_offsets = [{ packed_y = $F0, packed_x = $77 }, { packed_y = $80, packed_x = $75 }]
}

dataStruct FrameResistanceGirl05: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1C2, $0260, $B3B2, $0220, $C201, $C231],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $80, packed_x = $78 }
  ]
}

dataStruct FrameResistanceGirl06: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1C1, $C2B5],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $FF, packed_x = $78 }]
}

dataStruct FrameResistanceGirl07: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1C1, $C311, $B3B2, $0220, $C333],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $69 },
    { packed_y = $80, packed_x = $79 }
  ]
}

dataStruct FrameBlondeManStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [$B031, $C111, $00D0, $3030, $00E0, $3030, $C093, $00F0, $0450, $B031],
  block_offsets = [
    { packed_y = $67, packed_x = $F8 }, { packed_y = $77, packed_x = $EF },
    { packed_y = $F7, packed_x = $FF }, { packed_y = $87, packed_x = $F8 }
  ]
}

dataStruct FrameBlondeManStandingUp: ActorBodyFrame, {
  header = $03,
  tile_words = [$C131, $C1C2, $B032, $C1F3],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7D, packed_x = $08 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameBlondeManStandingSide: ActorBodyFrame, {
  header = $02,
  tile_words = [$C291, $C335],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameBlondeManWalkDown1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C003, $B032, $C044],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $74, packed_x = $67 },
    { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameBlondeManWalkDown2: ActorBodyFrame, {
  header = $04,
  tile_words = [$B031, $C001, $C094, $3030, $00E0, $3030, $C0F1, $B031],
  block_offsets = [
    { packed_y = $67, packed_x = $78 }, { packed_y = $F7, packed_x = $71 },
    { packed_y = $F7, packed_x = $01 }, { packed_y = $07, packed_x = $78 }
  ]
}

dataStruct FrameBlondeManWalkDown3: ActorBodyFrame, {
  header = $04,
  tile_words = [$B031, $C111, $00D0, $3030, $00E0, $3030, $C093, $C0F1, $B031],
  block_offsets = [
    { packed_y = $67, packed_x = $F8 }, { packed_y = $77, packed_x = $EF },
    { packed_y = $F7, packed_x = $FF }, { packed_y = $07, packed_x = $F8 }
  ]
}

dataStruct FrameBlondeManWalkDown4: ActorBodyFrame, {
  header = $03,
  tile_words = [$C111, $C021, $B032, $C044],
  block_offsets = [
    { packed_y = $F0, packed_x = $F8 }, { packed_y = $F4, packed_x = $88 },
    { packed_y = $00, packed_x = $F8 }
  ]
}

dataStruct FrameBlondeManWalkUp1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C133, $01B0, $B032, $C173],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $7D, packed_x = $07 },
    { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameBlondeManWalkUp2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C131, $C271, $01E0, $B032, $C1F3],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7D, packed_x = $E8 },
    { packed_y = $7F, packed_x = $F8 }
  ]
}

dataStruct FrameBlondeManWalkUp3: ActorBodyFrame, {
  header = $03,
  tile_words = [$C131, $C251, $01B0, $B032, $C173],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $7D, packed_x = $E9 },
    { packed_y = $00, packed_x = $F9 }
  ]
}

dataStruct FrameBlondeManWalkSide1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C293, $3030, $02D0, $3030, $C2E4],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameBlondeManWalkSide2: ActorBodyFrame, {
  header = $02,
  tile_words = [$C291, $C395],
  block_offsets = [{ packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameBlondeManWalkSide3: ActorBodyFrame, {
  header = $03,
  tile_words = [$C291, $C3F5, $0230, $3030, $0240, $3030],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $78 },
    { packed_y = $00, packed_x = $08 }
  ]
}

dataStruct FrameWomanHatStandingDown: ActorBodyFrame, {
  header = $03,
  tile_words = [$2BD0, $00A0, $2BD0, $0430, $2BD0, $00A0, $2BD0, $C434],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameWomanHatWalkingUp1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C1D5, $2BD0, $C233, $2BD0],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $00, packed_x = $6F },
    { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameWomanHatStandingSide: ActorBodyFrame, {
  header = $02,
  tile_words = [$C271, $C305],
  block_offsets = [{ packed_y = $EF, packed_x = $76 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameWomanHatWalkingDown1: ActorBodyFrame, {
  header = $04,
  tile_words = [$C004, $2BD0, $0040, $ABD3, $0090, $C053],
  block_offsets = [
    { packed_y = $F0, packed_x = $77 }, { packed_y = $F0, packed_x = $07 },
    { packed_y = $78, packed_x = $67 }, { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameWomanHatWalkingDown2: ActorBodyFrame, {
  header = $04,
  tile_words = [$C0A3, $ABD2, $00F0, $00E0, $ABD2, $C103],
  block_offsets = [
    { packed_y = $EF, packed_x = $77 }, { packed_y = $77, packed_x = $68 },
    { packed_y = $F7, packed_x = $07 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameWomanHatWalkingUp2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C143, $ABD2, $C184],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $78, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameWomanHatWalkingSide1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C273, $ABD2, $02F0, $C2B3],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameWomanHatWalkingSide2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C271, $C361, $2BD0, $0380, $ABD1, $C393],
  block_offsets = [
    { packed_y = $EF, packed_x = $76 }, { packed_y = $7F, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameWomanHatWalkingSide3: ActorBodyFrame, {
  header = $03,
  tile_words = [$C271, $C3D1, $2BD0, $0380, $2BD0, $02F0, $C3F3],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameWomanPonytailStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [$C163, $2750, $0160, $2750, $0180, $C1A4, $2750, $01F0, $2750],
  block_offsets = [
    { packed_y = $EF, packed_x = $74 }, { packed_y = $EF, packed_x = $84 },
    { packed_y = $7F, packed_x = $74 }, { packed_y = $7F, packed_x = $04 }
  ]
}

dataStruct FrameWomanPonytailStandingUp: ActorBodyFrame, {
  header = $04,
  tile_words = [$C0A4, $2750, $00F0, $2750, $C104, $2750, $0150, $2750],
  block_offsets = [
    { packed_y = $F0, packed_x = $75 }, { packed_y = $F0, packed_x = $05 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameWomanPonytailStandingSide: ActorBodyFrame, {
  header = $04,
  tile_words = [$A752, $0040, $C003, $A752, $C054],
  block_offsets = [
    { packed_y = $EF, packed_x = $69 }, { packed_y = $EF, packed_x = $79 },
    { packed_y = $77, packed_x = $6A }, { packed_y = $7F, packed_x = $7A }
  ]
}

dataStruct FrameWomanPonytailWalkDown: ActorBodyFrame, {
  header = $04,
  tile_words = [$C204, $2750, $0250, $2750, $C264, $2750, $02B0, $2750],
  block_offsets = [
    { packed_y = $F0, packed_x = $74 }, { packed_y = $F0, packed_x = $04 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FrameWomanPonytailWalkUp: ActorBodyFrame, {
  header = $04,
  tile_words = [$C2C4, $2750, $0310, $A751, $0320, $A751, $C333],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameWomanPonytailWalkSide1: ActorBodyFrame, {
  header = $04,
  tile_words = [$A752, $03B0, $C373, $C3C4, $2750, $0410, $2750],
  block_offsets = [
    { packed_y = $F0, packed_x = $6A }, { packed_y = $F0, packed_x = $7A },
    { packed_y = $00, packed_x = $72 }, { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameWomanPonytailWalkSide2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C423, $2750, $0460, $2750, $C474],
  block_offsets = [
    { packed_y = $EF, packed_x = $79 }, { packed_y = $F7, packed_x = $69 },
    { packed_y = $7F, packed_x = $79 }
  ]
}

dataStruct FrameWomanPonytailWalkSide3: ActorBodyFrame, {
  header = $04,
  tile_words = [$A752, $0500, $C4C3, $C514, $2750, $0560, $2750],
  block_offsets = [
    { packed_y = $F0, packed_x = $69 }, { packed_y = $F0, packed_x = $79 },
    { packed_y = $00, packed_x = $73 }, { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FrameRaccoonCapBoy00: ActorBodyFrame, {
  header = $04,
  tile_words = [$A1D2, $0000, $A1D2, $0000, $21D0, $0060, $A1D1, $C073],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $68 }, { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameRaccoonCapBoy01: ActorBodyFrame, {
  header = $04,
  tile_words = [$A1D2, $00B0, $A1D2, $00B0, $21D0, $0110, $A1D1, $C123],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $68 }, { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameRaccoonCapBoy02: ActorBodyFrame, {
  header = $02,
  tile_words = [$A1D1, $C161, $C1E3],
  block_offsets = [{ packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameRaccoonCapBoy03: ActorBodyFrame, {
  header = $04,
  tile_words = [$A1D2, $0000, $A1D2, $0000, $21D0, $0050, $A1D1, $C013],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $70, packed_x = $FF },
    { packed_y = $00, packed_x = $67 }, { packed_y = $00, packed_x = $77 }
  ]
}

dataStruct FrameRaccoonCapBoy04: ActorBodyFrame, {
  header = $04,
  tile_words = [$A1D2, $00B0, $A1D2, $00B0, $21D0, $00C0, $A1D1, $C0D3],
  block_offsets = [
    { packed_y = $70, packed_x = $71 }, { packed_y = $70, packed_x = $81 },
    { packed_y = $00, packed_x = $69 }, { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameRaccoonCapBoy05: ActorBodyFrame, {
  header = $03,
  tile_words = [$A1D1, $C166, $21D0, $01D0, $21D0],
  block_offsets = [
    { packed_y = $70, packed_x = $78 }, { packed_y = $00, packed_x = $72 },
    { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameRaccoonCapBoy06: ActorBodyFrame, {
  header = $02,
  tile_words = [$A1D1, $C161, $C223],
  block_offsets = [{ packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameRaccoonCapBoy07: ActorBodyFrame, {
  header = $02,
  tile_words = [$A1D1, $C161, $C263],
  block_offsets = [{ packed_y = $70, packed_x = $78 }, { packed_y = $00, packed_x = $79 }]
}

dataStruct FrameYoungGirlWalkingDown1: ActorBodyFrame, {
  header = $04,
  tile_words = [$9F32, $0000, $9F32, $0000, $C074, $1F30, $00C0, $1F30],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $80 },
    { packed_y = $7F, packed_x = $77 }, { packed_y = $7F, packed_x = $07 }
  ]
}

dataStruct FrameYoungGirlWalkingUp1: ActorBodyFrame, {
  header = $03,
  tile_words = [$9F31, $00D0, $0140, $01A0, $1F30, $00C0, $1F30, $C163],
  block_offsets = [
    { packed_y = $6F, packed_x = $F9 }, { packed_y = $7F, packed_x = $E9 },
    { packed_y = $7F, packed_x = $F9 }
  ]
}

dataStruct FrameYoungGirlStandingSide: ActorBodyFrame, {
  header = $02,
  tile_words = [$9F31, $0210, $01C0, $C223],
  block_offsets = [{ packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $78 }]
}

dataStruct FrameYoungGirlWalkingDown2: ActorBodyFrame, {
  header = $04,
  tile_words = [$9F32, $0000, $9F32, $C004, $0060, $1F30, $0050, $1F30],
  block_offsets = [
    { packed_y = $70, packed_x = $6F }, { packed_y = $70, packed_x = $FF },
    { packed_y = $00, packed_x = $76 }, { packed_y = $00, packed_x = $06 }
  ]
}

dataStruct FrameYoungGirlWalkingUp2: ActorBodyFrame, {
  header = $03,
  tile_words = [$9F31, $C0D1, $0130, $9F32, $C0F3],
  block_offsets = [
    { packed_y = $70, packed_x = $FA }, { packed_y = $00, packed_x = $EA },
    { packed_y = $00, packed_x = $FA }
  ]
}

dataStruct FrameYoungGirlWalkingSide1: ActorBodyFrame, {
  header = $02,
  tile_words = [$9F31, $C1B5],
  block_offsets = [{ packed_y = $70, packed_x = $78 }, { packed_y = $00, packed_x = $78 }]
}

dataStruct FrameYoungGirlWalkingSide2: ActorBodyFrame, {
  header = $02,
  tile_words = [$9F31, $0260, $01C0, $C273],
  block_offsets = [{ packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $77 }]
}

dataStruct FrameYoungGirlWalkingSide3: ActorBodyFrame, {
  header = $03,
  tile_words = [$9F31, $02B0, $01C0, $1F30, $0150, $9F31, $C2C3],
  block_offsets = [
    { packed_y = $70, packed_x = $78 }, { packed_y = $00, packed_x = $69 },
    { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameElderlyManStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $0000, $C091, $1C30, $0000, $C093, $1C30, $C0D3, $1C30],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameElderlyManStandingUp: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $0110, $C1A1, $1C30, $0110, $C1A3, $1C30, $C1E3, $1C30],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameElderlyManStandingSide: ActorBodyFrame, {
  header = $03,
  tile_words = [$C223, $9C32, $02A0, $C261, $C2C1],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $77, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameElderlyManDownStep: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $C002, $1C30, $C004, $1C30, $C053, $1C30],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameElderlyManUpStep: ActorBodyFrame, {
  header = $04,
  tile_words = [$1C30, $C112, $1C30, $C114, $1C30, $C163, $1C30],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameElderlyManSideStep1: ActorBodyFrame, {
  header = $03,
  tile_words = [$C223, $1C30, $02A0, $1C30, $02B0, $C263],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameElderlyManSideStep2: ActorBodyFrame, {
  header = $03,
  tile_words = [$C223, $9C32, $02A0, $C261, $C2E1],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $77, packed_x = $68 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameElderlyManSideStep3: ActorBodyFrame, {
  header = $03,
  tile_words = [$C223, $1C30, $02A0, $1C30, $0330, $0260, $C302],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $68 },
    { packed_y = $00, packed_x = $78 }
  ]
}

dataStruct FrameGrandmotherStandingDown: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1810, $0000, $1810, $0090, $1810, $0000, $1810, $C092, $1810, $C0C3,
    $1810
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameGrandmotherStandingBack: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1810, $0180, $1810, $0190, $1810, $0180, $1810, $0190, $00A0, $01A0,
    $1810, $01C0, $01B0, $00E0, $01D0, $1810
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameGrandmotherStandingSide: ActorBodyFrame, {
  header = $03,
  tile_words = [$C293, $9811, $02D0, $1810, $C2E3],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $EF, packed_x = $08 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameGrandmotherWalkingFront: ActorBodyFrame, {
  header = $04,
  tile_words = [$1810, $C002, $1810, $C004, $1810, $C053, $1810],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameGrandmotherWalkingBack: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1810, $0100, $1810, $0110, $1810, $0100, $1810, $C112, $1810, $C143,
    $1810
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameGrandmotherWalkingSide1Selector05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C1E4, $9812, $C234, $1810, $0280, $1810],
  block_offsets = [
    { packed_y = $F0, packed_x = $76 }, { packed_y = $F8, packed_x = $06 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameGrandmotherWalkingSide1Selector06: ActorBodyFrame, {
  header = $03,
  tile_words = [$C294, $9812, $C2E1, $C321],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $F7, packed_x = $08 },
    { packed_y = $7F, packed_x = $78 }
  ]
}

dataStruct FrameGrandmotherWalkingSide2: ActorBodyFrame, {
  header = $04,
  tile_words = [$C1E3, $9811, $0220, $9811, $0230, $9811, $0240, $C342],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $F0, packed_x = $08 },
    { packed_y = $00, packed_x = $69 }, { packed_y = $00, packed_x = $79 }
  ]
}

dataStruct FrameMara00: ActorBodyFrame, {
  header = $04,
  tile_words = [$1490, $C002, $1490, $C002, $C091, $1490, $02F0, $C061, $0300, $1490],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMara01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1490, $0180, $0010, $0190, $1490, $0180, $0010, $0190, $C251, $1490,
    $0310, $C1D1, $0320, $1490
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameMara02: ActorBodyFrame, {
  header = $03,
  tile_words = [$C333, $C3D4, $1490, $0420, $1490],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $77 },
    { packed_y = $7F, packed_x = $07 }
  ]
}

dataStruct FrameMara03: ActorBodyFrame, {
  header = $04,
  tile_words = [$1490, $C002, $1490, $C004, $1490, $C053, $1490],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameMara04: ActorBodyFrame, {
  header = $04,
  tile_words = [$1490, $C002, $1490, $C002, $C091, $1490, $00B0, $C061, $00D0, $1490],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMara05: ActorBodyFrame, {
  header = $04,
  tile_words = [$1490, $C002, $1490, $C002, $C0E1, $1490, $C101, $0070, $0120, $1490],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMara06: ActorBodyFrame, {
  header = $04,
  tile_words = [$1490, $C002, $1490, $C002, $C131, $1490, $C151, $0070, $0170, $1490],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameMara07: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1490, $0180, $04E0, $0190, $1490, $0180, $0010, $C192, $1490, $C1C3,
    $1490
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $6F }, { packed_y = $F0, packed_x = $FF },
    { packed_y = $00, packed_x = $6F }, { packed_y = $00, packed_x = $7F }
  ]
}

dataStruct FrameMara08: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1490, $0180, $0010, $0190, $1490, $0180, $0010, $0190, $C201, $1490,
    $C221, $01E0, $0240, $1490
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMara09: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1490, $0180, $0010, $0190, $1490, $0180, $0010, $0190, $0250, $02B0,
    $1490, $C271, $01E0, $0290, $1490
  ],
  block_offsets = [
    { packed_y = $EF, packed_x = $70 }, { packed_y = $EF, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ]
}

dataStruct FrameMara0A: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $1490, $0180, $0010, $0190, $1490, $0180, $0010, $0190, $02A0, $0260,
    $1490, $C2C1, $01E0, $02E0, $1490
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $71 }, { packed_y = $F0, packed_x = $81 },
    { packed_y = $00, packed_x = $71 }, { packed_y = $00, packed_x = $01 }
  ]
}

dataStruct FrameMara0B: ActorBodyFrame, {
  header = $03,
  tile_words = [$C338, $1490, $03C0, $1490],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $73 },
    { packed_y = $00, packed_x = $03 }
  ]
}

dataStruct FrameMara0C: ActorBodyFrame, {
  header = $03,
  tile_words = [$C333, $C434, $1490, $0480, $1490],
  block_offsets = [
    { packed_y = $EF, packed_x = $78 }, { packed_y = $7F, packed_x = $72 },
    { packed_y = $7F, packed_x = $02 }
  ]
}

dataStruct FrameMara0D: ActorBodyFrame, {
  header = $03,
  tile_words = [$C333, $C431, $C494, $1490],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $00, packed_x = $72 },
    { packed_y = $00, packed_x = $02 }
  ]
}

dataStruct FrameMara0E: ActorBodyFrame, {
  header = $04,
  tile_words = [$1490, $C002, $1490, $C002, $C0E1, $1490, $02F0, $C0E1, $1490, $02F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameFlyingDragon00: ActorBodyFrame, {
  header = $07,
  tile_words = [
    $C064, $0CD0, $C0B1, $8CD1, $0110, $0CD0, $C001, $8CD1, $C023, $01B0,
    $00D0, $01A0, $00F0, $00E0, $0120, $0100, $0CD0
  ],
  block_offsets = [
    { packed_y = $F1, packed_x = $78 }, { packed_y = $F1, packed_x = $08 },
    { packed_y = $71, packed_x = $18 }, { packed_y = $01, packed_x = $60 },
    { packed_y = $01, packed_x = $70 }, { packed_y = $01, packed_x = $00 },
    { packed_y = $01, packed_x = $10 }
  ]
}

dataStruct FrameFlyingDragon01: ActorBodyFrame, {
  header = $06,
  tile_words = [
    $8CD2, $0190, $8CD1, $00C0, $0110, $C001, $8CD1, $0020, $0130, $0040,
    $C144, $00E0, $0120, $0100, $0CD0
  ],
  block_offsets = [
    { packed_y = $70, packed_x = $00 }, { packed_y = $70, packed_x = $10 },
    { packed_y = $00, packed_x = $60 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }, { packed_y = $00, packed_x = $10 }
  ]
}

dataStruct FrameFlammieBody0: ActorBodyFrame, {
  header = $04,
  tile_words = [$8EB1, $C0C1, $8EB1, $C0C7, $C161],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameFlammieBody1: ActorBodyFrame, {
  header = $04,
  tile_words = [$8EB1, $C0C1, $8EB1, $C0C7, $C161],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameCannonOperatorArmsIn: ActorBodyFrame, {
  header = $04,
  tile_words = [$8D31, $C001, $8D31, $C005, $C023],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameCannonOperatorArmsOut: ActorBodyFrame, {
  header = $04,
  tile_words = [$8D31, $C061, $8D31, $C065, $C083],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameCannonOperator02: ActorBodyFrame, {
  header = $04,
  tile_words = [$8D31, $0000, $00C0, $8D31, $0000, $C0C4, $C0D3],
  block_offsets = [
    { packed_y = $6F, packed_x = $70 }, { packed_y = $6F, packed_x = $80 },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $80 }
  ]
}

dataStruct FrameCannonOperator03: ActorBodyFrame, {
  header = $04,
  tile_words = [$8D31, $0060, $0110, $8D31, $0060, $0110, $0080, $C122, $0080, $C122],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $80 }
  ]
}

dataStruct FrameMerchantLeft: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $82F1, $0040, $02F0, $C054, $02F0, $00A0, $02F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $7A }, { packed_y = $F0, packed_x = $0A },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FrameMerchantDown: ActorBodyFrame, {
  header = $04,
  tile_words = [$C0B3, $82F1, $00F0, $02F0, $C104, $02F0, $0150, $02F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $78 }, { packed_y = $F0, packed_x = $08 },
    { packed_y = $00, packed_x = $74 }, { packed_y = $00, packed_x = $04 }
  ]
}

dataStruct FrameMerchantRight: ActorBodyFrame, {
  header = $04,
  tile_words = [$C164, $02F0, $01B0, $02F0, $C1C4, $02F0, $0210, $02F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $00, packed_x = $75 }, { packed_y = $00, packed_x = $05 }
  ]
}

dataStruct FrameMerchantUp: ActorBodyFrame, {
  header = $04,
  tile_words = [$82F2, $C229, $02F0, $02C0, $02F0],
  block_offsets = [
    { packed_y = $F0, packed_x = $66 }, { packed_y = $F0, packed_x = $76 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameActorDB00: ActorBodyFrame, {
  header = $04,
  tile_words = [$0080, $3FF0, $C001, $0080, $3FF0, $C001, $C041, $BFF1, $C041, $BFF1],
  block_offsets = [
    { packed_y = $81, packed_x = $70 }, { packed_y = $81, packed_x = $80 },
    { packed_y = $90, packed_x = $70 }, { packed_y = $90, packed_x = $80 }
  ]
}

dataStruct FrameActorDB01: ActorBodyFrame, {
  header = $04,
  tile_words = [$0080, $3FF0, $C001, $0080, $3FF0, $C005, $C023],
  block_offsets = [
    { packed_y = $FB, packed_x = $70 }, { packed_y = $FB, packed_x = $80 },
    { packed_y = $88, packed_x = $70 }, { packed_y = $88, packed_x = $80 }
  ]
}

dataStruct FrameActorDB02: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C003, $C023, $C023],
  block_offsets = [
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $80 },
    { packed_y = $88, packed_x = $70 }, { packed_y = $88, packed_x = $80 }
  ]
}

dataStruct FrameActorDB03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C061, $C043, $C041, $C001, $C041, $C001, $C041],
  block_offsets = [
    { packed_y = $F1, packed_x = $70 }, { packed_y = $F1, packed_x = $80 },
    { packed_y = $88, packed_x = $70 }, { packed_y = $88, packed_x = $80 }
  ]
}

dataStruct FrameActorDB04: ActorBodyFrame, {
  header = $04,
  tile_words = [$C061, $C001, $C061, $C001, $C001, $C041, $C001, $C041],
  block_offsets = [
    { packed_y = $FC, packed_x = $70 }, { packed_y = $FC, packed_x = $80 },
    { packed_y = $88, packed_x = $70 }, { packed_y = $88, packed_x = $80 }
  ]
}

dataStruct FrameActorDB05: ActorBodyFrame, {
  header = $04,
  tile_words = [$3FF0, $8091, $BFF1, $8091, $3FF0, $C061, $C043, $C041],
  block_offsets = [
    { packed_y = $F8, packed_x = $68 }, { packed_y = $F8, packed_x = $88 },
    { packed_y = $88, packed_x = $70 }, { packed_y = $88, packed_x = $80 }
  ]
}

dataStruct FrameActorDB06: ActorBodyFrame, {
  header = $04,
  tile_words = [$BFF2, $0080, $BFF2, $0080, $BFF1, $C081, $BFF1, $C081],
  block_offsets = [
    { packed_y = $82, packed_x = $60 }, { packed_y = $82, packed_x = $90 },
    { packed_y = $84, packed_x = $70 }, { packed_y = $84, packed_x = $80 }
  ]
}

dataStruct FrameActorDB07: ActorBodyFrame, {
  header = $01,
  tile_words = [$BFF3],
  block_offsets = [
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameManaSeed00: ActorBodyFrame, {
  header = $01,
  tile_words = [$C003],
  block_offsets = [{ packed_y = $68, packed_x = $7C }]
}

dataStruct FrameManaSeed01: ActorBodyFrame, {
  header = $01,
  tile_words = [$C043],
  block_offsets = [{ packed_y = $68, packed_x = $7C }]
}

dataStruct FrameManaSeed02: ActorBodyFrame, {
  header = $01,
  tile_words = [$C083],
  block_offsets = [{ packed_y = $68, packed_x = $7C }]
}

dataStruct FrameManaSeed03: ActorBodyFrame, {
  header = $01,
  tile_words = [$C0C3],
  block_offsets = [{ packed_y = $68, packed_x = $7C }]
}

dataStruct FrameManaSeed04: ActorBodyFrame, {
  header = $01,
  tile_words = [$C043],
  block_offsets = [{ packed_y = $68, packed_x = $FC }]
}

dataStruct FrameJumpFrogEyesOpen: ActorBodyFrame, {
  header = $02,
  tile_words = [$3F10, $0000, $3F10, $0010, $3F10, $0000, $3F10, $0010],
  block_offsets = [{ packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $80 }]
}

dataStruct FrameJumpFrogEyesClosed: ActorBodyFrame, {
  header = $02,
  tile_words = [$3F10, $0020, $3F10, $0010, $3F10, $0020, $3F10, $0010],
  block_offsets = [{ packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $80 }]
}

dataStruct FrameJumpFrog02: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3F10, $0050, $3F10, $0060, $0160, $3F10, $0070, $BF11, $0080, $3F10,
    $00A0, $0090, $3F10, $0140, $3F10
  ],
  block_offsets = [
    { packed_y = $E8, packed_x = $70 }, { packed_y = $E8, packed_x = $00 },
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $00 }
  ]
}

dataStruct FrameJumpFrog03: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $3F10, $00B0, $3F10, $00C0, $0150, $3F10, $00D0, $BF11, $00E0, $3F10,
    $00A0, $00F0, $3F10, $0140, $3F10
  ],
  block_offsets = [
    { packed_y = $E8, packed_x = $70 }, { packed_y = $E8, packed_x = $00 },
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $00 }
  ]
}

dataStruct FrameJumpFrog04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BF12, $0100, $BF11, $0110, $BF11, $0120, $3F10, $00A0, $0130, $3F10,
    $0140, $3F10
  ],
  block_offsets = [
    { packed_y = $E8, packed_x = $70 }, { packed_y = $E8, packed_x = $00 },
    { packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $00 }
  ]
}

dataStruct FrameJumpFrog05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $BF11, $0110, $BF13, $0100, $0130, $3F10, $0140, $BF11, $0120, $3F10,
    $00A0
  ],
  block_offsets = [
    { packed_y = $E8, packed_x = $F0 }, { packed_y = $E8, packed_x = $80 },
    { packed_y = $F8, packed_x = $F0 }, { packed_y = $F8, packed_x = $80 }
  ]
}

dataStruct FrameJumpFrog06: ActorBodyFrame, {
  header = $02,
  tile_words = [$3F10, $0030, $3F10, $0040, $3F10, $0030, $3F10, $0040],
  block_offsets = [{ packed_y = $F8, packed_x = $70 }, { packed_y = $F8, packed_x = $80 }]
}

dataStruct FrameMandalaMemoryOrb00: ActorBodyFrame, {
  header = $01,
  tile_words = [$C003],
  block_offsets = [{ packed_y = $78, packed_x = $78 }]
}

dataStruct FrameChestClosed: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $0870, $0000, $0870, $0020, $C041, $8872, $0040, $8871],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $84 },
    { packed_y = $84, packed_x = $74 }, { packed_y = $84, packed_x = $84 }
  ]
}

dataStruct FrameChestOpen: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C063, $0870, $0060, $0870, $0080, $C0A1, $C041, $0870, $00A0, $0870,
    $0040
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $74 }, { packed_y = $EC, packed_x = $84 },
    { packed_y = $FC, packed_x = $74 }, { packed_y = $FC, packed_x = $84 }
  ]
}

dataStruct FrameActor9800: ActorBodyFrame, {
  header = $44,
  tile_words = [$9371, $C001, $9371, $C003, $1370, $C043, $1370],
  block_offsets = [
    { packed_y = $6F, packed_x = $6F }, { packed_y = $6F, packed_x = $FF },
    { packed_y = $7F, packed_x = $70 }, { packed_y = $7F, packed_x = $00 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor9801: ActorBodyFrame, {
  header = $44,
  tile_words = [$9371, $C001, $9371, $C001, $C081, $1370, $C0A3, $1370],
  block_offsets = [
    { packed_y = $70, packed_x = $70 }, { packed_y = $70, packed_x = $80 },
    { packed_y = $00, packed_x = $70 }, { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor9802: ActorBodyFrame, {
  header = $43,
  tile_words = [$9371, $C0E1, $1370, $0100, $1370, $0130, $C111, $0140, $1370],
  block_offsets = [
    { packed_y = $6F, packed_x = $78 }, { packed_y = $7F, packed_x = $6E },
    { packed_y = $7F, packed_x = $7E }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor9803: ActorBodyFrame, {
  header = $43,
  tile_words = [$9371, $C0E1, $C151, $1370, $0190, $C171, $01A0, $1370],
  block_offsets = [
    { packed_y = $70, packed_x = $78 }, { packed_y = $00, packed_x = $70 },
    { packed_y = $00, packed_x = $00 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor9804: ActorBodyFrame, {
  header = $43,
  tile_words = [$9371, $C1B3, $1370, $0200, $01F0, $1370, $0210, $1370],
  block_offsets = [
    { packed_y = $6F, packed_x = $77 }, { packed_y = $7F, packed_x = $72 },
    { packed_y = $7F, packed_x = $02 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor9805: ActorBodyFrame, {
  header = $43,
  tile_words = [$9371, $C1B1, $C221, $1370, $0250, $0240, $1370, $0260, $1370],
  block_offsets = [
    { packed_y = $70, packed_x = $76 }, { packed_y = $00, packed_x = $71 },
    { packed_y = $00, packed_x = $01 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor9806: ActorBodyFrame, {
  header = $43,
  tile_words = [$9371, $C1B1, $0220, $0270, $1370, $0290, $0280, $1370, $02A0, $1370],
  block_offsets = [
    { packed_y = $6F, packed_x = $77 }, { packed_y = $7F, packed_x = $72 },
    { packed_y = $7F, packed_x = $02 }
  ],
  collision_bytes = [$00, $32]
}

dataStruct FrameActor8800: ActorBodyFrame, {
  header = $41,
  tile_words = [$C2F3],
  block_offsets = [{ packed_y = $7F, packed_x = $79 }],
  collision_bytes = [$20, $32]
}

dataStruct FrameActor8801: ActorBodyFrame, {
  header = $41,
  tile_words = [$0330, $0300, $C341],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $32]
}

dataStruct FrameActor8802: ActorBodyFrame, {
  header = $41,
  tile_words = [$C363],
  block_offsets = [{ packed_y = $7F, packed_x = $77 }],
  collision_bytes = [$20, $32]
}

dataStruct FrameActor8803: ActorBodyFrame, {
  header = $41,
  tile_words = [$C3A3],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $32]
}

dataStruct FrameActor8804: ActorBodyFrame, {
  header = $41,
  tile_words = [$C3E1, $C2B1],
  block_offsets = [{ packed_y = $7F, packed_x = $79 }],
  collision_bytes = [$21, $32]
}

dataStruct FrameActor8805: ActorBodyFrame, {
  header = $41,
  tile_words = [$C3E1, $C2D1],
  block_offsets = [{ packed_y = $00, packed_x = $78 }],
  collision_bytes = [$20, $32]
}

dataStruct FrameMatangoInhabitant00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $3D70, $0000, $3D70, $0020, $C041, $BD72, $0040, $BD71],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $84 },
    { packed_y = $04, packed_x = $74 }, { packed_y = $04, packed_x = $84 }
  ]
}

dataStruct FrameMatangoInhabitant01: ActorBodyFrame, {
  header = $04,
  tile_words = [$C061, $C091, $0080, $3D70, $00B0, $3D70, $C0C1, $BD71, $00E0, $BD72],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $04 },
    { packed_y = $04, packed_x = $74 }, { packed_y = $04, packed_x = $04 }
  ]
}

dataStruct FrameMatangoInhabitant02: ActorBodyFrame, {
  header = $04,
  tile_words = [$01A0, $3D70, $01D0, $3D70, $C181, $C1B1, $0200, $BD72, $C1E1, $BD71],
  block_offsets = [
    { packed_y = $F4, packed_x = $EC }, { packed_y = $F4, packed_x = $FC },
    { packed_y = $04, packed_x = $EC }, { packed_y = $04, packed_x = $FC }
  ]
}

dataStruct FrameMatangoInhabitant03: ActorBodyFrame, {
  header = $04,
  tile_words = [$0110, $3D70, $0140, $3D70, $C0F1, $C121, $0170, $BD72, $C151, $BD71],
  block_offsets = [
    { packed_y = $F4, packed_x = $EC }, { packed_y = $F4, packed_x = $FC },
    { packed_y = $04, packed_x = $EC }, { packed_y = $04, packed_x = $FC }
  ]
}

dataStruct FrameMatangoInhabitant04: ActorBodyFrame, {
  header = $04,
  tile_words = [$0230, $3D70, $0260, $3D70, $C211, $C241, $0290, $BD72, $C271, $BD71],
  block_offsets = [
    { packed_y = $F4, packed_x = $EC }, { packed_y = $F4, packed_x = $FC },
    { packed_y = $04, packed_x = $EC }, { packed_y = $04, packed_x = $FC }
  ]
}

dataStruct FrameMatangoInhabitant05: ActorBodyFrame, {
  header = $04,
  tile_words = [$C333, $3D70, $0330, $3D70, $0350, $C371, $BD72, $0370, $BD71],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $84 },
    { packed_y = $04, packed_x = $74 }, { packed_y = $04, packed_x = $84 }
  ]
}

dataStruct FrameMatangoInhabitant06: ActorBodyFrame, {
  header = $04,
  tile_words = [$C2A1, $C2D1, $02C0, $3D70, $02F0, $3D70, $C301, $BD71, $0320, $BD72],
  block_offsets = [
    { packed_y = $F4, packed_x = $74 }, { packed_y = $F4, packed_x = $04 },
    { packed_y = $04, packed_x = $74 }, { packed_y = $04, packed_x = $04 }
  ]
}

dataStruct FrameKingTruffle00: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C6E3, $3D70, $06E0, $3D70, $0700, $C022, $0720, $3D70, $0020, $3D70,
    $0730
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $74 }, { packed_y = $EC, packed_x = $84 },
    { packed_y = $FC, packed_x = $74 }, { packed_y = $FC, packed_x = $84 }
  ]
}

dataStruct FrameKingTruffle01: ActorBodyFrame, {
  header = $04,
  tile_words = [$C743, $BD71, $0080, $3D70, $0090, $C782, $00B0, $3D70, $00E0, $3D70],
  block_offsets = [
    { packed_y = $EC, packed_x = $74 }, { packed_y = $EC, packed_x = $04 },
    { packed_y = $FC, packed_x = $74 }, { packed_y = $FC, packed_x = $04 }
  ]
}

dataStruct FrameKingTruffle02: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $07D0, $3D70, $0860, $3D70, $07B0, $C832, $01D0, $3D70, $0200, $3D70,
    $C1B1, $0870, $01F0
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $EC }, { packed_y = $EC, packed_x = $FC },
    { packed_y = $7C, packed_x = $EC }, { packed_y = $FC, packed_x = $FC }
  ]
}

dataStruct FrameKingTruffle03: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $07D0, $3D70, $0800, $3D70, $C7B1, $C7E1, $0140, $3D70, $0170, $3D70,
    $C121, $C811
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $EC }, { packed_y = $EC, packed_x = $FC },
    { packed_y = $FC, packed_x = $EC }, { packed_y = $FC, packed_x = $FC }
  ]
}

dataStruct FrameKingTruffle04: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $0890, $3D70, $08B0, $BD71, $0880, $0210, $08A0, $0260, $3D70, $0290,
    $3D70, $C241, $C271
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $EC }, { packed_y = $EC, packed_x = $FC },
    { packed_y = $FC, packed_x = $EC }, { packed_y = $FC, packed_x = $FC }
  ]
}

dataStruct FrameKingTruffle05: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $07B0, $0830, $C901, $3D70, $07B0, $3D70, $0900, $C353, $3D70, $0350,
    $3D70, $0370
  ],
  block_offsets = [
    { packed_y = $EC, packed_x = $74 }, { packed_y = $EC, packed_x = $84 },
    { packed_y = $FC, packed_x = $74 }, { packed_y = $FC, packed_x = $84 }
  ]
}

dataStruct FrameKingTruffle06: ActorBodyFrame, {
  header = $04,
  tile_words = [$C8C3, $BD71, $02C0, $3D70, $C2D1, $C301, $02F0, $3D70, $0320, $3D70],
  block_offsets = [
    { packed_y = $EC, packed_x = $74 }, { packed_y = $EC, packed_x = $04 },
    { packed_y = $FC, packed_x = $74 }, { packed_y = $FC, packed_x = $04 }
  ]
}

dataStruct FrameStove00: ActorBodyFrame, {
  header = $04,
  tile_words = [$C001, $C041, $C021, $C063, $C0C1, $C0A1, $C0E1],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FrameStove01: ActorBodyFrame, {
  header = $04,
  tile_words = [
    $C001, $C041, $C021, $C062, $0100, $00C0, $0120, $0110, $00B0, $0130,
    $00F0
  ],
  block_offsets = [
    { packed_y = $F0, packed_x = $70 }, { packed_y = $F0, packed_x = $00 },
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FrameActorD000: ActorBodyFrame, {
  header = $04,
  tile_words = [$C004, $03B0, $0050, $03B0, $C063, $03B0, $0060, $03B0, $0080],
  block_offsets = [
    { packed_y = $EE, packed_x = $74 }, { packed_y = $EE, packed_x = $04 },
    { packed_y = $7E, packed_x = $74 }, { packed_y = $7E, packed_x = $84 }
  ]
}

dataStruct FrameActorBE00: ActorBodyFrame, {
  header = $01,
  tile_words = [$A9B3],
  block_offsets = [
    { packed_y = $00, packed_x = $00 }
  ]
}

dataStruct FrameActorBE01: ActorBodyFrame, {
  header = $02,
  tile_words = [$C003, $C003],
  block_offsets = [
    { packed_y = $80, packed_x = $70 }, { packed_y = $80, packed_x = $80 }
  ]
}

dataStruct FrameActorBE02: ActorBodyFrame, {
  header = $08,
  tile_words = [
    $C042, $29B0, $0070, $A9B2, $0070, $A9B2, $C042, $29B0, $0080, $29B0, $C091, $0080, $29B0,
    $C093, $29B0, $00D0, $C0B1, $29B0, $00D0
  ],
  block_offsets = [
    { packed_y = $F8, packed_x = $60 }, { packed_y = $F8, packed_x = $70 },
    { packed_y = $F8, packed_x = $80 }, { packed_y = $F8, packed_x = $90 },
    { packed_y = $88, packed_x = $60 }, { packed_y = $88, packed_x = $90 },
    { packed_y = $90, packed_x = $70 }, { packed_y = $90, packed_x = $80 }
  ]
}

dataStruct FrameActorBE03: ActorBodyFrame, {
  header = $08,
  tile_words = [
    $C0E2, $29B0, $0110, $A9B2, $0110, $A9B2, $C0E2, $29B0, $0120, $29B0, $C131, $0120, $29B0,
    $C133, $29B0, $0170, $C151, $29B0, $0170
  ],
  block_offsets = [
    { packed_y = $F8, packed_x = $60 }, { packed_y = $F8, packed_x = $70 },
    { packed_y = $F8, packed_x = $80 }, { packed_y = $F8, packed_x = $90 },
    { packed_y = $88, packed_x = $60 }, { packed_y = $88, packed_x = $90 },
    { packed_y = $90, packed_x = $70 }, { packed_y = $90, packed_x = $80 }
  ]
}

dataStruct FrameActorBE04: ActorBodyFrame, {
  header = $08,
  tile_words = [
    $29B0, $0180, $01A0, $29B0, $0190, $A9B2, $0190, $A9B3, $0180, $01A0, $29B0, $01B0, $29B0,
    $C1C1, $01B0, $29B0, $C1C2, $29B0, $C1F1, $01E0, $29B0, $C1F1
  ],
  block_offsets = [
    { packed_y = $F8, packed_x = $60 }, { packed_y = $F8, packed_x = $70 },
    { packed_y = $F8, packed_x = $80 }, { packed_y = $F8, packed_x = $90 },
    { packed_y = $88, packed_x = $60 }, { packed_y = $88, packed_x = $90 },
    { packed_y = $90, packed_x = $70 }, { packed_y = $90, packed_x = $80 }
  ]
}

dataStruct FrameActorBE05: ActorBodyFrame, {
  header = $09,
  tile_words = [
    $C211, $C211, $C211, $C211, $C211, $C211, $C211, $C211, $C211, $C211, $C211, $C211, $C211,
    $C211, $C211, $C211, $C213
  ],
  block_offsets = [
    { packed_y = $C0, packed_x = $78 }, { packed_y = $D0, packed_x = $78 },
    { packed_y = $E0, packed_x = $78 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $C0, packed_x = $78 }, { packed_y = $D0, packed_x = $78 },
    { packed_y = $E0, packed_x = $78 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $80, packed_x = $78 }
  ]
}

dataStruct FrameSharedParty: ActorBodyFrame, {
  header = $81,
  tile_words = [$7F83, $BFBF],
  block_offsets = [{ packed_y = $13, packed_x = $C2 }]
}

; These clipped spans copy the coordinate and tile-token lanes of the preceding complete poses.
dataStruct FrameStoredCoordinatesCopy00: ActorBodyNineBlockCoordinateCopy, {
  block_offsets = [
    { packed_y = $C0, packed_x = $78 }, { packed_y = $D0, packed_x = $78 },
    { packed_y = $E0, packed_x = $78 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $C0, packed_x = $78 }, { packed_y = $D0, packed_x = $78 },
    { packed_y = $E0, packed_x = $78 }, { packed_y = $F0, packed_x = $78 },
    { packed_y = $80, packed_x = $78 }
  ]
}

dataStruct FrameStoredHeaderAndTokensCopy00: ActorBodyFrameTwoTileWordPrefix, {
  header = $81,
  tile_words = [$7F83, $BFBF]
}

dataStruct FrameStoredCoordinatesCopy01: ActorBodyCoordinateByteCopy9, {
  coordinate_bytes = [$78, $D0, $78, $E0, $78, $F0, $78, $80, $78]
}

dataStruct FrameStoredHeaderAndTokensCopy01: ActorBodyFrameTwoTileWordPrefix, {
  header = $81,
  tile_words = [$7F83, $BFBF]
}

dataStruct FrameStoredCoordinatesCopy02: ActorBodyCoordinateByteCopy5, {
  coordinate_bytes = [$78, $E0, $78, $F0, $78]
}

dataStruct FrameStoredMotion00: ActorBodyFrame, {
  header = $80,
  tile_words = [$0178, $C003],
  block_offsets = [
    { packed_y = $E0, packed_x = $70 }
  ]
}

dataStruct FrameStoredMotion01: ActorBodyFrame, {
  header = $02,
  tile_words = [$C043, $C003],
  block_offsets = [
    { packed_y = $DF, packed_x = $70 }, { packed_y = $E8, packed_x = $10 }
  ]
}

dataStruct FrameStoredMotion02: ActorBodyFrame, {
  header = $03,
  tile_words = [$C083, $C043, $C003],
  block_offsets = [
    { packed_y = $DE, packed_x = $70 }, { packed_y = $E7, packed_x = $10 },
    { packed_y = $80, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion03: ActorBodyFrame, {
  header = $04,
  tile_words = [$C003, $C0C3, $C083, $C043],
  block_offsets = [
    { packed_y = $D0, packed_x = $60 }, { packed_y = $DD, packed_x = $70 },
    { packed_y = $E6, packed_x = $10 }, { packed_y = $FE, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion04: ActorBodyFrame, {
  header = $05,
  tile_words = [$C043, $C003, $C103, $C0C3, $C083],
  block_offsets = [
    { packed_y = $CF, packed_x = $60 }, { packed_y = $D0, packed_x = $00 },
    { packed_y = $DC, packed_x = $70 }, { packed_y = $E5, packed_x = $10 },
    { packed_y = $FC, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion05: ActorBodyFrame, {
  header = $06,
  tile_words = [$C083, $C043, $C143, $C103, $C003, $C0C3],
  block_offsets = [
    { packed_y = $CE, packed_x = $60 }, { packed_y = $CE, packed_x = $00 },
    { packed_y = $DB, packed_x = $70 }, { packed_y = $E4, packed_x = $10 },
    { packed_y = $F0, packed_x = $68 }, { packed_y = $FA, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion06: ActorBodyFrame, {
  header = $06,
  tile_words = [$C087, $C183, $C143, $C043, $C103],
  block_offsets = [
    { packed_y = $CC, packed_x = $00 }, { packed_y = $CD, packed_x = $60 },
    { packed_y = $DA, packed_x = $70 }, { packed_y = $E3, packed_x = $10 },
    { packed_y = $EF, packed_x = $68 }, { packed_y = $F8, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion07: ActorBodyFrame, {
  header = $06,
  tile_words = [$C0C7, $C1C3, $C183, $C083, $C143],
  block_offsets = [
    { packed_y = $CA, packed_x = $00 }, { packed_y = $CC, packed_x = $60 },
    { packed_y = $D9, packed_x = $70 }, { packed_y = $E2, packed_x = $10 },
    { packed_y = $EE, packed_x = $68 }, { packed_y = $F6, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion08: ActorBodyFrame, {
  header = $05,
  tile_words = [$C107, $C1C3, $C0C3, $C183],
  block_offsets = [
    { packed_y = $C8, packed_x = $00 }, { packed_y = $CB, packed_x = $60 },
    { packed_y = $E1, packed_x = $10 }, { packed_y = $ED, packed_x = $68 },
    { packed_y = $F4, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion09: ActorBodyFrame, {
  header = $04,
  tile_words = [$C147, $C103, $C1C3],
  block_offsets = [
    { packed_y = $C6, packed_x = $00 }, { packed_y = $CA, packed_x = $60 },
    { packed_y = $EC, packed_x = $68 }, { packed_y = $F2, packed_x = $00 }
  ]
}

dataStruct FrameStoredMotion0A: ActorBodyFrame, {
  header = $03,
  tile_words = [$C187, $C143],
  block_offsets = [
    { packed_y = $C4, packed_x = $00 }, { packed_y = $C9, packed_x = $60 },
    { packed_y = $EB, packed_x = $68 }
  ]
}

dataStruct FrameStoredMotion0B: ActorBodyFrame, {
  header = $02,
  tile_words = [$C1C3, $C183],
  block_offsets = [
    { packed_y = $C2, packed_x = $00 }, { packed_y = $EA, packed_x = $68 }
  ]
}

dataStruct FrameStoredMotion0C: ActorBodyFrame, {
  header = $01,
  tile_words = [$C1C3],
  block_offsets = [
    { packed_y = $E9, packed_x = $68 }
  ]
}

dataStruct FrameStoredClippedPrefix: ActorBodyFrameTwoTileWordPrefix, {
  header = $08,
  tile_words = [$C01F, $FFE0]
}
FrameStoredClippedTileRuns = (FrameStoredClippedPrefix.tile_words[0])

; The HUD recovery meter and room exit accent use the first pair. Charge rendering also indexes the next pair.
HudRecoveryAndChargeColors:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D27E00")

; Each charge level selects two BGR555 words. Odd levels swap the cache lanes.
FieldChargeHudColorPairs:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D27E08")

FieldChargeHudStoredPair08:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D27E28")

StoredFieldChargeHudBlackWhiteColorPair:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D27E2C")
; Three rows of ten BG tilemap words carry tile, palette, priority and flip bits.
struct PartyHudFrameTilemapRow $0
  .tiles: dw[10]
endstruct

dataStructs PartyHudFrameTilemapWords: PartyHudFrameTilemapRow count 3 firstindex 0
  [0] = { tiles = [$2016, $6016, $2013, $2013, $2013, $2012, $2013, $2013, $2013, $2027] }
  [1] = { tiles = [$A016, $E016, $2017, $2028, $2028, $2028, $2028, $2028, $2028, $2037] }
  [2] = { tiles = [$2000, $2000, $A013, $A013, $A013, $A013, $A013, $A013, $A013, $A027] }
endDataStructs

; The two zero words follow the 30 displayed cells and precede the first expansion seed.
dataType PartyHudTilemapPadding
  .words: dw[2]
endDataType

dataStruct PartyHudFrameTilemapTrailingZeroFill: PartyHudTilemapPadding, { words = [$0000, $0000] }

; The room loader expands the first eight seed tiles into horizontal edge extensions.
RoomHudExpansionSeedTiles:
  includeAsset("../assets/images/interface/room-hud-expansion-seeds.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; The ninth seed has the same planar layout and follows the eight loader-selected tiles.
StoredNinthRoomUiExpansionSeed:
  includeAsset("../assets/images/interface/room-hud-stored-seed.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; The room loader copies 48 planar HUD tiles to VRAM beginning at word $4040.
RoomHudPatternTiles:
  includeAsset("../assets/images/interface/room-hud-patterns.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")
; The stored directory variant selects a packed icon in its low byte and a five-color palette in its high byte.
struct RingIconSelection $0
  .icon_id: db
  .palette_id: db
endstruct

dataStructs StoredRingIconSelections: RingIconSelection count 205 firstindex 0
  [0] = { icon_id = $00, palette_id = $9E } ; Spell Earth Slide
  [1] = { icon_id = $02, palette_id = $9F } ; Spell Gem Missile
  [2] = { icon_id = $04, palette_id = $49 } ; Spell Speed Down
  [3] = { icon_id = $06, palette_id = $A0 } ; Spell Stone Saber
  [4] = { icon_id = $08, palette_id = $A1 } ; Spell Speed Up
  [5] = { icon_id = $0A, palette_id = $9F } ; Spell Defender
  [6] = { icon_id = $0C, palette_id = $A4 } ; Spell Freeze
  [7] = { icon_id = $0E, palette_id = $A5 } ; Spell Acid Storm
  [8] = { icon_id = $10, palette_id = $A6 } ; Spell Energy Absorb
  [9] = { icon_id = $12, palette_id = $A4 } ; Spell Ice Saber
  [10] = { icon_id = $14, palette_id = $A3 } ; Spell Remedy
  [11] = { icon_id = $16, palette_id = $A4 } ; Spell Cure Water
  [12] = { icon_id = $18, palette_id = $A7 } ; Spell Fireball
  [13] = { icon_id = $1A, palette_id = $A8 } ; Spell Exploder
  [14] = { icon_id = $1C, palette_id = $A9 } ; Spell Lava Wave
  [15] = { icon_id = $1E, palette_id = $AA } ; Spell Flame Saber
  [16] = { icon_id = $20, palette_id = $A7 } ; Spell Fire Bouquet
  [17] = { icon_id = $22, palette_id = $AB } ; Spell Blaze Wall
  [18] = { icon_id = $24, palette_id = $AF } ; Spell Air Blast
  [19] = { icon_id = $26, palette_id = $B0 } ; Spell Thunderbolt
  [20] = { icon_id = $28, palette_id = $AD } ; Spell Silence
  [21] = { icon_id = $2A, palette_id = $B0 } ; Spell Thunder Saber
  [22] = { icon_id = $2C, palette_id = $AC } ; Spell Balloon
  [23] = { icon_id = $2E, palette_id = $AE } ; Spell Analyzer
  [24] = { icon_id = $3C, palette_id = $B1 } ; Spell Change Form
  [25] = { icon_id = $3E, palette_id = $B2 } ; Spell Magic Absorb
  [26] = { icon_id = $40, palette_id = $83 } ; Spell Lunar Magic
  [27] = { icon_id = $42, palette_id = $B3 } ; Spell Moon Saber
  [28] = { icon_id = $44, palette_id = $B4 } ; Spell Lunar Boost
  [29] = { icon_id = $46, palette_id = $B5 } ; Spell Moon Energy
  [30] = { icon_id = $48, palette_id = $B6 } ; Spell Sleep Flower
  [31] = { icon_id = $4A, palette_id = $B9 } ; Spell Burst
  [32] = { icon_id = $4C, palette_id = $B8 } ; Spell Mana Magic Girl
  [33] = { icon_id = $4E, palette_id = $6E } ; Spell Revivifier
  [34] = { icon_id = $50, palette_id = $BA } ; Spell Wall
  [35] = { icon_id = $52, palette_id = $B7 } ; Spell Mana Magic Sprite
  [36] = { icon_id = $36, palette_id = $A2 } ; Spell Evil Gate
  [37] = { icon_id = $38, palette_id = $BC } ; Spell Dark Force
  [38] = { icon_id = $3A, palette_id = $BB } ; Spell Dispel Magic
  [39] = { icon_id = $30, palette_id = $BE } ; Spell Light Saber
  [40] = { icon_id = $32, palette_id = $BE } ; Spell Lucent Beam
  [41] = { icon_id = $34, palette_id = $BD } ; Spell Lucid Barrier
  [42] = { icon_id = $35, palette_id = $96 } ; Magic Family Gnome Icon
  [43] = { icon_id = $23, palette_id = $97 } ; Magic Family Undine Icon
  [44] = { icon_id = $25, palette_id = $98 } ; Magic Family Salamando Icon
  [45] = { icon_id = $53, palette_id = $99 } ; Magic Family Sylphid Icon
  [46] = { icon_id = $4D, palette_id = $9C } ; Magic Family Luna Icon
  [47] = { icon_id = $51, palette_id = $9D } ; Magic Family Dryad Icon
  [48] = { icon_id = $37, palette_id = $9B } ; Magic Family Shade Icon
  [49] = { icon_id = $45, palette_id = $9A } ; Magic Family Lumina Icon
  [50] = { icon_id = $63, palette_id = $1A } ; Weapon Spike Knuckle Icon
  [51] = { icon_id = $64, palette_id = $1B } ; Weapon Power Glove Icon
  [52] = { icon_id = $65, palette_id = $1E } ; Weapon Moogle Claws Icon
  [53] = { icon_id = $63, palette_id = $1D } ; Weapon Chakra Hand Icon
  [54] = { icon_id = $64, palette_id = $1C } ; Weapon Heavy Glove Icon
  [55] = { icon_id = $65, palette_id = $1F } ; Weapon Hyper Fist Icon
  [56] = { icon_id = $63, palette_id = $22 } ; Weapon Griffin Claws Icon
  [57] = { icon_id = $65, palette_id = $20 } ; Weapon Dragon Claws Icon
  [58] = { icon_id = $66, palette_id = $21 } ; Weapon Aura Glove Icon
  [59] = { icon_id = $54, palette_id = $00 } ; Weapon Broad Sword Icon
  [60] = { icon_id = $56, palette_id = $04 } ; Weapon Rusty Sword Icon
  [61] = { icon_id = $57, palette_id = $02 } ; Weapon Herald Sword Icon
  [62] = { icon_id = $54, palette_id = $01 } ; Weapon Claymore Icon
  [63] = { icon_id = $55, palette_id = $03 } ; Weapon Excalibur Icon
  [64] = { icon_id = $57, palette_id = $07 } ; Weapon Masamune Icon
  [65] = { icon_id = $55, palette_id = $06 } ; Weapon Gigas Sword Icon
  [66] = { icon_id = $56, palette_id = $05 } ; Weapon Dragon Buster Icon
  [67] = { icon_id = $58, palette_id = $08 } ; Weapon Mana Sword Icon
  [68] = { icon_id = $59, palette_id = $09 } ; Weapon Watt SAxe Icon
  [69] = { icon_id = $59, palette_id = $0B } ; Weapon Lode Axe Icon
  [70] = { icon_id = $5A, palette_id = $0C } ; Weapon Stout Axe Icon
  [71] = { icon_id = $5A, palette_id = $0D } ; Weapon Battle Axe Icon
  [72] = { icon_id = $59, palette_id = $0F } ; Weapon Golden Axe Icon
  [73] = { icon_id = $5B, palette_id = $0E } ; Weapon Were Buster Icon
  [74] = { icon_id = $5B, palette_id = $10 } ; Weapon Great Axe Icon
  [75] = { icon_id = $5C, palette_id = $11 } ; Weapon Gigas Axe Icon
  [76] = { icon_id = $5C, palette_id = $0A } ; Weapon Doom Axe Icon
  [77] = { icon_id = $67, palette_id = $23 } ; Weapon Spear Icon
  [78] = { icon_id = $67, palette_id = $25 } ; Weapon Heavy Spear Icon
  [79] = { icon_id = $69, palette_id = $27 } ; Weapon Sprite SSpear Icon
  [80] = { icon_id = $68, palette_id = $26 } ; Weapon Partisan Icon
  [81] = { icon_id = $68, palette_id = $28 } ; Weapon Halberd Icon
  [82] = { icon_id = $69, palette_id = $29 } ; Weapon Oceanid Spear Icon
  [83] = { icon_id = $6A, palette_id = $2A } ; Weapon Gigas Lance Icon
  [84] = { icon_id = $69, palette_id = $2B } ; Weapon Dragon Lance Icon
  [85] = { icon_id = $6A, palette_id = $24 } ; Weapon Daedalus Lance Icon
  [86] = { icon_id = $62, palette_id = $13 } ; Weapon Whip Icon
  [87] = { icon_id = $5D, palette_id = $12 } ; Weapon Black Whip Icon
  [88] = { icon_id = $62, palette_id = $18 } ; Weapon Backhand Whip Icon
  [89] = { icon_id = $5D, palette_id = $14 } ; Weapon Chain Whip Icon
  [90] = { icon_id = $5F, palette_id = $15 } ; Weapon Flail Of Hope Icon
  [91] = { icon_id = $61, palette_id = $12 } ; Weapon Morning Star Icon
  [92] = { icon_id = $60, palette_id = $19 } ; Weapon Hammer Flail Icon
  [93] = { icon_id = $5F, palette_id = $16 } ; Weapon Nimbus Chain Icon
  [94] = { icon_id = $5E, palette_id = $17 } ; Weapon Gigas Flail Icon
  [95] = { icon_id = $6F, palette_id = $37 } ; Weapon Chobin SBow Icon
  [96] = { icon_id = $6F, palette_id = $35 } ; Weapon Short Bow Icon
  [97] = { icon_id = $71, palette_id = $38 } ; Weapon Long Bow Icon
  [98] = { icon_id = $71, palette_id = $39 } ; Weapon Great Bow Icon
  [99] = { icon_id = $70, palette_id = $3A } ; Weapon Bow Of Hope Icon
  [100] = { icon_id = $70, palette_id = $3B } ; Weapon Elfin Bow Icon
  [101] = { icon_id = $71, palette_id = $3C } ; Weapon Wing Bow Icon
  [102] = { icon_id = $71, palette_id = $3D } ; Weapon Doom Bow Icon
  [103] = { icon_id = $72, palette_id = $36 } ; Weapon Garuda Buster Icon
  [104] = { icon_id = $73, palette_id = $3E } ; Weapon Boomerang Icon
  [105] = { icon_id = $74, palette_id = $3F } ; Weapon Chakram Icon
  [106] = { icon_id = $73, palette_id = $40 } ; Weapon Lode Boomerang Icon
  [107] = { icon_id = $7A, palette_id = $45 } ; Weapon Rising Sun Icon
  [108] = { icon_id = $73, palette_id = $42 } ; Weapon Red Cleaver Icon
  [109] = { icon_id = $79, palette_id = $44 } ; Weapon Cobra Shuttle Icon
  [110] = { icon_id = $78, palette_id = $43 } ; Weapon Frizbar Icon
  [111] = { icon_id = $7B, palette_id = $46 } ; Weapon Shuriken Icon
  [112] = { icon_id = $7B, palette_id = $41 } ; Weapon Ninja STrump Icon
  [113] = { icon_id = $6B, palette_id = $2C } ; Weapon Pole Dart Icon
  [114] = { icon_id = $6B, palette_id = $2D } ; Weapon Javelin Icon
  [115] = { icon_id = $6C, palette_id = $2E } ; Weapon Light Trident Icon
  [116] = { icon_id = $6D, palette_id = $2F } ; Weapon Lode Javelin Icon
  [117] = { icon_id = $6C, palette_id = $30 } ; Weapon Fork Of Hope Icon
  [118] = { icon_id = $6C, palette_id = $31 } ; Weapon Imp SFork Icon
  [119] = { icon_id = $6D, palette_id = $32 } ; Weapon Elf SHarpoon Icon
  [120] = { icon_id = $6E, palette_id = $33 } ; Weapon Dragon Dart Icon
  [121] = { icon_id = $6E, palette_id = $34 } ; Weapon Valkyrian Icon
  [122] = { icon_id = $AF, palette_id = $00 } ; Armor Bare Head Placeholder Icon
  [123] = { icon_id = $7C, palette_id = $47 } ; Head Armor Bandanna Icon
  [124] = { icon_id = $7D, palette_id = $4A } ; Head Armor Hair Ribbon Icon
  [125] = { icon_id = $7E, palette_id = $4D } ; Head Armor Rabite Cap Icon
  [126] = { icon_id = $7F, palette_id = $50 } ; Head Armor Head Gear Icon
  [127] = { icon_id = $7E, palette_id = $4C } ; Head Armor Quill Cap Icon
  [128] = { icon_id = $81, palette_id = $56 } ; Head Armor Steel Cap Icon
  [129] = { icon_id = $80, palette_id = $53 } ; Head Armor Golden Tiara Icon
  [130] = { icon_id = $82, palette_id = $52 } ; Head Armor Raccoon Cap Icon
  [131] = { icon_id = $83, palette_id = $5B } ; Head Armor Quilted Hood Icon
  [132] = { icon_id = $84, palette_id = $48 } ; Head Armor Tiger Cap Icon
  [133] = { icon_id = $81, palette_id = $4F } ; Head Armor Circlet Icon
  [134] = { icon_id = $7F, palette_id = $59 } ; Head Armor Ruby Armet Icon
  [135] = { icon_id = $85, palette_id = $55 } ; Head Armor Unicorn Helm Icon
  [136] = { icon_id = $87, palette_id = $57 } ; Head Armor Dragon Helm Icon
  [137] = { icon_id = $86, palette_id = $58 } ; Head Armor Duck Helm Icon
  [138] = { icon_id = $85, palette_id = $4B } ; Head Armor Needle Helm Icon
  [139] = { icon_id = $86, palette_id = $4E } ; Head Armor Cockatrice Cap Icon
  [140] = { icon_id = $87, palette_id = $54 } ; Head Armor Amulet Helm Icon
  [141] = { icon_id = $87, palette_id = $51 } ; Head Armor Griffin Helm Icon
  [142] = { icon_id = $88, palette_id = $5A } ; Head Armor Faerie Crown Icon
  [143] = { icon_id = $AF, palette_id = $00 } ; Armor No Body Placeholder Icon
  [144] = { icon_id = $89, palette_id = $5C } ; Body Armor Overalls Icon
  [145] = { icon_id = $8A, palette_id = $68 } ; Body Armor Kung Fu Suit Icon
  [146] = { icon_id = $8B, palette_id = $6A } ; Body Armor Midge Robe Icon
  [147] = { icon_id = $8C, palette_id = $5D } ; Body Armor Chain Vest Icon
  [148] = { icon_id = $89, palette_id = $5F } ; Body Armor Spiky Suit Icon
  [149] = { icon_id = $8D, palette_id = $69 } ; Body Armor Kung Fu Dress Icon
  [150] = { icon_id = $8E, palette_id = $6B } ; Body Armor Fancy Overalls Icon
  [151] = { icon_id = $8C, palette_id = $60 } ; Body Armor Chest Guard Icon
  [152] = { icon_id = $8C, palette_id = $66 } ; Body Armor Golden Vest Icon
  [153] = { icon_id = $8C, palette_id = $63 } ; Body Armor Ruby Vest Icon
  [154] = { icon_id = $8E, palette_id = $6D } ; Body Armor Tiger Suit Icon
  [155] = { icon_id = $8F, palette_id = $6F } ; Body Armor Tiger Bikini Icon
  [156] = { icon_id = $90, palette_id = $67 } ; Body Armor Magical Armor Icon
  [157] = { icon_id = $90, palette_id = $61 } ; Body Armor Tortoise Mail Icon
  [158] = { icon_id = $91, palette_id = $64 } ; Body Armor Flower Suit Icon
  [159] = { icon_id = $89, palette_id = $62 } ; Body Armor Battle Suit Icon
  [160] = { icon_id = $90, palette_id = $5E } ; Body Armor Vestguard Icon
  [161] = { icon_id = $8B, palette_id = $6C } ; Body Armor Vampire Cape Icon
  [162] = { icon_id = $89, palette_id = $65 } ; Body Armor Power Suit Icon
  [163] = { icon_id = $92, palette_id = $67 } ; Body Armor Faerie Cloak Icon
  [164] = { icon_id = $AF, palette_id = $00 } ; Armor Nothing Placeholder Icon
  [165] = { icon_id = $9C, palette_id = $81 } ; Arm Armor Faerie SRing Icon
  [166] = { icon_id = $94, palette_id = $70 } ; Arm Armor Elbow Pad Icon
  [167] = { icon_id = $93, palette_id = $79 } ; Arm Armor Power Wrist Icon
  [168] = { icon_id = $97, palette_id = $7A } ; Arm Armor Cobra Bracelet Icon
  [169] = { icon_id = $98, palette_id = $80 } ; Arm Armor Wolf SBand Icon
  [170] = { icon_id = $93, palette_id = $7F } ; Arm Armor Silver Band Icon
  [171] = { icon_id = $99, palette_id = $72 } ; Arm Armor Golem Ring Icon
  [172] = { icon_id = $93, palette_id = $7C } ; Arm Armor Frosty Ring Icon
  [173] = { icon_id = $96, palette_id = $77 } ; Arm Armor Ivy Amulet Icon
  [174] = { icon_id = $93, palette_id = $76 } ; Arm Armor Gold Bracelet Icon
  [175] = { icon_id = $93, palette_id = $82 } ; Arm Armor Shield Ring Icon
  [176] = { icon_id = $95, palette_id = $84 } ; Arm Armor Lazuri Ring Icon
  [177] = { icon_id = $95, palette_id = $71 } ; Arm Armor Guardian Ring Icon
  [178] = { icon_id = $97, palette_id = $7D } ; Arm Armor Gauntlet Icon
  [179] = { icon_id = $9B, palette_id = $7E } ; Arm Armor Ninja Gloves Icon
  [180] = { icon_id = $96, palette_id = $74 } ; Arm Armor Dragon Ring Icon
  [181] = { icon_id = $99, palette_id = $75 } ; Arm Armor Watcher Ring Icon
  [182] = { icon_id = $9A, palette_id = $78 } ; Arm Armor Imp SRing Icon
  [183] = { icon_id = $9A, palette_id = $7B } ; Arm Armor Amulet Ring Icon
  [184] = { icon_id = $93, palette_id = $73 } ; Arm Armor Wristband Icon
  [185] = { icon_id = $9D, palette_id = $85 } ; Consumable Candy Icon
  [186] = { icon_id = $9E, palette_id = $86 } ; Consumable Chocolate Icon
  [187] = { icon_id = $9F, palette_id = $87 } ; Consumable Royal Jam Icon
  [188] = { icon_id = $A0, palette_id = $88 } ; Consumable Faerie Walnut Icon
  [189] = { icon_id = $A1, palette_id = $89 } ; Consumable Medical Herb Icon
  [190] = { icon_id = $A2, palette_id = $8A } ; Consumable Cup Of Wishes Icon
  [191] = { icon_id = $A3, palette_id = $8B } ; Consumable Magic Rope Icon
  [192] = { icon_id = $A4, palette_id = $8C } ; Consumable Flammie Drum Icon
  [193] = { icon_id = $A5, palette_id = $8D } ; Consumable Moogle Belt Icon
  [194] = { icon_id = $A6, palette_id = $8E } ; Consumable Midge Mallet Icon
  [195] = { icon_id = $A7, palette_id = $95 } ; Consumable Barrel Icon
  [196] = { icon_id = $A8, palette_id = $49 } ; Consumable Unknown Item Icon
  [197] = { icon_id = $09, palette_id = $90 } ; System Option Armor Subview Icon
  [198] = { icon_id = $A9, palette_id = $8F } ; System Option Alternate Spell Target Selection Icon
  [199] = { icon_id = $AA, palette_id = $90 } ; System Option Party Status Page Icon
  [200] = { icon_id = $AB, palette_id = $91 } ; System Option Weapon Detail Page Icon
  [201] = { icon_id = $AC, palette_id = $92 } ; System Option Action Grid Editor Icon
  [202] = { icon_id = $AD, palette_id = $93 } ; System Option Settings Page Icon
  [203] = { icon_id = $AE, palette_id = $94 } ; System Option Dialogue Color Settings Icon
  [204] = { icon_id = $AF, palette_id = $90 } ; Empty Equipment Icon
endDataStructs

StoredRingIconVariantToGraphicsFill:
  fillWith($FF, $0066)
RingIconSpellEarthSlide:
  includeAsset("../assets/images/interface/ring-icons/spell-earth-slide.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellEarthSlideAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-earth-slide-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellGemMissile:
  includeAsset("../assets/images/interface/ring-icons/spell-gem-missile.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellGemMissileAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-gem-missile-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSpeedDown:
  includeAsset("../assets/images/interface/ring-icons/spell-speed-down.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSpeedDownAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-speed-down-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellStoneSaber:
  includeAsset("../assets/images/interface/ring-icons/spell-stone-saber.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellStoneSaberAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-stone-saber-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSpeedUp:
  includeAsset("../assets/images/interface/ring-icons/spell-speed-up.png", "som.tile.packed3bpp", tiles: 4)

; The equipment subview and the paired Speed Up selector share this slot.
RingIconMenuEquip:
  includeAsset("../assets/images/interface/ring-icons/menu-equip.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellDefender:
  includeAsset("../assets/images/interface/ring-icons/spell-defender.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellDefenderAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-defender-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFreeze:
  includeAsset("../assets/images/interface/ring-icons/spell-freeze.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFreezeAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-freeze-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellAcidStorm:
  includeAsset("../assets/images/interface/ring-icons/spell-acid-storm.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellAcidStormAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-acid-storm-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellEnergyAbsorb:
  includeAsset("../assets/images/interface/ring-icons/spell-energy-absorb.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellEnergyAbsorbAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-energy-absorb-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellIceSaber:
  includeAsset("../assets/images/interface/ring-icons/spell-ice-saber.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellIceSaberAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-ice-saber-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellRemedy:
  includeAsset("../assets/images/interface/ring-icons/spell-remedy.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellRemedyAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-remedy-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellCureWater:
  includeAsset("../assets/images/interface/ring-icons/spell-cure-water.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellCureWaterAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-cure-water-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFireball:
  includeAsset("../assets/images/interface/ring-icons/spell-fireball.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFireballAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-fireball-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellExploder:
  includeAsset("../assets/images/interface/ring-icons/spell-exploder.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellExploderAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-exploder-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLavaWave:
  includeAsset("../assets/images/interface/ring-icons/spell-lava-wave.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLavaWaveAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-lava-wave-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFlameSaber:
  includeAsset("../assets/images/interface/ring-icons/spell-flame-saber.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFlameSaberAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-flame-saber-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFireBouquet:
  includeAsset("../assets/images/interface/ring-icons/spell-fire-bouquet.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellFireBouquetAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-fire-bouquet-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellBlazeWall:
  includeAsset("../assets/images/interface/ring-icons/spell-blaze-wall.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Blaze Wall also supplies this spirit's ring icon.
RingIconSpiritUndine:
  includeAsset("../assets/images/interface/ring-icons/spirit-undine.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellAirBlast:
  includeAsset("../assets/images/interface/ring-icons/spell-air-blast.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Air Blast also supplies this spirit's ring icon.
RingIconSpiritSalamando:
  includeAsset("../assets/images/interface/ring-icons/spirit-salamando.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellThunderbolt:
  includeAsset("../assets/images/interface/ring-icons/spell-thunderbolt.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellThunderboltAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-thunderbolt-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSilence:
  includeAsset("../assets/images/interface/ring-icons/spell-silence.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSilenceAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-silence-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellThunderSaber:
  includeAsset("../assets/images/interface/ring-icons/spell-thunder-saber.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellThunderSaberAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-thunder-saber-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellBalloon:
  includeAsset("../assets/images/interface/ring-icons/spell-balloon.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellBalloonAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-balloon-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellAnalyzer:
  includeAsset("../assets/images/interface/ring-icons/spell-analyzer.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellAnalyzerAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-analyzer-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLightSaber:
  includeAsset("../assets/images/interface/ring-icons/spell-light-saber.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLightSaberAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-light-saber-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLucentBeam:
  includeAsset("../assets/images/interface/ring-icons/spell-lucent-beam.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLucentBeamAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-lucent-beam-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLucidBarrier:
  includeAsset("../assets/images/interface/ring-icons/spell-lucid-barrier.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Lucid Barrier also supplies this spirit's ring icon.
RingIconSpiritGnome:
  includeAsset("../assets/images/interface/ring-icons/spirit-gnome.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellEvilGate:
  includeAsset("../assets/images/interface/ring-icons/spell-evil-gate.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Evil Gate also supplies this spirit's ring icon.
RingIconSpiritShade:
  includeAsset("../assets/images/interface/ring-icons/spirit-shade.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellDarkForce:
  includeAsset("../assets/images/interface/ring-icons/spell-dark-force.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellDarkForceAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-dark-force-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellDispelMagic:
  includeAsset("../assets/images/interface/ring-icons/spell-dispel-magic.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellDispelMagicAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-dispel-magic-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellChangeForm:
  includeAsset("../assets/images/interface/ring-icons/spell-change-form.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellChangeFormAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-change-form-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellMagicAbsorb:
  includeAsset("../assets/images/interface/ring-icons/spell-magic-absorb.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellMagicAbsorbAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-magic-absorb-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLunarMagic:
  includeAsset("../assets/images/interface/ring-icons/spell-lunar-magic.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLunarMagicAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-lunar-magic-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellMoonSaber:
  includeAsset("../assets/images/interface/ring-icons/spell-moon-saber.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellMoonSaberAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-moon-saber-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellLunarBoost:
  includeAsset("../assets/images/interface/ring-icons/spell-lunar-boost.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Lunar Boost also supplies this spirit's ring icon.
RingIconSpiritLumina:
  includeAsset("../assets/images/interface/ring-icons/spirit-lumina.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellMoonEnergy:
  includeAsset("../assets/images/interface/ring-icons/spell-moon-energy.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellMoonEnergyAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-moon-energy-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSleepFlower:
  includeAsset("../assets/images/interface/ring-icons/spell-sleep-flower.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellSleepFlowerAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-sleep-flower-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellBurst:
  includeAsset("../assets/images/interface/ring-icons/spell-burst.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellBurstAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-burst-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellManaMagicGirl:
  includeAsset("../assets/images/interface/ring-icons/spell-mana-magic-girl.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Mana Magic (Girl) also supplies this spirit's ring icon.
RingIconSpiritLuna:
  includeAsset("../assets/images/interface/ring-icons/spirit-luna.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellRevivifier:
  includeAsset("../assets/images/interface/ring-icons/spell-revivifier.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellRevivifierAlternate:
  includeAsset("../assets/images/interface/ring-icons/spell-revivifier-alternate.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellWall:
  includeAsset("../assets/images/interface/ring-icons/spell-wall.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Wall also supplies this spirit's ring icon.
RingIconSpiritDryad:
  includeAsset("../assets/images/interface/ring-icons/spirit-dryad.png", "som.tile.packed3bpp", tiles: 4)

RingIconSpellManaMagicSprite:
  includeAsset("../assets/images/interface/ring-icons/spell-mana-magic-sprite.png", "som.tile.packed3bpp", tiles: 4)

; The paired image for Mana Magic (Sprite) also supplies this spirit's ring icon.
RingIconSpiritSylphid:
  includeAsset("../assets/images/interface/ring-icons/spirit-sylphid.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for BROAD SWORD and CLAYMORE.
RingIconWeaponBroadSword:
  includeAsset("../assets/images/interface/ring-icons/weapon-broad-sword.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for EXCALIBUR and GIGAS SWORD.
RingIconWeaponExcalibur:
  includeAsset("../assets/images/interface/ring-icons/weapon-excalibur.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for RUSTY SWORD and DRAGON BUSTER.
RingIconWeaponRustySword:
  includeAsset("../assets/images/interface/ring-icons/weapon-rusty-sword.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for HERALD SWORD and MASAMUNE.
RingIconWeaponHeraldSword:
  includeAsset("../assets/images/interface/ring-icons/weapon-herald-sword.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponManaSword:
  includeAsset("../assets/images/interface/ring-icons/weapon-mana-sword.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for WATT'S AXE, LODE AXE, and GOLDEN AXE.
RingIconWeaponWattsAxe:
  includeAsset("../assets/images/interface/ring-icons/weapon-watts-axe.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for STOUT AXE and BATTLE AXE.
RingIconWeaponStoutAxe:
  includeAsset("../assets/images/interface/ring-icons/weapon-stout-axe.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for WERE-BUSTER and GREAT AXE.
RingIconWeaponWereBuster:
  includeAsset("../assets/images/interface/ring-icons/weapon-were-buster.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for GIGAS AXE and DOOM AXE.
RingIconWeaponGigasAxe:
  includeAsset("../assets/images/interface/ring-icons/weapon-gigas-axe.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for BLACK WHIP and CHAIN WHIP.
RingIconWeaponBlackWhip:
  includeAsset("../assets/images/interface/ring-icons/weapon-black-whip.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponGigasFlail:
  includeAsset("../assets/images/interface/ring-icons/weapon-gigas-flail.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for FLAIL OF HOPE and NIMBUS CHAIN.
RingIconWeaponFlailOfHope:
  includeAsset("../assets/images/interface/ring-icons/weapon-flail-of-hope.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponHammerFlail:
  includeAsset("../assets/images/interface/ring-icons/weapon-hammer-flail.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponMorningStar:
  includeAsset("../assets/images/interface/ring-icons/weapon-morning-star.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for WHIP and BACKHAND WHIP.
RingIconWeaponWhip:
  includeAsset("../assets/images/interface/ring-icons/weapon-whip.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for SPIKE KNUCKLE, CHAKRA HAND, and GRIFFIN CLAWS.
RingIconWeaponSpikeKnuckle:
  includeAsset("../assets/images/interface/ring-icons/weapon-spike-knuckle.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for POWER GLOVE and HEAVY GLOVE.
RingIconWeaponPowerGlove:
  includeAsset("../assets/images/interface/ring-icons/weapon-power-glove.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for MOOGLE CLAWS, HYPER-FIST, and DRAGON CLAWS.
RingIconWeaponMoogleClaws:
  includeAsset("../assets/images/interface/ring-icons/weapon-moogle-claws.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponAuraGlove:
  includeAsset("../assets/images/interface/ring-icons/weapon-aura-glove.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for SPEAR and HEAVY SPEAR.
RingIconWeaponSpear:
  includeAsset("../assets/images/interface/ring-icons/weapon-spear.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for PARTISAN and HALBERD.
RingIconWeaponPartisan:
  includeAsset("../assets/images/interface/ring-icons/weapon-partisan.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for SPRITE'S SPEAR, OCEANID SPEAR, and DRAGON LANCE.
RingIconWeaponSpritesSpear:
  includeAsset("../assets/images/interface/ring-icons/weapon-sprites-spear.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for GIGAS LANCE and DAEDALUS LANCE.
RingIconWeaponGigasLance:
  includeAsset("../assets/images/interface/ring-icons/weapon-gigas-lance.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for POLE DART and JAVELIN.
RingIconWeaponPoleDart:
  includeAsset("../assets/images/interface/ring-icons/weapon-pole-dart.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for LIGHT TRIDENT, FORK OF HOPE, and IMP'S FORK.
RingIconWeaponLightTrident:
  includeAsset("../assets/images/interface/ring-icons/weapon-light-trident.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for LODE JAVELIN and ELF'S HARPOON.
RingIconWeaponLodeJavelin:
  includeAsset("../assets/images/interface/ring-icons/weapon-lode-javelin.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for DRAGON DART and VALKYRIAN.
RingIconWeaponDragonDart:
  includeAsset("../assets/images/interface/ring-icons/weapon-dragon-dart.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for CHOBIN'S BOW and SHORT BOW.
RingIconWeaponChobinsBow:
  includeAsset("../assets/images/interface/ring-icons/weapon-chobins-bow.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for BOW OF HOPE and ELFIN BOW.
RingIconWeaponBowOfHope:
  includeAsset("../assets/images/interface/ring-icons/weapon-bow-of-hope.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for LONG BOW, GREAT BOW, WING BOW, and DOOM BOW.
RingIconWeaponLongBow:
  includeAsset("../assets/images/interface/ring-icons/weapon-long-bow.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponGarudaBuster:
  includeAsset("../assets/images/interface/ring-icons/weapon-garuda-buster.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for BOOMERANG, LODE BOOMERANG, and RED CLEAVER.
RingIconWeaponBoomerang:
  includeAsset("../assets/images/interface/ring-icons/weapon-boomerang.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponChakram:
  includeAsset("../assets/images/interface/ring-icons/weapon-chakram.png", "som.tile.packed3bpp", tiles: 4)

; Unselected, zero-filled slot.
RingIconBlank75:
  includeAsset("../assets/images/interface/ring-icons/blank-75.png", "som.tile.packed3bpp", tiles: 4)

RingIconBlank76:
  includeAsset("../assets/images/interface/ring-icons/blank-76.png", "som.tile.packed3bpp", tiles: 4)

RingIconBlank77:
  includeAsset("../assets/images/interface/ring-icons/blank-77.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponFrizbar:
  includeAsset("../assets/images/interface/ring-icons/weapon-frizbar.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponCobraShuttle:
  includeAsset("../assets/images/interface/ring-icons/weapon-cobra-shuttle.png", "som.tile.packed3bpp", tiles: 4)

RingIconWeaponRisingSun:
  includeAsset("../assets/images/interface/ring-icons/weapon-rising-sun.png", "som.tile.packed3bpp", tiles: 4)

; Shared weapon icon for SHURIKEN and NINJA'S TRUMP.
RingIconWeaponShuriken:
  includeAsset("../assets/images/interface/ring-icons/weapon-shuriken.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorBandanna:
  includeAsset("../assets/images/interface/ring-icons/armor-bandanna.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorHairRibbon:
  includeAsset("../assets/images/interface/ring-icons/armor-hair-ribbon.png", "som.tile.packed3bpp", tiles: 4)

; Shared head armor icon for Rabite Cap and Quill Cap.
RingIconArmorRabiteCap:
  includeAsset("../assets/images/interface/ring-icons/armor-rabite-cap.png", "som.tile.packed3bpp", tiles: 4)

; Shared head armor icon for Head Gear and Ruby Armet.
RingIconArmorHeadGear:
  includeAsset("../assets/images/interface/ring-icons/armor-head-gear.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorGoldenTiara:
  includeAsset("../assets/images/interface/ring-icons/armor-golden-tiara.png", "som.tile.packed3bpp", tiles: 4)

; Shared head armor icon for Steel Cap and Circlet.
RingIconArmorSteelCap:
  includeAsset("../assets/images/interface/ring-icons/armor-steel-cap.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorRaccoonCap:
  includeAsset("../assets/images/interface/ring-icons/armor-raccoon-cap.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorQuiltedHood:
  includeAsset("../assets/images/interface/ring-icons/armor-quilted-hood.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorTigerCap:
  includeAsset("../assets/images/interface/ring-icons/armor-tiger-cap.png", "som.tile.packed3bpp", tiles: 4)

; Shared head armor icon for Unicorn Helm and Needle Helm.
RingIconArmorUnicornHelm:
  includeAsset("../assets/images/interface/ring-icons/armor-unicorn-helm.png", "som.tile.packed3bpp", tiles: 4)

; Shared head armor icon for Duck Helm and Cockatrice Cap.
RingIconArmorDuckHelm:
  includeAsset("../assets/images/interface/ring-icons/armor-duck-helm.png", "som.tile.packed3bpp", tiles: 4)

; Shared head armor icon for Dragon Helm, Amulet Helm, and Griffin Helm.
RingIconArmorDragonHelm:
  includeAsset("../assets/images/interface/ring-icons/armor-dragon-helm.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorFaerieCrown:
  includeAsset("../assets/images/interface/ring-icons/armor-faerie-crown.png", "som.tile.packed3bpp", tiles: 4)

; Shared body armor icon for Overalls, Spiky Suit, Battle Suit, and Power Suit.
RingIconArmorOveralls:
  includeAsset("../assets/images/interface/ring-icons/armor-overalls.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorKungFuSuit:
  includeAsset("../assets/images/interface/ring-icons/armor-kung-fu-suit.png", "som.tile.packed3bpp", tiles: 4)

; Shared body armor icon for Midge Robe and Vampire Cape.
RingIconArmorMidgeRobe:
  includeAsset("../assets/images/interface/ring-icons/armor-midge-robe.png", "som.tile.packed3bpp", tiles: 4)

; Shared body armor icon for Chain Vest, Chest Guard, Golden Vest, and Ruby Vest.
RingIconArmorChainVest:
  includeAsset("../assets/images/interface/ring-icons/armor-chain-vest.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorKungFuDress:
  includeAsset("../assets/images/interface/ring-icons/armor-kung-fu-dress.png", "som.tile.packed3bpp", tiles: 4)

; Shared body armor icon for Fancy Overalls and Tiger Suit.
RingIconArmorFancyOveralls:
  includeAsset("../assets/images/interface/ring-icons/armor-fancy-overalls.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorTigerBikini:
  includeAsset("../assets/images/interface/ring-icons/armor-tiger-bikini.png", "som.tile.packed3bpp", tiles: 4)

; Shared body armor icon for Magical Armor, Tortoise Mail, and Vestguard.
RingIconArmorMagicalArmor:
  includeAsset("../assets/images/interface/ring-icons/armor-magical-armor.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorFlowerSuit:
  includeAsset("../assets/images/interface/ring-icons/armor-flower-suit.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorFaerieCloak:
  includeAsset("../assets/images/interface/ring-icons/armor-faerie-cloak.png", "som.tile.packed3bpp", tiles: 4)

; Shared arm armor icon for Power Wrist, Silver Band, Frosty Ring, Gold Bracelet, Shield Ring, and Wristband.
RingIconArmorPowerWrist:
  includeAsset("../assets/images/interface/ring-icons/armor-power-wrist.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorElbowPad:
  includeAsset("../assets/images/interface/ring-icons/armor-elbow-pad.png", "som.tile.packed3bpp", tiles: 4)

; Shared arm armor icon for Lazuri Ring and Guardian Ring.
RingIconArmorLazuriRing:
  includeAsset("../assets/images/interface/ring-icons/armor-lazuri-ring.png", "som.tile.packed3bpp", tiles: 4)

; Shared arm armor icon for Ivy Amulet and Dragon Ring.
RingIconArmorIvyAmulet:
  includeAsset("../assets/images/interface/ring-icons/armor-ivy-amulet.png", "som.tile.packed3bpp", tiles: 4)

; Shared arm armor icon for Cobra Bracelet and Gauntlet.
RingIconArmorCobraBracelet:
  includeAsset("../assets/images/interface/ring-icons/armor-cobra-bracelet.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorWolfsBand:
  includeAsset("../assets/images/interface/ring-icons/armor-wolfs-band.png", "som.tile.packed3bpp", tiles: 4)

; Shared arm armor icon for Golem Ring and Watcher Ring.
RingIconArmorGolemRing:
  includeAsset("../assets/images/interface/ring-icons/armor-golem-ring.png", "som.tile.packed3bpp", tiles: 4)

; Shared arm armor icon for Imp's Ring and Amulet Ring.
RingIconArmorImpsRing:
  includeAsset("../assets/images/interface/ring-icons/armor-imps-ring.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorNinjaGloves:
  includeAsset("../assets/images/interface/ring-icons/armor-ninja-gloves.png", "som.tile.packed3bpp", tiles: 4)

RingIconArmorFaeriesRing:
  includeAsset("../assets/images/interface/ring-icons/armor-faeries-ring.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemCandy:
  includeAsset("../assets/images/interface/ring-icons/item-candy.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemChocolate:
  includeAsset("../assets/images/interface/ring-icons/item-chocolate.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemRoyalJam:
  includeAsset("../assets/images/interface/ring-icons/item-royal-jam.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemFaerieWalnut:
  includeAsset("../assets/images/interface/ring-icons/item-faerie-walnut.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemMedicalHerb:
  includeAsset("../assets/images/interface/ring-icons/item-medical-herb.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemCupOfWishes:
  includeAsset("../assets/images/interface/ring-icons/item-cup-of-wishes.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemMagicRope:
  includeAsset("../assets/images/interface/ring-icons/item-magic-rope.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemFlammieDrum:
  includeAsset("../assets/images/interface/ring-icons/item-flammie-drum.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemMoogleBelt:
  includeAsset("../assets/images/interface/ring-icons/item-moogle-belt.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemMidgeMallet:
  includeAsset("../assets/images/interface/ring-icons/item-midge-mallet.png", "som.tile.packed3bpp", tiles: 4)

RingIconItemBarrel:
  includeAsset("../assets/images/interface/ring-icons/item-barrel.png", "som.tile.packed3bpp", tiles: 4)

; Consumable $0B is named "?" in the USA item-name table.
RingIconItemQuestionMark:
  includeAsset("../assets/images/interface/ring-icons/item-question-mark.png", "som.tile.packed3bpp", tiles: 4)

RingIconMenuTarget:
  includeAsset("../assets/images/interface/ring-icons/menu-target.png", "som.tile.packed3bpp", tiles: 4)

RingIconMenuStatus:
  includeAsset("../assets/images/interface/ring-icons/menu-status.png", "som.tile.packed3bpp", tiles: 4)

RingIconMenuWeaponLevel:
  includeAsset("../assets/images/interface/ring-icons/menu-weapon-level.png", "som.tile.packed3bpp", tiles: 4)

RingIconMenuActionGrid:
  includeAsset("../assets/images/interface/ring-icons/menu-action-grid.png", "som.tile.packed3bpp", tiles: 4)

RingIconMenuControllerSettings:
  includeAsset("../assets/images/interface/ring-icons/menu-controller-settings.png", "som.tile.packed3bpp", tiles: 4)

RingIconMenuDialogueColors:
  includeAsset("../assets/images/interface/ring-icons/menu-dialogue-colors.png", "som.tile.packed3bpp", tiles: 4)

; Bare head, empty body and empty arm slots share this icon.
RingIconEmptyEquipment:
  includeAsset("../assets/images/interface/ring-icons/empty-equipment.png", "som.tile.packed3bpp", tiles: 4)
; The upper selector bits choose the source bank relative to $D5. Bits 0-10 select its 32-byte tile.
dataType PartyHudIconTiles
  .tile_selectors: dw[4]
endDataType

dataStruct PartyHudIconTileDirectorySlot00: PartyHudIconTiles, { tile_selectors = [$00ED, $00EE, $00EF, $00F2] }

dataStruct PartyHudIconTileDirectorySlot01: PartyHudIconTiles, { tile_selectors = [$04F6, $04F7, $04F8, $04F9] }

dataStruct PartyHudIconTileDirectorySlot02: PartyHudIconTiles, { tile_selectors = [$1001, $10F5, $1003, $10F6] }

dataStruct PartyHudIconTileDirectorySlot03: PartyHudIconTiles, { tile_selectors = [$7308, $7309, $730A, $730B] }

dataStruct PartyHudIconTileDirectorySlot04: PartyHudIconTiles, { tile_selectors = [$7310, $7311, $7312, $7313] }

dataStruct PartyHudIconTileDirectorySlot05: PartyHudIconTiles, { tile_selectors = [$7314, $7315, $7317, $7318] }

dataStruct PartyHudIconTileDirectorySlot06: PartyHudIconTiles, { tile_selectors = [$732A, $732B, $732C, $732D] }

dataStruct PartyHudIconTileDirectorySlot07: PartyHudIconTiles, { tile_selectors = [$72C8, $72C9, $72CA, $72CB] }

dataStruct PartyHudIconTileDirectorySlot08: PartyHudIconTiles, { tile_selectors = [$72D8, $72D9, $72DB, $72DC] }

dataStruct PartyHudIconTileDirectorySlot09: PartyHudIconTiles, { tile_selectors = [$72E6, $72E7, $72E8, $72E9] }

dataStruct PartyHudIconTileDirectorySlot0A: PartyHudIconTiles, { tile_selectors = [$72F7, $72F8, $72F9, $72FA] }

dataStruct PartyHudIconTileDirectorySlot0B: PartyHudIconTiles, { tile_selectors = [$72F7, $72F8, $72FC, $72FD] }

dataStruct PartyHudIconTileDirectorySlot0C: PartyHudIconTiles, { tile_selectors = [$7306, $7307, $72F3, $72F4] }

dataStruct PartyHudIconTileDirectorySlot0D: PartyHudIconTiles, { tile_selectors = [$7238, $7239, $7248, $7249] }

dataStruct PartyHudIconTileDirectorySlot0E: PartyHudIconTiles, { tile_selectors = [$7266, $7267, $7276, $7277] }

dataStruct PartyHudIconTileDirectorySlot0F: PartyHudIconTiles, { tile_selectors = [$72B7, $72B8, $72B9, $72BA] }

; Each row is the pair of 4bpp tiles selected by one ring marker. DMA5 transfers 64 bytes per pair.
RingMenuMarkerTilePairs:
  includeAsset("../assets/images/interface/ring-marker-pairs.png", "snes.tile.4bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; The ring reads five successive colors from $D2C900 + palette ID * 10.
RingIconPalette00:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C900")

RingIconPalette01:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C90A")

RingIconPalette02:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C914")

RingIconPalette03:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C91E")

RingIconPalette04:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C928")

RingIconPalette05:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C932")

RingIconPalette06:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C93C")

RingIconPalette07:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C946")

RingIconPalette08:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C950")

RingIconPalette09:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C95A")

RingIconPalette0A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C964")

RingIconPalette0B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C96E")

RingIconPalette0C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C978")

RingIconPalette0D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C982")

RingIconPalette0E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C98C")

RingIconPalette0F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C996")

RingIconPalette10:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9A0")

RingIconPalette11:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9AA")

RingIconPalette12:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9B4")

RingIconPalette13:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9BE")

RingIconPalette14:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9C8")

RingIconPalette15:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9D2")

RingIconPalette16:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9DC")

RingIconPalette17:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9E6")

RingIconPalette18:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9F0")

RingIconPalette19:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2C9FA")

RingIconPalette1A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA04")

RingIconPalette1B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA0E")

RingIconPalette1C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA18")

RingIconPalette1D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA22")

RingIconPalette1E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA2C")

RingIconPalette1F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA36")

RingIconPalette20:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA40")

RingIconPalette21:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA4A")

RingIconPalette22:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA54")

RingIconPalette23:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA5E")

RingIconPalette24:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA68")

RingIconPalette25:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA72")

RingIconPalette26:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA7C")

RingIconPalette27:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA86")

RingIconPalette28:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA90")

RingIconPalette29:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CA9A")

RingIconPalette2A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAA4")

RingIconPalette2B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAAE")

RingIconPalette2C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAB8")

RingIconPalette2D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAC2")

RingIconPalette2E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CACC")

RingIconPalette2F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAD6")

RingIconPalette30:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAE0")

RingIconPalette31:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAEA")

RingIconPalette32:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAF4")

RingIconPalette33:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CAFE")

RingIconPalette34:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB08")

RingIconPalette35:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB12")

RingIconPalette36:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB1C")

RingIconPalette37:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB26")

RingIconPalette38:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB30")

RingIconPalette39:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB3A")

RingIconPalette3A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB44")

RingIconPalette3B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB4E")

RingIconPalette3C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB58")

RingIconPalette3D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB62")

RingIconPalette3E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB6C")

RingIconPalette3F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB76")

RingIconPalette40:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB80")

RingIconPalette41:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB8A")

RingIconPalette42:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB94")

RingIconPalette43:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CB9E")

RingIconPalette44:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBA8")

RingIconPalette45:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBB2")

RingIconPalette46:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBBC")

RingIconPalette47:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBC6")

RingIconPalette48:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBD0")

RingIconPalette49:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBDA")

RingIconPalette4A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBE4")

RingIconPalette4B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBEE")

RingIconPalette4C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CBF8")

RingIconPalette4D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC02")

RingIconPalette4E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC0C")

RingIconPalette4F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC16")

RingIconPalette50:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC20")

RingIconPalette51:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC2A")

RingIconPalette52:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC34")

RingIconPalette53:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC3E")

RingIconPalette54:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC48")

RingIconPalette55:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC52")

RingIconPalette56:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC5C")

RingIconPalette57:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC66")

RingIconPalette58:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC70")

RingIconPalette59:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC7A")

RingIconPalette5A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC84")

RingIconPalette5B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC8E")

RingIconPalette5C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CC98")

RingIconPalette5D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCA2")

RingIconPalette5E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCAC")

RingIconPalette5F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCB6")

RingIconPalette60:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCC0")

RingIconPalette61:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCCA")

RingIconPalette62:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCD4")

RingIconPalette63:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCDE")

RingIconPalette64:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCE8")

RingIconPalette65:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCF2")

RingIconPalette66:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CCFC")

RingIconPalette67:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD06")

RingIconPalette68:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD10")

RingIconPalette69:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD1A")

RingIconPalette6A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD24")

RingIconPalette6B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD2E")

RingIconPalette6C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD38")

RingIconPalette6D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD42")

RingIconPalette6E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD4C")

RingIconPalette6F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD56")

RingIconPalette70:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD60")

RingIconPalette71:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD6A")

RingIconPalette72:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD74")

RingIconPalette73:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD7E")

RingIconPalette74:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD88")

RingIconPalette75:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD92")

RingIconPalette76:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CD9C")

RingIconPalette77:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDA6")

RingIconPalette78:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDB0")

RingIconPalette79:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDBA")

RingIconPalette7A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDC4")

RingIconPalette7B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDCE")

RingIconPalette7C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDD8")

RingIconPalette7D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDE2")

RingIconPalette7E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDEC")

RingIconPalette7F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CDF6")

RingIconPalette80:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE00")

RingIconPalette81:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE0A")

RingIconPalette82:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE14")

RingIconPalette83:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE1E")

RingIconPalette84:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE28")

RingIconPalette85:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE32")

RingIconPalette86:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE3C")

RingIconPalette87:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE46")

RingIconPalette88:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE50")

RingIconPalette89:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE5A")

RingIconPalette8A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE64")

RingIconPalette8B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE6E")

RingIconPalette8C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE78")

RingIconPalette8D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE82")

RingIconPalette8E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE8C")

RingIconPalette8F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CE96")

RingIconPalette90:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEA0")

RingIconPalette91:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEAA")

RingIconPalette92:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEB4")

RingIconPalette93:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEBE")

RingIconPalette94:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEC8")

RingIconPalette95:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CED2")

RingIconPalette96:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEDC")

RingIconPalette97:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEE6")

RingIconPalette98:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEF0")

RingIconPalette99:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CEFA")

RingIconPalette9A:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF04")

RingIconPalette9B:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF0E")

RingIconPalette9C:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF18")

RingIconPalette9D:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF22")

RingIconPalette9E:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF2C")

RingIconPalette9F:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF36")

RingIconPaletteA0:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF40")

RingIconPaletteA1:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF4A")

RingIconPaletteA2:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF54")

RingIconPaletteA3:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF5E")

RingIconPaletteA4:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF68")

RingIconPaletteA5:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF72")

RingIconPaletteA6:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF7C")

RingIconPaletteA7:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF86")

RingIconPaletteA8:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF90")

RingIconPaletteA9:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CF9A")

RingIconPaletteAA:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFA4")

RingIconPaletteAB:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFAE")

RingIconPaletteAC:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFB8")

RingIconPaletteAD:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFC2")

RingIconPaletteAE:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFCC")

RingIconPaletteAF:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFD6")

RingIconPaletteB0:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFE0")

RingIconPaletteB1:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFEA")

RingIconPaletteB2:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFF4")

RingIconPaletteB3:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2CFFE")

RingIconPaletteB4:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D008")

RingIconPaletteB5:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D012")

RingIconPaletteB6:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D01C")

RingIconPaletteB7:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D026")

RingIconPaletteB8:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D030")

RingIconPaletteB9:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D03A")

RingIconPaletteBA:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D044")

RingIconPaletteBB:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D04E")

RingIconPaletteBC:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D058")

RingIconPaletteBD:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D062")

RingIconPaletteBE:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2D06C")

RingPaletteToTileAlignmentFill:
  fillWith($FF, $000A)
DialogueWindowStyleTiles0:
  includeAsset("../assets/images/interface/dialogue-frame-0.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles1:
  includeAsset("../assets/images/interface/dialogue-frame-1.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles2:
  includeAsset("../assets/images/interface/dialogue-frame-2.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles3:
  includeAsset("../assets/images/interface/dialogue-frame-3.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles4:
  includeAsset("../assets/images/interface/dialogue-frame-4.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles5:
  includeAsset("../assets/images/interface/dialogue-frame-5.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles6:
  includeAsset("../assets/images/interface/dialogue-frame-6.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueWindowStyleTiles7:
  includeAsset("../assets/images/interface/dialogue-frame-7.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles0:
  includeAsset("../assets/images/interface/dialogue-backdrop-0.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles1:
  includeAsset("../assets/images/interface/dialogue-backdrop-1.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles2:
  includeAsset("../assets/images/interface/dialogue-backdrop-2.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles3:
  includeAsset("../assets/images/interface/dialogue-backdrop-3.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles4:
  includeAsset("../assets/images/interface/dialogue-backdrop-4.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles5:
  includeAsset("../assets/images/interface/dialogue-backdrop-5.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles6:
  includeAsset("../assets/images/interface/dialogue-backdrop-6.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

DialogueBackdropStyleTiles7:
  includeAsset("../assets/images/interface/dialogue-backdrop-7.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; Each 2bpp row supplies two nibbles per plane. The menu doubles their pixels into adjacent tiles.
MenuDoubleWidthPatterns:
  includeAsset("../assets/images/interface/menu-double-width-patterns.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

; The first object tile also supplies the final double-width pattern at menu selector 27.
MenuObjectPatternTilePair:
  includeAsset("../assets/images/interface/menu-object-patterns.png", "snes.tile.2bpp", layout: { tileOrder: "row-major" }, palette: "embedded")

MenuPackedNibbleStorageTrailingZeros:
  fillWith($00, $0030)
MenuPackedNibbleStorageTrailingFF:
  fillWith($FF, $0100)
DialogueStylePaletteTriplet0:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DB80")

DialogueStylePaletteTriplet1:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DB86")

DialogueStylePaletteTriplet2:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DB8C")

DialogueStylePaletteTriplet3:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DB92")

DialogueStylePaletteTriplet4:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DB98")

DialogueStylePaletteTriplet5:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DB9E")

DialogueStylePaletteTriplet6:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBA4")

DialogueStylePaletteTriplet7:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBAA")

DialogueStylePaletteTrailingFill:
  fillWith($FF, $0010)
MenuBg2PaletteTriplet0:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBC0")

MenuBg2PaletteTriplet1:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBC6")

MenuBg2PaletteTriplet2:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBCC")

MenuBg2PaletteTriplet3:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBD2")

MenuBg2PaletteTriplet4:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBD8")

MenuBg2PaletteTriplet5:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBDE")

MenuBg2PaletteTriplet6:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBE4")

MenuBg2PaletteTriplet7:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBEA")

MenuBg2PaletteTriplet8:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBF0")

MenuBg2PaletteTriplet9:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "D2DBF6")

MenuPaletteTableToNarrowFontFill:
  fillWith($FF, $0004)

; Dialogue character codes $80-$D2 select 12-byte, 8-by-12 bitmaps.
DialogueNarrowFont:
  includeAsset("../assets/images/fonts/dialogue-latin.png", "som.font.1bpp", glyphWidth: 8, glyphHeight: 12, glyphCount: 83, symbols: { NarrowDialogueFontGlyphLowerQ: { region: "NarrowDialogueFontGlyphLowerQ", offset: 204, size: 0 }, NarrowDialogueFontGlyphLowerX: { region: "NarrowDialogueFontGlyphLowerX", offset: 288, size: 0 }, NarrowDialogueFontGlyphUpperQ: { region: "NarrowDialogueFontGlyphUpperQ", offset: 516, size: 0 }, NarrowDialogueFontGlyphUpperZ: { region: "NarrowDialogueFontGlyphUpperZ", offset: 624, size: 0 }, NarrowDialogueFontGlyphDigit3: { region: "NarrowDialogueFontGlyphDigit3", offset: 672, size: 0 }, NarrowDialogueFontGlyphDigit7: { region: "NarrowDialogueFontGlyphDigit7", offset: 720, size: 0 }, NarrowDialogueFontGlyphPercent: { region: "NarrowDialogueFontGlyphPercent", offset: 852, size: 0 }, NarrowDialogueFontGlyphC9: { region: "NarrowDialogueFontGlyphC9", offset: 876, size: 0 }, NarrowDialogueFontGlyphCD: { region: "NarrowDialogueFontGlyphCD", offset: 924, size: 0 }, NarrowDialogueFontGlyphDownMarker: { region: "NarrowDialogueFontGlyphDownMarker", offset: 936, size: 0 }, NarrowDialogueFontGlyphUpArrow: { region: "NarrowDialogueFontGlyphUpArrow", offset: 972, size: 0 }, NarrowDialogueFontGlyphDownArrow: { region: "NarrowDialogueFontGlyphDownArrow", offset: 984, size: 0 } })

; Wide glyph slots use 18 bytes per 12-by-12 bitmap from $D2DC00. Slot $037 retains its last 12 bytes.
StoredWideFont037TailThrough082:
  includeAsset("../assets/images/fonts/stored-wide-037-082.png", "som.font.1bpp", glyphWidth: 12, glyphHeight: 12, glyphCount: 76, startByte: 6, byteLength: 1362, symbols: { StoredWideFontSlot041PackedPrefix: { region: "StoredWideFontSlot041PackedPrefix", offset: 174, size: 0 }, StoredWideFontSlot047PackedSuffix: { region: "StoredWideFontSlot047PackedSuffix", offset: 284, size: 0 } })

; The layout preserves transform detail lost when the boot decoder maps the forest to its 232 display colors.
TitleForestTransformStream:
  includeAsset("../boot/title-forest.png", "som.boot.title-forest", layout: "../boot/title-forest.layout.json")

; The native forest decoder stops after its refill at $D2FDFC-$D2FDFD.
; The forest overwrote eight bytes of slot $1E3. The last byte of slot $1FF also supplies the body header whose near cursor wraps to $D20000.
StoredWideFont1E3TailThrough1FF:
TitleForestTransformStreamEnd = StoredWideFont1E3TailThrough1FF
  includeAsset("../assets/images/fonts/stored-wide-1e3-1ff.png", "som.font.1bpp", glyphWidth: 12, glyphHeight: 12, glyphCount: 29, startByte: 8, byteLength: 514, symbols: { StoredWideFontGlyph1E4: { region: "StoredWideFontGlyph1E4", offset: 10, size: 0 }, StoredWideFontGlyph1E5: { region: "StoredWideFontGlyph1E5", offset: 28, size: 0 }, StoredWideFontGlyph1E6: { region: "StoredWideFontGlyph1E6", offset: 46, size: 0 }, StoredWideFontGlyph1E7: { region: "StoredWideFontGlyph1E7", offset: 64, size: 0 }, StoredWideFontGlyph1E8: { region: "StoredWideFontGlyph1E8", offset: 82, size: 0 }, StoredWideFontGlyph1E9: { region: "StoredWideFontGlyph1E9", offset: 100, size: 0 }, StoredWideFontGlyph1EA: { region: "StoredWideFontGlyph1EA", offset: 118, size: 0 }, StoredWideFontGlyph1EB: { region: "StoredWideFontGlyph1EB", offset: 136, size: 0 }, StoredWideFontGlyph1EC: { region: "StoredWideFontGlyph1EC", offset: 154, size: 0 }, StoredWideFontGlyph1ED: { region: "StoredWideFontGlyph1ED", offset: 172, size: 0 }, StoredWideFontGlyph1EE: { region: "StoredWideFontGlyph1EE", offset: 190, size: 0 }, StoredWideFontGlyph1EF: { region: "StoredWideFontGlyph1EF", offset: 208, size: 0 }, StoredWideFontGlyph1F0: { region: "StoredWideFontGlyph1F0", offset: 226, size: 0 }, StoredWideFontGlyph1F1: { region: "StoredWideFontGlyph1F1", offset: 244, size: 0 }, StoredWideFontGlyph1F2: { region: "StoredWideFontGlyph1F2", offset: 262, size: 0 }, StoredWideFontGlyph1F3: { region: "StoredWideFontGlyph1F3", offset: 280, size: 0 }, StoredWideFontGlyph1F4: { region: "StoredWideFontGlyph1F4", offset: 298, size: 0 }, StoredWideFontGlyph1F5: { region: "StoredWideFontGlyph1F5", offset: 316, size: 0 }, StoredWideFontGlyph1F6: { region: "StoredWideFontGlyph1F6", offset: 334, size: 0 }, StoredWideFontGlyph1F7: { region: "StoredWideFontGlyph1F7", offset: 352, size: 0 }, StoredWideFontGlyph1F8: { region: "StoredWideFontGlyph1F8", offset: 370, size: 0 }, StoredWideFontGlyph1F9: { region: "StoredWideFontGlyph1F9", offset: 388, size: 0 }, StoredWideFontGlyph1FA: { region: "StoredWideFontGlyph1FA", offset: 406, size: 0 }, StoredWideFontGlyph1FB: { region: "StoredWideFontGlyph1FB", offset: 424, size: 0 }, StoredWideFontGlyph1FC: { region: "StoredWideFontGlyph1FC", offset: 442, size: 0 }, StoredWideFontGlyph1FD: { region: "StoredWideFontGlyph1FD", offset: 460, size: 0 }, StoredWideFontGlyph1FE: { region: "StoredWideFontGlyph1FE", offset: 478, size: 0 }, StoredWideFontGlyph1FF: { region: "StoredWideFontGlyph1FF", offset: 496, size: 0 }, FramePygmyBankWrap: { region: "FramePygmyBankWrap", offset: 513, size: 0 } })
