; The 65816 sends the length-prefixed segment to ARAM $2C00. The SPC indexes the directory
; with SFX ID times four, reads each channel address, and skips channels with a zero address.
struct SoundEffectChannelPair $0
  .channel1: dw
  .channel2: dw
endstruct

; SFX pointer pairs at ARAM 2C00; bytecode starts at 3000. Listening descriptions from native
; mixed-clip user review: CASTLE-SFX-02 = weapon hit big (ARAM 302A/0000); CASTLE-SFX-03 = weapon
; swipe (ARAM 303C/3046); CASTLE-SFX-04 = weapon triple hit (ARAM 3052/3054); CASTLE-SFX-07 = level
; up (ARAM 30A5/30A7); CASTLE-SFX-08 = weapon hit big 2 (ARAM 30BB/30CA); CASTLE-SFX-0B = shuffle
; sound (ARAM 30FA/3102); CASTLE-SFX-0C = menu sound (ARAM 3108/0000); CASTLE-SFX-0E = teleport
; sound (ARAM 313D/0000); CASTLE-SFX-15 = explosions (ARAM 322D/3239); CASTLE-SFX-1B = weapon hit
; small (ARAM 32F1/0000); CASTLE-SFX-21 = open chest (ARAM 3374/337F); CASTLE-SFX-26 = meter full
; (ARAM 33FA/33FC); CASTLE-SFX-27 = weapon swipe miss (ARAM 340E/341A); CASTLE-SFX-28 = weapon
; charge (ARAM 3427/3435); CASTLE-SFX-39 = character on fire (ARAM 3632/0000); CASTLE-SFX-3E = fire
; ball (ARAM 36A1/36B0); CASTLE-SFX-49 = rapid fire (ARAM 37DD/37EB); CASTLE-SFX-4A = fire ball 2
; (ARAM 37F8/3806); CASTLE-SFX-4F = fire hit 1 (ARAM 3894/38A5); CASTLE-SFX-50 = fire hit 2 (ARAM
; 38B7/38C8); CASTLE-SFX-6F = run (ARAM 3ABB/3AC1); CASTLE-SFX-71 = teleport sound (ARAM 3AE7/3AF6);
; CASTLE-SFX-87 = witch transform sound (ARAM 3C1E/3C2C); CASTLE-SFX-88 = chewed on (ARAM
; 3C3D/3C47); CASTLE-SFX-8B = run sound (ARAM 3CAA/3CB2); CASTLE-SFX-94 = big hit (ARAM 3E10/3E20);
; CASTLE-SFX-9D = chest shake (ARAM 3F2E/3F46); CASTLE-SFX-AF = level up (ARAM 41A9/41AC);
; CASTLE-SFX-D8 = weapon orb collected (ARAM 4736/474D). Undine scene verifies the complete resident
; 1C00-byte payload against both replay ARAM boundaries. SFX 2D = Casting Magic (user listening
; identification), starts 34BF/34C1 in ARAM. SFX 07 and 8B reuse the prior level-up/run-sound
; streams. Native isolated auditions, user listening identifications (2026-10-20): GND-SFX-0D =
; Disabled Menu (ARAM 311B/312D). GND-SFX-11 = Pop (ARAM 31C0/31CC). GND-SFX-12 = Long Earthquake
; (ARAM 31D5/31E0). GND-SFX-17 = Sonar (ARAM 326A/327C). GND-SFX-18 = Attack Panned Left (ARAM
; 328F/3297). GND-SFX-25 = Multiple Attack (ARAM 33E8/0000). GND-SFX-2B = Menu Change (ARAM
; 3470/347E). GND-SFX-2E = Magic Cast (ARAM 34D7/34D9). GND-SFX-36 = Whacked (ARAM 35CC/35E4).
; GND-SFX-3F = Mechanical Hum (ARAM 36BF/36D0). GND-SFX-56 = Multiple Attack Magic (ARAM 396E/3988).
; GND-SFX-97 = Enemy Explode (ARAM 3E6B/3E89). GND-SFX-B1 = Weapon Powered Shine (ARAM 41F7/4213).
; GND-SFX-BB = Landscape Move (ARAM 4358/4367). GND-SFX-C5 = Lava Bubble (ARAM 44C3/44DB).
; GND-SFX-C6 = Multiple Explosion (ARAM 44F2/4500). GND-SFX-D3 = Magic Effect (ARAM 4692/4695).
; GND-SFX-D4 = Revive (ARAM 46A4/46A7). Descriptions apply to the reviewed packets; caller purpose
; and panning can vary with request parameters. Long Earthquake is a bounded excerpt. Upper Lands
; isolated native audition descriptions (user identification): UPPER-SFX-05 = Magic Spell (ARAM
; 305B/305D); UPPER-SFX-42 = Magic Blade Swipe (ARAM 3724/372F); UPPER-SFX-53 = Bird Sound (ARAM
; 3920/3937); UPPER-SFX-59 = Knocked Back (ARAM 39E6/39EE); UPPER-SFX-60 = Knocked Back (ARAM
; 3A16/3A1E); UPPER-SFX-73 = Knocked Back 2 (ARAM 3B16/3B18); UPPER-SFX-83 = Magic Spell (ARAM
; 3B94/3B96); UPPER-SFX-93 = Spell Hit (ARAM 3DF4/3E03); UPPER-SFX-A0 = Feathers Falling (ARAM
; 3FB7/3FE2); UPPER-SFX-AA = Monster Jump (ARAM 411D/412B); UPPER-SFX-AB = Monster Bump (ARAM
; 413D/4144); UPPER-SFX-AC = Magic Spell (ARAM 414E/4150); UPPER-SFX-B2 = Magic Cast (ARAM
; 4236/4245); UPPER-SFX-C8 = Lit Fuze (ARAM 4551/4560); UPPER-SFX-CB = Pop (ARAM 45B1/45B9). SFX
; $3B: Twirl (ARAM 364C/365B); SFX $3D: Enemy Slime Spawn (ARAM 3681/3691); SFX $44: Scratch (ARAM
; 375D/375F); SFX $48: Saber Effect (ARAM 37BD/37C2). SFX $51: Egg Crack (ARAM 38DA/38E4); SFX $54:
; Wet Sound (ARAM 394E/0000); SFX $8C: Magic Cast (ARAM 3CBD/3CC9). Emperor-Mandala isolated
; auditions, user descriptions (2026-11-04): EM-SFX-23 = Flammie Drum (ARAM 33A8/33C4); EM-SFX-25 =
; Shuffle (ARAM 33E8/0000); EM-SFX-33 = Small Burst (ARAM 355F/356C); EM-SFX-4C = Small Thomp (ARAM
; 382A/383F); EM-SFX-69 = Door Close (ARAM 3A40/3A4C); EM-SFX-70 = Upward Magic SFX (ARAM
; 3AC5/3AD5); EM-SFX-87 = Downward Magic SFX (ARAM 3C1E/3C2C); EM-SFX-92 = Electronic Up SFX (ARAM
; 3DC8/3DDD); EM-SFX-A0 = Projectiles Small (ARAM 3FB7/3FE2); EM-SFX-A5 = Wall Magic (ARAM
; 409E/40A0); EM-SFX-C7 = Projectiles Large (ARAM 4512/4532). Prior descriptions are retained;
; caller purpose can vary with request parameters.
SpcIplSegment1:
SpcIplSegment1.payload_bytes:
dataStruct SoundEffectUploadHeader: AudioLengthHeader, { payload_bytes = SoundEffectUploadEnd - SoundEffectChannelDirectory[0].channel1 }

SpcIplSegment1.sfx_channel_starts:
dataStructs SoundEffectChannelDirectory: SoundEffectChannelPair count 256 firstindex 0
  [$00] = { channel1 = SoundEffect_00_Channel1, channel2 = $0000 }
  [$01] = { channel1 = SoundEffect_01_Channel1, channel2 = SoundEffect_01_Channel2 }
  [$02] = { channel1 = SoundEffect_02_Channel1, channel2 = $0000 }
  [$03] = { channel1 = SoundEffect_03_Channel1, channel2 = SoundEffect_03_Channel2 }
  [$04] = { channel1 = SoundEffect_04_Channel1, channel2 = SoundEffect_04_Channel2 }
  [$05] = { channel1 = SoundEffect_05_Channel1, channel2 = SoundEffect_05_Channel2 }
  [$06] = { channel1 = SoundEffect_06_Channel1, channel2 = SoundEffect_06_Channel2 }
  [$07] = { channel1 = SoundEffect_07_Channel1, channel2 = SoundEffect_07_Channel2 }
  [$08] = { channel1 = SoundEffect_08_Channel1, channel2 = SoundEffect_08_Channel2 }
  [$09] = { channel1 = SoundEffect_09_Channel1, channel2 = $0000 }
  [$0A] = { channel1 = SoundEffect_0A_Channel1, channel2 = SoundEffect_0A_Channel2 }
  [$0B] = { channel1 = SoundEffect_0B_Channel1, channel2 = SoundEffect_0B_Channel2 }
  [$0C] = { channel1 = SoundEffect_0C_Channel1, channel2 = $0000 }
  [$0D] = { channel1 = SoundEffect_0D_Channel1, channel2 = SoundEffect_0D_Channel2 }
  [$0E] = { channel1 = SoundEffect_0E_Channel1, channel2 = $0000 }
  [$0F] = { channel1 = SoundEffect_0F_Channel1, channel2 = SoundEffect_0F_Channel2 }
  [$10] = { channel1 = SoundEffect_10_Channel1, channel2 = SoundEffect_10_Channel2 }
  [$11] = { channel1 = SoundEffect_11_Channel1, channel2 = SoundEffect_11_Channel2 }
  [$12] = { channel1 = SoundEffect_12_Channel1, channel2 = SoundEffect_12_Channel2 }
  [$13] = { channel1 = SoundEffect_13_Channel1, channel2 = SoundEffect_13_Channel2 }
  [$14] = { channel1 = SoundEffect_14_Channel1, channel2 = SoundEffect_14_Channel2 }
  [$15] = { channel1 = SoundEffect_15_Channel1, channel2 = SoundEffect_15_Channel2 }
  [$16] = { channel1 = SoundEffect_16_Channel1, channel2 = SoundEffect_16_Channel2 }
  [$17] = { channel1 = SoundEffect_17_Channel1, channel2 = SoundEffect_17_Channel2 }
  [$18] = { channel1 = SoundEffect_18_Channel1, channel2 = SoundEffect_18_Channel2 }
  [$19] = { channel1 = SoundEffect_19_Channel1, channel2 = SoundEffect_19_Channel2 }
  [$1A] = { channel1 = SoundEffect_1A_Channel1, channel2 = SoundEffect_1A_Channel2 }
  [$1B] = { channel1 = SoundEffect_1B_Channel1, channel2 = $0000 }
  [$1C] = { channel1 = SoundEffect_1C_Channel1, channel2 = SoundEffect_1C_Channel2 }
  [$1D] = { channel1 = SoundEffect_1D_Channel1, channel2 = SoundEffect_1D_Channel2 }
  [$1E] = { channel1 = SoundEffect_1E_Channel1, channel2 = SoundEffect_1E_Channel2 }
  [$1F] = { channel1 = SoundEffect_1F_Channel1, channel2 = SoundEffect_1F_Channel2 }
  [$20] = { channel1 = SoundEffect_20_Channel1, channel2 = SoundEffect_20_Channel2 }
  [$21] = { channel1 = SoundEffect_21_Channel1, channel2 = SoundEffect_21_Channel2 }
  [$22] = { channel1 = SoundEffect_22_Channel1, channel2 = SoundEffect_22_Channel2 }
  [$23] = { channel1 = SoundEffect_23_Channel1, channel2 = SoundEffect_23_Channel2 }
  [$24] = { channel1 = SoundEffect_24_Channel1, channel2 = $0000 }
  [$25] = { channel1 = SoundEffect_25_Channel1, channel2 = $0000 }
  [$26] = { channel1 = SoundEffect_26_Channel1, channel2 = SoundEffect_26_Channel2 }
  [$27] = { channel1 = SoundEffect_27_Channel1, channel2 = SoundEffect_27_Channel2 }
  [$28] = { channel1 = SoundEffect_28_Channel1, channel2 = SoundEffect_28_Channel2 }
  [$29] = { channel1 = SoundEffect_29_Channel1, channel2 = $0000 }
  [$2A] = { channel1 = SoundEffect_2A_Channel1, channel2 = SoundEffect_2A_Channel2 }
  [$2B] = { channel1 = SoundEffect_2B_Channel1, channel2 = SoundEffect_2B_Channel2 }
  [$2C] = { channel1 = SoundEffect_2C_Channel1, channel2 = SoundEffect_2C_Channel2 }
  [$2D] = { channel1 = SoundEffect_2D_Channel1, channel2 = SoundEffect_2D_Channel2 }
  [$2E] = { channel1 = SoundEffect_2E_Channel1, channel2 = SoundEffect_2E_Channel2 }
  [$2F] = { channel1 = SoundEffect_2F_Channel1, channel2 = SoundEffect_2F_Channel2 }
  [$30] = { channel1 = SoundEffect_30_Channel1, channel2 = SoundEffect_30_Channel2 }
  [$31] = { channel1 = SoundEffect_31_Channel1, channel2 = SoundEffect_31_Channel2 }
  [$32] = { channel1 = SoundEffect_32_Channel1, channel2 = SoundEffect_32_Channel2 }
  [$33] = { channel1 = SoundEffect_33_Channel1, channel2 = SoundEffect_33_Channel2 }
  [$34] = { channel1 = SoundEffect_34_Channel1, channel2 = SoundEffect_34_Channel2 }
  [$35] = { channel1 = SoundEffect_35_Channel1, channel2 = SoundEffect_35_Channel2 }
  [$36] = { channel1 = SoundEffect_36_Channel1, channel2 = SoundEffect_36_Channel2 }
  [$37] = { channel1 = SoundEffect_37_Channel1, channel2 = SoundEffect_37_Channel2 }
  [$38] = { channel1 = SoundEffect_38_Channel1, channel2 = SoundEffect_38_Channel2 }
  [$39] = { channel1 = SoundEffect_39_Channel1, channel2 = $0000 }
  [$3A] = { channel1 = SoundEffect_3A_Channel1, channel2 = SoundEffect_3A_Channel2 }
  [$3B] = { channel1 = SoundEffect_3B_Channel1, channel2 = SoundEffect_3B_Channel2 }
  [$3C] = { channel1 = SoundEffect_3C_Channel1, channel2 = SoundEffect_3C_Channel2 }
  [$3D] = { channel1 = SoundEffect_3D_Channel1, channel2 = SoundEffect_3D_Channel2 }
  [$3E] = { channel1 = SoundEffect_3E_Channel1, channel2 = SoundEffect_3E_Channel2 }
  [$3F] = { channel1 = SoundEffect_3F_Channel1, channel2 = SoundEffect_3F_Channel2 }
  [$40] = { channel1 = SoundEffect_40_Channel1, channel2 = SoundEffect_40_Channel2 }
  [$41] = { channel1 = SoundEffect_41_Channel1, channel2 = SoundEffect_41_Channel2 }
  [$42] = { channel1 = SoundEffect_42_Channel1, channel2 = SoundEffect_42_Channel2 }
  [$43] = { channel1 = SoundEffect_43_Channel1, channel2 = SoundEffect_43_Channel2 }
  [$44] = { channel1 = SoundEffect_44_Channel1, channel2 = SoundEffect_44_Channel2 }
  [$45] = { channel1 = SoundEffect_45_Channel1, channel2 = $0000 }
  [$46] = { channel1 = SoundEffect_46_Channel1, channel2 = SoundEffect_46_Channel2 }
  [$47] = { channel1 = SoundEffect_47_Channel1, channel2 = $0000 }
  [$48] = { channel1 = SoundEffect_48_Channel1, channel2 = SoundEffect_48_Channel2 }
  [$49] = { channel1 = SoundEffect_49_Channel1, channel2 = SoundEffect_49_Channel2 }
  [$4A] = { channel1 = SoundEffect_4A_Channel1, channel2 = SoundEffect_4A_Channel2 }
  [$4B] = { channel1 = SoundEffect_4B_Channel1, channel2 = SoundEffect_4B_Channel2 }
  [$4C] = { channel1 = SoundEffect_4C_Channel1, channel2 = SoundEffect_4C_Channel2 }
  [$4D] = { channel1 = SoundEffect_4D_Channel1, channel2 = SoundEffect_4D_Channel2 }
  [$4E] = { channel1 = SoundEffect_4E_Channel1, channel2 = $0000 }
  [$4F] = { channel1 = SoundEffect_4F_Channel1, channel2 = SoundEffect_4F_Channel2 }
  [$50] = { channel1 = SoundEffect_50_Channel1, channel2 = SoundEffect_50_Channel2 }
  [$51] = { channel1 = SoundEffect_51_Channel1, channel2 = SoundEffect_51_Channel2 }
  [$52] = { channel1 = SoundEffect_52_Channel1, channel2 = SoundEffect_52_Channel2 }
  [$53] = { channel1 = SoundEffect_53_Channel1, channel2 = SoundEffect_53_Channel2 }
  [$54] = { channel1 = SoundEffect_54_Channel1, channel2 = $0000 }
  [$55] = { channel1 = SoundEffect_55_Channel1, channel2 = SoundEffect_55_Channel2 }
  [$56] = { channel1 = SoundEffect_56_Channel1, channel2 = SoundEffect_56_Channel2 }
  [$57] = { channel1 = SoundEffect_57_Channel1, channel2 = SoundEffect_57_Channel2 }
  [$58] = { channel1 = SoundEffect_58_Channel1, channel2 = SoundEffect_58_Channel2 }
  [$59] = { channel1 = SoundEffect_59_Channel1, channel2 = SoundEffect_59_Channel2 }
  [$5A] = { channel1 = SoundEffect_5A_Channel1, channel2 = SoundEffect_5A_Channel2 }
  [$5B] = { channel1 = $0000, channel2 = $0000 }
  [$5C] = { channel1 = $0000, channel2 = $0000 }
  [$5D] = { channel1 = $0000, channel2 = $0000 }
  [$5E] = { channel1 = $0000, channel2 = $0000 }
  [$5F] = { channel1 = $0000, channel2 = $0000 }
  [$60] = { channel1 = SoundEffect_60_Channel1, channel2 = SoundEffect_60_Channel2 }
  [$61] = { channel1 = $0000, channel2 = $0000 }
  [$62] = { channel1 = $0000, channel2 = $0000 }
  [$63] = { channel1 = $0000, channel2 = $0000 }
  [$64] = { channel1 = $0000, channel2 = $0000 }
  [$65] = { channel1 = $0000, channel2 = $0000 }
  [$66] = { channel1 = $0000, channel2 = $0000 }
  [$67] = { channel1 = $0000, channel2 = $0000 }
  [$68] = { channel1 = SoundEffect_68_Channel1, channel2 = SoundEffect_68_Channel2 }
  [$69] = { channel1 = SoundEffect_69_Channel1, channel2 = SoundEffect_69_Channel2 }
  [$6A] = { channel1 = SoundEffect_6A_Channel1, channel2 = SoundEffect_6A_Channel2 }
  [$6B] = { channel1 = SoundEffect_6B_Channel1, channel2 = SoundEffect_6B_Channel2 }
  [$6C] = { channel1 = $0000, channel2 = $0000 }
  [$6D] = { channel1 = $0000, channel2 = $0000 }
  [$6E] = { channel1 = $0000, channel2 = $0000 }
  [$6F] = { channel1 = SoundEffect_6F_Channel1, channel2 = SoundEffect_6F_Channel2 }
  [$70] = { channel1 = SoundEffect_70_Channel1, channel2 = SoundEffect_70_Channel2 }
  [$71] = { channel1 = SoundEffect_71_Channel1, channel2 = SoundEffect_71_Channel2 }
  [$72] = { channel1 = SoundEffect_72_Channel1, channel2 = SoundEffect_72_Channel2 }
  [$73] = { channel1 = SoundEffect_73_Channel1, channel2 = SoundEffect_73_Channel2 }
  [$74] = { channel1 = $0000, channel2 = $0000 }
  [$75] = { channel1 = $0000, channel2 = $0000 }
  [$76] = { channel1 = $0000, channel2 = $0000 }
  [$77] = { channel1 = $0000, channel2 = $0000 }
  [$78] = { channel1 = $0000, channel2 = $0000 }
  [$79] = { channel1 = $0000, channel2 = $0000 }
  [$7A] = { channel1 = $0000, channel2 = $0000 }
  [$7B] = { channel1 = $0000, channel2 = $0000 }
  [$7C] = { channel1 = $0000, channel2 = $0000 }
  [$7D] = { channel1 = $0000, channel2 = $0000 }
  [$7E] = { channel1 = $0000, channel2 = $0000 }
  [$7F] = { channel1 = $0000, channel2 = $0000 }
  [$80] = { channel1 = SoundEffect_80_Channel1, channel2 = SoundEffect_80_Channel2 }
  [$81] = { channel1 = SoundEffect_81_Channel1, channel2 = SoundEffect_81_Channel2 }
  [$82] = { channel1 = SoundEffect_82_Channel1, channel2 = SoundEffect_82_Channel2 }
  [$83] = { channel1 = SoundEffect_83_Channel1, channel2 = SoundEffect_83_Channel2 }
  [$84] = { channel1 = SoundEffect_84_Channel1, channel2 = SoundEffect_84_Channel2 }
  [$85] = { channel1 = SoundEffect_85_Channel1, channel2 = SoundEffect_85_Channel2 }
  [$86] = { channel1 = SoundEffect_86_Channel1, channel2 = SoundEffect_86_Channel2 }
  [$87] = { channel1 = SoundEffect_87_Channel1, channel2 = SoundEffect_87_Channel2 }
  [$88] = { channel1 = SoundEffect_88_Channel1, channel2 = SoundEffect_88_Channel2 }
  [$89] = { channel1 = SoundEffect_89_Channel1, channel2 = SoundEffect_89_Channel2 }
  [$8A] = { channel1 = SoundEffect_8A_Channel1, channel2 = $0000 }
  [$8B] = { channel1 = SoundEffect_8B_Channel1, channel2 = SoundEffect_8B_Channel2 }
  [$8C] = { channel1 = SoundEffect_8C_Channel1, channel2 = SoundEffect_8C_Channel2 }
  [$8D] = { channel1 = SoundEffect_8D_Channel1, channel2 = SoundEffect_8D_Channel2 }
  [$8E] = { channel1 = SoundEffect_8E_Channel1, channel2 = SoundEffect_8E_Channel2 }
  [$8F] = { channel1 = SoundEffect_8F_Channel1, channel2 = SoundEffect_8F_Channel2 }
  [$90] = { channel1 = SoundEffect_90_Channel1, channel2 = SoundEffect_90_Channel2 }
  [$91] = { channel1 = SoundEffect_91_Channel1, channel2 = SoundEffect_91_Channel2 }
  [$92] = { channel1 = SoundEffect_92_Channel1, channel2 = SoundEffect_92_Channel2 }
  [$93] = { channel1 = SoundEffect_93_Channel1, channel2 = SoundEffect_93_Channel2 }
  [$94] = { channel1 = SoundEffect_94_Channel1, channel2 = SoundEffect_94_Channel2 }
  [$95] = { channel1 = SoundEffect_95_Channel1, channel2 = SoundEffect_95_Channel2 }
  [$96] = { channel1 = SoundEffect_96_Channel1, channel2 = SoundEffect_96_Channel2 }
  [$97] = { channel1 = SoundEffect_97_Channel1, channel2 = SoundEffect_97_Channel2 }
  [$98] = { channel1 = SoundEffect_98_Channel1, channel2 = $0000 }
  [$99] = { channel1 = SoundEffect_99_Channel1, channel2 = SoundEffect_99_Channel2 }
  [$9A] = { channel1 = SoundEffect_9A_Channel1, channel2 = SoundEffect_9A_Channel2 }
  [$9B] = { channel1 = SoundEffect_9B_Channel1, channel2 = SoundEffect_9B_Channel2 }
  [$9C] = { channel1 = SoundEffect_9C_Channel1, channel2 = SoundEffect_9C_Channel2 }
  [$9D] = { channel1 = SoundEffect_9D_Channel1, channel2 = SoundEffect_9D_Channel2 }
  [$9E] = { channel1 = SoundEffect_9E_Channel1, channel2 = SoundEffect_9E_Channel2 }
  [$9F] = { channel1 = SoundEffect_9F_Channel1, channel2 = SoundEffect_9F_Channel2 }
  [$A0] = { channel1 = SoundEffect_A0_Channel1, channel2 = SoundEffect_A0_Channel2 }
  [$A1] = { channel1 = SoundEffect_A1_Channel1, channel2 = SoundEffect_A1_Channel2 }
  [$A2] = { channel1 = SoundEffect_A2_Channel1, channel2 = SoundEffect_A2_Channel2 }
  [$A3] = { channel1 = SoundEffect_A3_Channel1, channel2 = $0000 }
  [$A4] = { channel1 = SoundEffect_A4_Channel1, channel2 = SoundEffect_A4_Channel2 }
  [$A5] = { channel1 = SoundEffect_A5_Channel1, channel2 = SoundEffect_A5_Channel2 }
  [$A6] = { channel1 = SoundEffect_A6_Channel1, channel2 = SoundEffect_A6_Channel2 }
  [$A7] = { channel1 = SoundEffect_A7_Channel1, channel2 = SoundEffect_A7_Channel2 }
  [$A8] = { channel1 = SoundEffect_A8_Channel1, channel2 = SoundEffect_A8_Channel2 }
  [$A9] = { channel1 = SoundEffect_A9_Channel1, channel2 = SoundEffect_A9_Channel2 }
  [$AA] = { channel1 = SoundEffect_AA_Channel1, channel2 = SoundEffect_AA_Channel2 }
  [$AB] = { channel1 = SoundEffect_AB_Channel1, channel2 = SoundEffect_AB_Channel2 }
  [$AC] = { channel1 = SoundEffect_AC_Channel1, channel2 = SoundEffect_AC_Channel2 }
  [$AD] = { channel1 = SoundEffect_AD_Channel1, channel2 = SoundEffect_AD_Channel2 }
  [$AE] = { channel1 = SoundEffect_AE_Channel1, channel2 = SoundEffect_AE_Channel2 }
  [$AF] = { channel1 = SoundEffect_AF_Channel1, channel2 = SoundEffect_AF_Channel2 }
  [$B0] = { channel1 = SoundEffect_B0_Channel1, channel2 = SoundEffect_B0_Channel2 }
  [$B1] = { channel1 = SoundEffect_B1_Channel1, channel2 = SoundEffect_B1_Channel2 }
  [$B2] = { channel1 = SoundEffect_B2_Channel1, channel2 = SoundEffect_B2_Channel2 }
  [$B3] = { channel1 = SoundEffect_B3_Channel1, channel2 = SoundEffect_B3_Channel2 }
  [$B4] = { channel1 = SoundEffect_B4_Channel1, channel2 = SoundEffect_B4_Channel2 }
  [$B5] = { channel1 = SoundEffect_B5_Channel1, channel2 = SoundEffect_B5_Channel2 }
  [$B6] = { channel1 = SoundEffect_B6_Channel1, channel2 = SoundEffect_B6_Channel2 }
  [$B7] = { channel1 = SoundEffect_B7_Channel1, channel2 = SoundEffect_B7_Channel2 }
  [$B8] = { channel1 = SoundEffect_B8_Channel1, channel2 = SoundEffect_B8_Channel2 }
  [$B9] = { channel1 = SoundEffect_B9_Channel1, channel2 = SoundEffect_B9_Channel2 }
  [$BA] = { channel1 = SoundEffect_BA_Channel1, channel2 = SoundEffect_BA_Channel2 }
  [$BB] = { channel1 = SoundEffect_BB_Channel1, channel2 = SoundEffect_BB_Channel2 }
  [$BC] = { channel1 = SoundEffect_BC_Channel1, channel2 = SoundEffect_BC_Channel2 }
  [$BD] = { channel1 = SoundEffect_BD_Channel1, channel2 = SoundEffect_BD_Channel2 }
  [$BE] = { channel1 = SoundEffect_BE_Channel1, channel2 = SoundEffect_BE_Channel2 }
  [$BF] = { channel1 = SoundEffect_BF_Channel1, channel2 = $0000 }
  [$C0] = { channel1 = SoundEffect_C0_Channel1, channel2 = SoundEffect_C0_Channel2 }
  [$C1] = { channel1 = SoundEffect_C1_Channel1, channel2 = SoundEffect_C1_Channel2 }
  [$C2] = { channel1 = SoundEffect_C2_Channel1, channel2 = SoundEffect_C2_Channel2 }
  [$C3] = { channel1 = SoundEffect_C3_Channel1, channel2 = SoundEffect_C3_Channel2 }
  [$C4] = { channel1 = SoundEffect_C4_Channel1, channel2 = SoundEffect_C4_Channel2 }
  [$C5] = { channel1 = SoundEffect_C5_Channel1, channel2 = SoundEffect_C5_Channel2 }
  [$C6] = { channel1 = SoundEffect_C6_Channel1, channel2 = SoundEffect_C6_Channel2 }
  [$C7] = { channel1 = SoundEffect_C7_Channel1, channel2 = SoundEffect_C7_Channel2 }
  [$C8] = { channel1 = SoundEffect_C8_Channel1, channel2 = SoundEffect_C8_Channel2 }
  [$C9] = { channel1 = SoundEffect_C9_Channel1, channel2 = SoundEffect_C9_Channel2 }
  [$CA] = { channel1 = SoundEffect_CA_Channel1, channel2 = SoundEffect_CA_Channel2 }
  [$CB] = { channel1 = SoundEffect_CB_Channel1, channel2 = SoundEffect_CB_Channel2 }
  [$CC] = { channel1 = SoundEffect_CC_Channel1, channel2 = SoundEffect_CC_Channel2 }
  [$CD] = { channel1 = SoundEffect_CD_Channel1, channel2 = SoundEffect_CD_Channel2 }
  [$CE] = { channel1 = SoundEffect_CE_Channel1, channel2 = SoundEffect_CE_Channel2 }
  [$CF] = { channel1 = SoundEffect_CF_Channel1, channel2 = SoundEffect_CF_Channel2 }
  [$D0] = { channel1 = SoundEffect_D0_Channel1, channel2 = SoundEffect_D0_Channel2 }
  [$D1] = { channel1 = SoundEffect_D1_Channel1, channel2 = SoundEffect_D1_Channel2 }
  [$D2] = { channel1 = SoundEffect_D2_Channel1, channel2 = SoundEffect_D2_Channel2 }
  [$D3] = { channel1 = SoundEffect_D3_Channel1, channel2 = SoundEffect_D3_Channel2 }
  [$D4] = { channel1 = SoundEffect_D4_Channel1, channel2 = SoundEffect_D4_Channel2 }
  [$D5] = { channel1 = SoundEffect_D5_Channel1, channel2 = SoundEffect_D5_Channel2 }
  [$D6] = { channel1 = SoundEffect_D6_Channel1, channel2 = SoundEffect_D6_Channel2 }
  [$D7] = { channel1 = SoundEffect_D7_Channel1, channel2 = SoundEffect_D7_Channel2 }
  [$D8] = { channel1 = SoundEffect_D8_Channel1, channel2 = SoundEffect_D8_Channel2 }
  [$D9] = { channel1 = SoundEffect_D9_Channel1, channel2 = SoundEffect_D9_Channel2 }
  [$DA] = { channel1 = SoundEffect_DA_Channel1, channel2 = SoundEffect_DA_Channel2 }
  [$DB] = { channel1 = SoundEffect_DB_Channel1, channel2 = SoundEffect_DB_Channel2 }
  [$DC] = { channel1 = $0000, channel2 = $0000 }
  [$DD] = { channel1 = $0000, channel2 = $0000 }
  [$DE] = { channel1 = $0000, channel2 = $0000 }
  [$DF] = { channel1 = $0000, channel2 = $0000 }
  [$E0] = { channel1 = $0000, channel2 = $0000 }
  [$E1] = { channel1 = $0000, channel2 = $0000 }
  [$E2] = { channel1 = $0000, channel2 = $0000 }
  [$E3] = { channel1 = $0000, channel2 = $0000 }
  [$E4] = { channel1 = $0000, channel2 = $0000 }
  [$E5] = { channel1 = $0000, channel2 = $0000 }
  [$E6] = { channel1 = $0000, channel2 = $0000 }
  [$E7] = { channel1 = $0000, channel2 = $0000 }
  [$E8] = { channel1 = $0000, channel2 = $0000 }
  [$E9] = { channel1 = $0000, channel2 = $0000 }
  [$EA] = { channel1 = $0000, channel2 = $0000 }
  [$EB] = { channel1 = $0000, channel2 = $0000 }
  [$EC] = { channel1 = $0000, channel2 = $0000 }
  [$ED] = { channel1 = $0000, channel2 = $0000 }
  [$EE] = { channel1 = $0000, channel2 = $0000 }
  [$EF] = { channel1 = $0000, channel2 = $0000 }
  [$F0] = { channel1 = $0000, channel2 = $0000 }
  [$F1] = { channel1 = $0000, channel2 = $0000 }
  [$F2] = { channel1 = $0000, channel2 = $0000 }
  [$F3] = { channel1 = $0000, channel2 = $0000 }
  [$F4] = { channel1 = $0000, channel2 = $0000 }
  [$F5] = { channel1 = $0000, channel2 = $0000 }
  [$F6] = { channel1 = $0000, channel2 = $0000 }
  [$F7] = { channel1 = $0000, channel2 = $0000 }
  [$F8] = { channel1 = $0000, channel2 = $0000 }
  [$F9] = { channel1 = $0000, channel2 = $0000 }
  [$FA] = { channel1 = $0000, channel2 = $0000 }
  [$FB] = { channel1 = $0000, channel2 = $0000 }
  [$FC] = { channel1 = $0000, channel2 = $0000 }
  [$FD] = { channel1 = $0000, channel2 = $0000 }
  [$FE] = { channel1 = $0000, channel2 = $0000 }
  [$FF] = { channel1 = $0000, channel2 = $0000 }
endDataStructs

; The sequence labels resolve in SPC address space. The end label uses the restored cartridge PC.
SpcIplSegment1.sfx_bytecode:
incsrc "sound-effects.asm"
SoundEffectUploadEnd:
