; Generated bank 009.

org $C90000

dataStructs EventScriptPointersC9
  ; Event $0000 ends immediately.
  [0] = { offset = (Script0000PotosBanishment & $FFFF) }
  ; Check the talking player and chest state before setting up and calling the shared chest opening.
  [1] = { offset = (ChestOpen0001 & $FFFF) }
  ; Run the shared chest opening animation, including the party and chest actions.
  [2] = { offset = (ChestOpening0002 & $FFFF) }
  ; Write $00 to actor field $1AC of the talking NPC, then return.
  [3] = { offset = (CastleEvent0003Observed & $FFFF) }
  ; Write $01 to actor field $1AC of the talking NPC, then return.
  [4] = { offset = (Event4Script & $FFFF) }
  ; Write $02 to actor field $1AC of the talking NPC, then return.
  [5] = { offset = (Event5Script & $FFFF) }
  ; Loop Actor Action And End
  [6] = { offset = (Event0006LoopActorActionAndEnd & $FFFF) }
  ; Loop action 80 for actor 00, clear actor field 9B, and return.
  [7] = { offset = (Script0007Woods & $FFFF) }
  ; Mana Sword revival sequence guarded by the revival stage.
  [8] = { offset = (Event0008ReviveManaSword & $FFFF) }
  ; Run system operation 08, restore resources with flags 44, and return.
  [9] = { offset = (Event9Script & $FFFF) }
  ; Call event $000B with End as the continuation.
  [10] = { offset = (Event000ACallManaSwordRevivalAnnouncement & $FFFF) }
  ; Mana Sword revival announcement.
  [11] = { offset = (Event000BAnnounceManaSwordRevival & $FFFF) }
  [12] = { offset = (Event000CEnd & $FFFF) }
  [13] = { offset = (Event000DEnd & $FFFF) }
  [14] = { offset = (Event000EEnd & $FFFF) }
  [15] = { offset = (Event000FEnd & $FFFF) }
  ; Warning that Elinee is draining people's energy.
  [16] = { offset = (Event0010ElineeEnergyDrainWarning & $FFFF) }
  ; Direction to Gaia's Navel.
  [17] = { offset = (Event0011DirectionsToGaiasNavel & $FFFF) }
  ; Dialogue asking the party to stay behind.
  [18] = { offset = (Event0012AskPartyToStayBehind & $FFFF) }
  ; Report that the troops sent to fight Elinee were captured.
  [19] = { offset = (Event0013TroopsCapturedByElinee & $FFFF) }
  [20] = { offset = (Event0014End & $FFFF) }
  [21] = { offset = (Event0015End & $FFFF) }
  [22] = { offset = (Event0016End & $FFFF) }
  [23] = { offset = (Event0017End & $FFFF) }
  [24] = { offset = (Event0018End & $FFFF) }
  [25] = { offset = (Event0019End & $FFFF) }
  [26] = { offset = (Event001AEnd & $FFFF) }
  [27] = { offset = (Event001BEnd & $FFFF) }
  [28] = { offset = (Event001CEnd & $FFFF) }
  [29] = { offset = (Event001DEnd & $FFFF) }
  ; Jehk announces Sage Joch.
  [30] = { offset = (Event1EScript & $FFFF) }
  ; Jehk says the Sage is out and turns the party away.
  [31] = { offset = (Event1FScript & $FFFF) }
  ; A traveler explains that Tasnica lies west after the party hears someone has left for the
  ; Republic.
  [32] = { offset = (Event20Script & $FFFF) }
  ; A traveler directs the party to the Palace of Darkness, where Joch has gone.
  [33] = { offset = (Event21Script & $FFFF) }
  ; The party is told that Joch left for Gold Isle to the northeast.
  [34] = { offset = (Event0022JochGoldIsleDirections & $FFFF) }
  ; The party learns that Joch went to the Moon Palace at the edge of Kakkara Desert.
  [35] = { offset = (Event23Script & $FFFF) }
  ; Jehk introduces Sage Joch and identifies himself as Joch's disciple.
  [36] = { offset = (Event24Script & $FFFF) }
  ; Jehk sends the party back to finish the training.
  [37] = { offset = (Event0025JehkFinishTraining & $FFFF) }
  ; Sage Joch wishes the party luck.
  [38] = { offset = (Event26Script & $FFFF) }
  ; Joch tells the party to set aside training and attend to more urgent matters.
  [39] = { offset = (Event0027JochPostponeTraining & $FFFF) }
  [40] = { offset = (Event0028JumpTo04E0 & $FFFF) }
  ; Krissie checks on the party and offers a boost.
  [41] = { offset = (Event0029KrissieOffersBoost & $FFFF) }
  ; A man reports that Thanatos betrayed the Emperor.
  [42] = { offset = (Event02AThanatosBetraysEmperorDialogue & $FFFF) }
  ; A man tells the party that some of his men are inside.
  [43] = { offset = (Event002BMenWaitingInside & $FFFF) }
  ; Sergo reports that the ocean has calmed and Meria has changed her mind.
  [44] = { offset = (Event02CSergoOceanCalmDialogue & $FFFF) }
  ; A warning that the destination is forbidden and unexplored.
  [45] = { offset = (Event02DForbiddenPlaceWarningDialogue & $FFFF) }
  [46] = { offset = (Event002EEnd & $FFFF) }
  ; Phanna thanks the party and wishes the Girl luck finding Dyluck.
  [47] = { offset = (Event02FPhannaDyluckFollowupDialogue & $FFFF) }
  ; Phanna apologizes for her jealousy and reconciles with the Girl.
  [48] = { offset = (Event030PhannaApologyDialogue & $FFFF) }
  ; Mara responds to the Emperor's betrayal.
  [49] = { offset = (Event031MaraEmperorBetrayalDialogue & $FFFF) }
  ; The Girl fears for the world despite the Emperor's defeat.
  [50] = { offset = (Event032ResistanceGirlAftermathDialogue & $FFFF) }
  [51] = { offset = (Event0033End & $FFFF) }
  [52] = { offset = (Event0034End & $FFFF) }
  [53] = { offset = (Event0035End & $FFFF) }
  [54] = { offset = (Event0036End & $FFFF) }
  [55] = { offset = (Event0037End & $FFFF) }
  ; Increment the low nibble of story byte 18, call event 079F, reload map pieces and refresh
  ; actors.
  [56] = { offset = (Event38Observed & $FFFF) }
  [57] = { offset = (Event0039End & $FFFF) }
  [58] = { offset = (Event003AEnd & $FFFF) }
  [59] = { offset = (Event003BEnd & $FFFF) }
  [60] = { offset = (Event003CEnd & $FFFF) }
  [61] = { offset = (Event003DEnd & $FFFF) }
  [62] = { offset = (Event003EEnd & $FFFF) }
  ; Replace the low nibble of RAM_PANDORA_DIALOGUE_STAGE with $3, then return to the caller.
  [63] = { offset = (GirlRecruitmentState003F & $FFFF) }
  ; Name the Girl and announce that she joined.
  [64] = { offset = (GirlRecruitment0040 & $FFFF) }
  ; Name the Sprite and announce that the Sprite joined.
  [65] = { offset = (Script0041SpriteWatts & $FFFF) }
  ; Party recruitment dialogue without a naming prompt.
  [66] = { offset = (Event0042RecruitPartyMemberWithoutNaming & $FFFF) }
  [67] = { offset = (Event0043End & $FFFF) }
  [68] = { offset = (Event0044End & $FFFF) }
  [69] = { offset = (Event0045End & $FFFF) }
  [70] = { offset = (Event0046End & $FFFF) }
  ; Run system operation 11 and end the event.
  [71] = { offset = (Event0047RunSystemOperation11 & $FFFF) }
  [72] = { offset = (Event0048End & $FFFF) }
  [73] = { offset = (Event0049End & $FFFF) }
  [74] = { offset = (Event004AEnd & $FFFF) }
  [75] = { offset = (Event004BEnd & $FFFF) }
  [76] = { offset = (Event004CEnd & $FFFF) }
  [77] = { offset = (Event004DEnd & $FFFF) }
  [78] = { offset = (Event004EEnd & $FFFF) }
  ; Request modal suspension and transfer to the save prompt.
  [79] = { offset = (Script004FPotosBanishment & $FFFF) }
  ; Save game confirmation.
  [80] = { offset = (InnSavePrompt0050 & $FFFF) }
  ; Assign action $83 to all three party members, wait for completion, and return.
  [81] = { offset = (DesertEvent51Observed & $FFFF) }
  ; Turn all three party members north, wait for their actions, and return.
  [82] = { offset = (CastleEvent0052Observed & $FFFF) }
  ; Turn all three party members south, wait for their actions, and return.
  [83] = { offset = (DesertEvent53Observed & $FFFF) }
  ; Turn all three party members east, wait for their actions, and return.
  [84] = { offset = (Script0054Event & $FFFF) }
  ; Turn all three party members west, wait for their actions, and return.
  [85] = { offset = (Event0055FacePartyWestThenWait & $FFFF) }
  ; Assign action $A8 to all three party members, wait for completion and eight more timer ticks,
  ; then return.
  [86] = { offset = (Script0056Dwarf & $FFFF) }
  ; Assign action $A9 to all three party members, wait for completion and eight more timer ticks,
  ; then return.
  [87] = { offset = (Event0057PartyActionA9ThenWait & $FFFF) }
  ; Assign action $A8 to the boy, wait for completion and eight more timer ticks, then return.
  [88] = { offset = (DesertEvent58Observed & $FFFF) }
  ; Assign action $A8 to the girl, wait for completion and eight more timer ticks, then return.
  [89] = { offset = (Event59Script & $FFFF) }
  ; Assign action $A8 to the sprite, wait for completion and eight more timer ticks, then return.
  [90] = { offset = (Event005APlaySpriteActionA8 & $FFFF) }
  ; Assign action $A9 to the boy, wait for completion and eight more timer ticks, then return.
  [91] = { offset = (Event005BBoyActionA9ThenWait & $FFFF) }
  ; Assign action $A9 to the girl, wait for completion and eight more timer ticks, then return.
  [92] = { offset = (Event5CScript & $FFFF) }
  ; Assign action $A9 to the sprite, wait for completion and eight more timer ticks, then return.
  [93] = { offset = (DesertEvent5DObserved & $FFFF) }
  ; Assign action $A8 to the talking player, wait for completion and eight more timer ticks, then
  ; return.
  [94] = { offset = (Script005ESpriteWatts & $FFFF) }
  ; Assign action $A9 to the talking player, wait for completion and eight more timer ticks, then
  ; return.
  [95] = { offset = (Script005FOpening & $FFFF) }
  ; Assign action $8C to all three party members, wait for completion, and return.
  [96] = { offset = (CastleResolutionEvent60Observed & $FFFF) }
  [97] = { offset = (Event0061End & $FFFF) }
  ; Neko Service Actor Setup Call
  [98] = { offset = (NekoServiceActorSetupCall & $FFFF) }
  ; Neko turns away the party because he is busy.
  [99] = { offset = (Event63NekoServiceRefused & $FFFF) }
  ; Neko offers lodging for 30 GP.
  [100] = { offset = (Event0064NekoThirtyGpInnOffer & $FFFF) }
  ; Neko opens the Buy or Sell prompt.
  [101] = { offset = (Event0065NekoBuyOrSellPrompt & $FFFF) }
  [102] = { offset = (Event0066End & $FFFF) }
  [103] = { offset = (Event0067End & $FFFF) }
  [104] = { offset = (Event0068End & $FFFF) }
  [105] = { offset = (Event0069End & $FFFF) }
  [106] = { offset = (Event006AEnd & $FFFF) }
  [107] = { offset = (Event006BEnd & $FFFF) }
  [108] = { offset = (Event006CEnd & $FFFF) }
  [109] = { offset = (Event006DEnd & $FFFF) }
  [110] = { offset = (Event006EEnd & $FFFF) }
  [111] = { offset = (Event006FEnd & $FFFF) }
  [112] = { offset = (Event0070JumpTo04E1 & $FFFF) }
  [113] = { offset = (Event0071End & $FFFF) }
  [114] = { offset = (Event0072End & $FFFF) }
  [115] = { offset = (Event0073End & $FFFF) }
  [116] = { offset = (Event0074End & $FFFF) }
  [117] = { offset = (Event0075End & $FFFF) }
  [118] = { offset = (Event0076End & $FFFF) }
  [119] = { offset = (Event0077End & $FFFF) }
  [120] = { offset = (Event0078End & $FFFF) }
  [121] = { offset = (Event0079End & $FFFF) }
  [122] = { offset = (Event007AEnd & $FFFF) }
  [123] = { offset = (Event007BEnd & $FFFF) }
  [124] = { offset = (Event007CEnd & $FFFF) }
  [125] = { offset = (Event007DEnd & $FFFF) }
  [126] = { offset = (Event007EEnd & $FFFF) }
  [127] = { offset = (Event007FEnd & $FFFF) }
  [128] = { offset = (Event0080End & $FFFF) }
  ; Geshtar threatens Luka over the Water Seed and offers the party a choice to surrender it or run.
  [129] = { offset = (Event81GeshtarThreatensLuka & $FFFF) }
  ; Geshtar voice line after the party answers.
  [130] = { offset = (Event0082GeshtarReplyToParty & $FFFF) }
  ; Geshtar immobilizes the party after Luka urges them to escape.
  [131] = { offset = (Event83GeshtarImmobilizesParty & $FFFF) }
  ; Geshtar reports the seed is present, breaks its seal, and summons Jabberwocky as a "gift."
  [132] = { offset = (Event84GeshtarSummonsJabberwocky & $FFFF) }
  [133] = { offset = (Event0085End & $FFFF) }
  [134] = { offset = (Event0086End & $FFFF) }
  [135] = { offset = (Event0087End & $FFFF) }
  [136] = { offset = (Event0088End & $FFFF) }
  [137] = { offset = (Event0089End & $FFFF) }
  [138] = { offset = (Event008AEnd & $FFFF) }
  [139] = { offset = (Event008BEnd & $FFFF) }
  [140] = { offset = (Event008CEnd & $FFFF) }
  [141] = { offset = (Event008DEnd & $FFFF) }
  [142] = { offset = (Event008EEnd & $FFFF) }
  [143] = { offset = (Event008FEnd & $FFFF) }
  [144] = { offset = (Event0090End & $FFFF) }
  [145] = { offset = (Event0091End & $FFFF) }
  [146] = { offset = (Event0092End & $FFFF) }
  [147] = { offset = (Event0093End & $FFFF) }
  [148] = { offset = (Event0094End & $FFFF) }
  [149] = { offset = (Event0095End & $FFFF) }
  [150] = { offset = (Event0096End & $FFFF) }
  [151] = { offset = (Event0097End & $FFFF) }
  [152] = { offset = (Event0098End & $FFFF) }
  ; Merchant prompt asking whether the party wants to see the stock.
  [153] = { offset = (Event99NekoServiceMenu & $FFFF) }
  [154] = { offset = (Event009AEnd & $FFFF) }
  [155] = { offset = (Event009BEnd & $FFFF) }
  [156] = { offset = (Event009CEnd & $FFFF) }
  [157] = { offset = (Event009DEnd & $FFFF) }
  [158] = { offset = (Event009EEnd & $FFFF) }
  [159] = { offset = (Event009FEnd & $FFFF) }
  [160] = { offset = (Event00A0End & $FFFF) }
  [161] = { offset = (Event00A1End & $FFFF) }
  [162] = { offset = (Event00A2End & $FFFF) }
  [163] = { offset = (Event00A3End & $FFFF) }
  [164] = { offset = (Event00A4End & $FFFF) }
  [165] = { offset = (Event00A5End & $FFFF) }
  [166] = { offset = (Event00A6End & $FFFF) }
  [167] = { offset = (Event00A7End & $FFFF) }
  [168] = { offset = (Event00A8End & $FFFF) }
  [169] = { offset = (Event00A9JumpTo014E & $FFFF) }
  ; Lighthouse keeper Pecard explains the coral reef and the sunken continent.
  [170] = { offset = (EventAAObserved & $FFFF) }
  [171] = { offset = (Event00ABJumpTo071C & $FFFF) }
  [172] = { offset = (Event00ACEnd & $FFFF) }
  [173] = { offset = (Event00ADEnd & $FFFF) }
  ; The party reports that a force is holding them back.
  [174] = { offset = (Event00AEPartyHeldBackByForce & $FFFF) }
  [175] = { offset = (Event00AFEnd & $FFFF) }
  ; Gold City resident introduces the city.
  [176] = { offset = (EventB0Observed & $FFFF) }
  ; Resident remarks that all of Gold Isle is made of gold.
  [177] = { offset = (Event00B1GoldIsleMadeOfGold & $FFFF) }
  ; Resident wonders where King Manmon found the gold.
  [178] = { offset = (EventB2Observed & $FFFF) }
  ; Resident explains the sealed Light Palace and the missing tower key.
  [179] = { offset = (EventB3GoldCityKeyLead & $FFFF) }
  ; Resident complains about Gold City's prices.
  [180] = { offset = (EventB4GoldCityCostOfLiving & $FFFF) }
  ; Resident says Gold Isle is sinking and people have moved to Ice Country.
  [181] = { offset = (EventB5Observed & $FFFF) }
  ; Resident identifies King Manmon's home and the first-floor hotel.
  [182] = { offset = (EventB6Observed & $FFFF) }
  ; Guard bars entry to the Golden Tower.
  [183] = { offset = (EventB7Observed & $FFFF) }
  ; Resident explains that alchemy uses Mana to turn rocks into gold.
  [184] = { offset = (EventB8Observed & $FFFF) }
  ; Resident boasts that Gold City is the richest place in the world.
  [185] = { offset = (EventB9Observed & $FFFF) }
  ; Visitors say they asked Manmon for gold.
  [186] = { offset = (EventBAObserved & $FFFF) }
  ; Resident declares that gold is what matters in life.
  [187] = { offset = (EventBBObserved & $FFFF) }
  ; Watts explains how he took over an unused place.
  [188] = { offset = (EventBCObserved & $FFFF) }
  ; Merchant starts a greeting and then refuses to deal with the party.
  [189] = { offset = (EventBDObserved & $FFFF) }
  ; Resident envies those who moved to the northern resort.
  [190] = { offset = (EventBEObserved & $FFFF) }
  [191] = { offset = (Event00BFEnd & $FFFF) }
  ; King Manmon claims the gold for himself.
  [192] = { offset = (EventC0Observed & $FFFF) }
  [193] = { offset = (Event00C1End & $FFFF) }
  [194] = { offset = (Event00C2End & $FFFF) }
  [195] = { offset = (Event00C3End & $FFFF) }
  ; Dialogue reacting to the gold's disappearance.
  [196] = { offset = (EventC4Script & $FFFF) }
  ; Event00C5End
  [197] = { offset = (Event00C5End & $FFFF) }
  ; Event00C6End
  [198] = { offset = (Event00C6End & $FFFF) }
  ; Event00C7End
  [199] = { offset = (Event00C7End & $FFFF) }
  ; Event00C8End
  [200] = { offset = (Event00C8End & $FFFF) }
  ; Event00C9End
  [201] = { offset = (Event00C9End & $FFFF) }
  ; Event00CAEnd
  [202] = { offset = (Event00CAEnd & $FFFF) }
  ; Event00CBEnd
  [203] = { offset = (Event00CBEnd & $FFFF) }
  ; Event00CCEnd
  [204] = { offset = (Event00CCEnd & $FFFF) }
  ; Traveler directs the party through the great forest to the Upper Land.
  [205] = { offset = (EventCDObserved & $FFFF) }
  ; 50 GP Cannon Travel menu for Water Palace or Gaia's Navel.
  [206] = { offset = (Script00CEPotosFinalExit & $FFFF) }
  ; 50 GP Cannon Travel menu for Potos or Gaia's Navel.
  [207] = { offset = (Event00CFCannonPotosOrGaiasNavelMenu & $FFFF) }
  ; 50 GP Cannon Travel menu for Kakkara or Ice Country.
  [208] = { offset = (DesertEventD0Observed & $FFFF) }
  ; 50 GP Cannon Travel menu for Water Palace or Upper Land.
  [209] = { offset = (EventD1Observed & $FFFF) }
  ; Elder Errand Dialogue
  [210] = { offset = (Event00D2ElderErrandDialogue & $FFFF) }
  ; A resident says the events have left them shaken.
  [211] = { offset = (Script00D3PotosBanishment & $FFFF) }
  ; Merchant says the Elder ordered him to sell to the party.
  [212] = { offset = (Script00D4PotosFinalExit & $FFFF) }
  ; Merchant explains that newly bought armor must be equipped.
  [213] = { offset = (Script00D5PotosFinalExit & $FFFF) }
  [214] = { offset = (Event00D6End & $FFFF) }
  [215] = { offset = (Event00D7End & $FFFF) }
  [216] = { offset = (Event00D8End & $FFFF) }
  [217] = { offset = (Event00D9End & $FFFF) }
  ; If RAM_PANDORA_PHANNA_STORY_STAGE is within $09-$0F, jump to event $0305. Otherwise jump to
  ; event $014E.
  [218] = { offset = (EventDAObserved & $FFFF) }
  ; Shopkeeper offers the Buy or Sell menu.
  [219] = { offset = (Event00DBShopBuyOrSellPrompt & $FFFF) }
  ; Innkeeper offers a bed for 10 GP.
  [220] = { offset = (KingdomInnGreeting00DC & $FFFF) }
  [221] = { offset = (Event00DDEnd & $FFFF) }
  [222] = { offset = (Event00DEEnd & $FFFF) }
  ; 50 GP Cannon Travel menu for Water Palace or Pandora.
  [223] = { offset = (Script00DFWoods & $FFFF) }
  ; 50 GP Cannon Travel menu for Matango or Kakkara.
  [224] = { offset = (EventE0Cannon50GpChoices & $FFFF) }
  ; 50 GP Cannon Travel menu for Matango or Ice Country.
  [225] = { offset = (DesertEventE1Observed & $FFFF) }
  ; 50 GP Cannon Travel offer to Kakkara Desert.
  [226] = { offset = (Event00E2CannonKakkaraFareOffer & $FFFF) }
  ; Numbered Cannon Travel choices for Matango, Ice Country, and the Empire.
  [227] = { offset = (EventE3Script & $FFFF) }
  [228] = { offset = (Event00E4End & $FFFF) }
  ; Cannon operator says low gunpowder limits the route to Matango.
  [229] = { offset = (Event00E5CannonMatangoGunpowderShortage & $FFFF) }
  ; Cannon operator offers to take the party back.
  [230] = { offset = (Event00E6CannonReturnFlightOffer & $FFFF) }
  ; Cannon operator accepts the flight to Matango.
  [231] = { offset = (Event00E7CannonAcceptMatangoFlight & $FFFF) }
  ; Cannon operator warns about the cold in Ice Country.
  [232] = { offset = (Script00E8Event & $FFFF) }
  ; Cannon operator tells the party to keep a low profile in the Empire.
  [233] = { offset = (EventE9Script & $FFFF) }
  ; Cannon operator wishes the party a safe flight to Matango.
  [234] = { offset = (Event00EACannonMatangoSafeFlight & $FFFF) }
  ; Cannon operator warns the party against getting stranded.
  [235] = { offset = (EventEBKakkaraCannonDestination & $FFFF) }
  ; Cannon operator agrees to attempt the long flight to the desert.
  [236] = { offset = (DesertEventECObserved & $FFFF) }
  ; Cannon operator mentions the destination's cold weather.
  [237] = { offset = (Event00EDCannonColdDestinationWarning & $FFFF) }
  ; Boarding call for the flight to Pandora.
  [238] = { offset = (Event00EECannonPandoraBoardingCall & $FFFF) }
  ; Boarding call for the flight to Potos.
  [239] = { offset = (Event00EFCannonPotosBoardingCall & $FFFF) }
  ; Cannon Travel announcement for Gaia's Navel.
  [240] = { offset = (Event00F0CannonGaiasNavelBoardingCall & $FFFF) }
  ; Short Cannon Travel announcement for Pandora.
  [241] = { offset = (Event00F1CannonPandoraAnnouncement & $FFFF) }
  ; Cannon operator accepts the desert flight and apologizes for the prior attempt.
  [242] = { offset = (Event00F2CannonDesertFlightApology & $FFFF) }
  ; Cannon operator accepts the flight to Ice Country.
  [243] = { offset = (Event00F3CannonIceCountryFlight & $FFFF) }
  ; Cannon operator wishes the party a good flight to Water Palace.
  [244] = { offset = (EventF4Observed & $FFFF) }
  ; Cannon operator warns that the people of Pandora are in a bad mood.
  [245] = { offset = (Event00F5CannonPandoraMoodWarning & $FFFF) }
  [246] = { offset = (Event00F6End & $FFFF) }
  ; Move actor 00, sequence action A2 on actors 01-03, issue party-visibility command 05, and
  ; return.
  [247] = { offset = (EventF7CannonPartyEntry & $FFFF) }
  ; Cannon Travel refuses the fare because the party has too little money.
  [248] = { offset = (Event00F8CannonRejectInsufficientFare & $FFFF) }
  ; Cannon operator gives walking directions west to Water Palace.
  [249] = { offset = (Script00F9PotosFinalExit & $FFFF) }
  ; Dont Get Hurt Dialogue
  [250] = { offset = (Event00FADontGetHurtDialogue & $FFFF) }
  ; Cannon Travel brothers introduce their service and offer the Water Palace trip Jema paid for.
  [251] = { offset = (Script00FBPotosFinalExit & $FFFF) }
  ; Cannon operator tells the party to board and runs the launch sequence.
  [252] = { offset = (EventFCCannonLaunchAndArrival & $FFFF) }
  ; Cannon operator confirms the Water Palace destination.
  [253] = { offset = (Event00FDCannonConfirmWaterPalace & $FFFF) }
  ; Cannon operator confirms the Gaia's Navel destination.
  [254] = { offset = (EventFECannonGaiaNavelPayment & $FFFF) }
  ; Request modal suspension and end the event.
  [255] = { offset = (Script00FFWoods & $FFFF) }
  ; If RAM_MANA_SWORD_STORY_STAGE is within $01-$0F, jump to event $01FF. Otherwise jump to event
  ; $0400.
  [256] = { offset = (IntroEvent0100 & $FFFF) }
  ; The boy falls from the log and realizes he cannot climb back up.
  [257] = { offset = (Script0101Opening & $FFFF) }
  ; The boy reacts in confusion at the waterfall.
  [258] = { offset = (Script0102Opening & $FFFF) }
  ; The boy pulls the Mana Sword and encounters its ghost.
  [259] = { offset = (Script0103Opening & $FFFF) }
  ; The boy identifies the village path and looks for a way through the undergrowth.
  [260] = { offset = (Script0104Opening & $FFFF) }
  ; The boy is surprised to find a Rabite by the falls.
  [261] = { offset = (Script0105Potos & $FFFF) }
  ; Elliott and Timothy warn the boy about the Elder and the ghost.
  [262] = { offset = (Script0106Opening & $FFFF) }
  ; A resident reports seeing a flash near the falls.
  [263] = { offset = (Script0107Potos & $FFFF) }
  ; A resident tells the boy that the Elder is looking for him.
  [264] = { offset = (Script0108Potos & $FFFF) }
  ; A resident comments on the unfamiliar man in the village.
  [265] = { offset = (Script0109PotosPit & $FFFF) }
  ; A resident warns the boy to stop playing with the sword.
  [266] = { offset = (Script010APotos & $FFFF) }
  ; A villager warns that monsters have surrounded Potos.
  [267] = { offset = (Script010BPotosBanishment & $FFFF) }
  ; The Elder and the boys discuss the sword before the village attack.
  [268] = { offset = (Script010CPotosPit & $FFFF) }
  ; Issue movement FF to actors 04-08, wait for their actions, and return.
  [269] = { offset = (Event010DMoveActors04Through08ThenWait & $FFFF) }
  ; Timothy tells the boy to leave.
  [270] = { offset = (Script010EPotosBanishment & $FFFF) }
  ; A resident asks what happened after seeing Elliott nearly faint.
  [271] = { offset = (Script010FPotosPit & $FFFF) }
  ; A resident wonders why a knight has come to the village.
  [272] = { offset = (Script0110PotosPit & $FFFF) }
  ; The man responds with silence.
  [273] = { offset = (Script0111PotosPit & $FFFF) }
  ; Jema helps the boy out and explains why the sword was drawn.
  [274] = { offset = (Script0112MantisFight & $FFFF) }
  ; If RAM_POTOS_STORY_STAGE is within $0A-$0F, jump to event $0000. Otherwise jump to event $04E6.
  [275] = { offset = (Script0113PotosBanishment & $FFFF) }
  ; The Potos Elder apologizes for being unable to help the boy he raised.
  [276] = { offset = (Script0114PotosBanishment & $FFFF) }
  ; A resident directs the boy to the southeast exit.
  [277] = { offset = (Script0115PotosBanishment & $FFFF) }
  ; A resident blames the boy for Potos being in danger and asks him to leave.
  [278] = { offset = (Script0116PotosBanishment & $FFFF) }
  ; A resident recognizes the source of their earlier foreboding.
  [279] = { offset = (Script0117PotosBanishment & $FFFF) }
  ; A resident expresses sadness but blames the boy.
  [280] = { offset = (Script0118PotosBanishment & $FFFF) }
  ; A resident says goodbye as the boy prepares to leave.
  [281] = { offset = (Script0119PotosBanishment & $FFFF) }
  ; A resident asks whether the boy has everything he needs before leaving.
  [282] = { offset = (Script011APotosFinalExit & $FFFF) }
  ; The boy is formally banished from Potos.
  [283] = { offset = (Script011BPotosFinalExit & $FFFF) }
  ; Sequence movement commands for actors 00 and 04 with waits, then jump to event 011B.
  [284] = { offset = (Script011CPotosFinalExit & $FFFF) }
  ; A resident urges the boy to finish his business in Potos.
  [285] = { offset = (Script011DPotosFinalExit & $FFFF) }
  ; Jump to event $0000 if RAM_WATER_SEED_POST_RECOVERY_STAGE is $00. Otherwise end.
  [286] = { offset = (Event011ETestWaterSeedPostRecovery & $FFFF) }
  ; After Water Palace stage $0A, trigger the goblin capture if the Girl rescue is still incomplete.
  [287] = { offset = (GoblinRescueTrigger011F & $FFFF) }
  ; Dyluck Departure
  [288] = { offset = (Event0120DyluckDeparture & $FFFF) }
  ; Dyluck Mission Dialogue
  [289] = { offset = (Event0121DyluckMissionDialogue & $FFFF) }
  ; Elinee Castle Whip Advice
  [290] = { offset = (Event0122ElineeCastleWhipAdvice & $FFFF) }
  ; Jema Lets Go Dialogue
  [291] = { offset = (Event0123JemaLetsGoDialogue & $FFFF) }
  ; Call event 07D2, test story byte 11, move actor 04, increment the byte and refresh actors.
  [292] = { offset = (WaterPalaceEvent124Observed & $FFFF) }
  ; Test story byte 11, sequence actor 00 and 04 movements, increment that byte and refresh actors.
  [293] = { offset = (Event0125AdvanceStory11AndMoveActors & $FFFF) }
  ; The boy decides he can cut through with the sword.
  [294] = { offset = (Event0126BoyOffersToCutThrough & $FFFF) }
  ; Jema Luka Reunion
  [295] = { offset = (Event0127JemaLukaReunion & $FFFF) }
  ; Test story byte 11, conditionally jump to event 071D, and set its low nibble to 7 on the
  ; remaining path.
  [296] = { offset = (WaterPalaceEvent128Observed & $FFFF) }
  [297] = { offset = (Event0129End & $FFFF) }
  [298] = { offset = (Event012AEnd & $FFFF) }
  ; Issue movements to actors 08-0C and return.
  [299] = { offset = (PotSceneMotion012B & $FFFF) }
  ; Issue alternate movements to actors 08-0C and return.
  [300] = { offset = (PotSceneMotion012C & $FFFF) }
  ; Sequence actor 00 movements separated by timed waits, then return.
  [301] = { offset = (BoyFaceWait012D & $FFFF) }
  ; Jump to event $0588.
  [302] = { offset = (Event12EObserved & $FFFF) }
  ; Pandoran soldier explains that the troops came to fight Elinee.
  [303] = { offset = (Event012FPandoraSoldiersSentToFightElinee & $FFFF) }
  ; Luka recognizes the Mana Sword when the boy arrives.
  [304] = { offset = (WaterPalaceEvent130LukaHealSaveAndWaterfallAdvice & $FFFF) }
  ; Test story byte 11, sequence actor 00 movements and screen effect 08, then jump to event 04E9.
  [305] = { offset = (Event0131MoveBoyAndJump04E9 & $FFFF) }
  ; Initialize movement commands for actors 05-0C and 00, wait, then apply screen effect 08 and jump
  ; to event 04EA.
  [306] = { offset = (Event0132MoveActorsAndJump04EA & $FFFF) }
  ; Luka Sword Fortress Choice Dialogue
  [307] = { offset = (Event0133LukaSwordFortressChoiceDialogue & $FFFF) }
  ; Luka restores the party and offers to save the game.
  [308] = { offset = (WaterPalaceEvent134ObservedPart0 & $FFFF) }
  ; Jema Studies Mana Dialogue
  [309] = { offset = (Event0135JemaStudiesManaDialogue & $FFFF) }
  ; Luka directs the party through Pandora to the Underground Palace.
  [310] = { offset = (WaterPalaceEvent136Observed & $FFFF) }
  ; Luka warns that the Underground Palace Seed is growing weak.
  [311] = { offset = (Event0137LukaWarnsOfWeakeningPalaceSeed & $FFFF) }
  ; Luka sends the party to find Undine behind the waterfall.
  [312] = { offset = (WaterPalaceEvent138Observed & $FFFF) }
  ; Luka explains how Undine's power can stop the lava and activate an Orb.
  [313] = { offset = (Event0139LukaExplainsUndineAndLava & $FFFF) }
  ; Luka Spear Award
  [314] = { offset = (Event013ALukaSpearAward & $FFFF) }
  ; Luka worries that Jema has not returned from Pandora.
  [315] = { offset = (Event013BLukaWorriesAboutJema & $FFFF) }
  ; Luka reports the Water Seed theft and sends the party toward Gaia's Navel.
  [316] = { offset = (Event13CLukaStolenWaterSeedWarning & $FFFF) }
  ; Luka asks the party to restore the Seed's seal with the sword.
  [317] = { offset = (Event13DResealWaterSeed & $FFFF) }
  ; Luka tells the party to find Sage Joch, reactivate the Seeds, and revive the Mana Sword.
  [318] = { offset = (Event13ELukaManaSeedGuidance & $FFFF) }
  ; Luka tells the party never to lose hope.
  [319] = { offset = (Event013FLukaEncouragesParty & $FFFF) }
  ; Pandora's guard enforces the ban on admitting outsiders.
  [320] = { offset = (Event0140PandoraGuardBarsOutsiders & $FFFF) }
  ; A resident says the ordeal felt like a dream.
  [321] = { offset = (Event0141PandoraOrdealFeltLikeDream & $FFFF) }
  ; A resident thanks the party.
  [322] = { offset = (Event0142ResidentThanksParty & $FFFF) }
  ; A resident reacts sharply to the party's chatter and refuses to continue the conversation.
  [323] = { offset = (Event143Observed & $FFFF) }
  ; A resident thanks the party after everyone returns to normal.
  [324] = { offset = (Event144Observed & $FFFF) }
  ; A resident identifies the building as Pandora's castle.
  [325] = { offset = (Event145Observed & $FFFF) }
  ; The Girl tries to speak to Phanna before the party heads for the ruins.
  [326] = { offset = (Event146PhannaDisappears & $FFFF) }
  ; Pandora's guard admits the party and directs them to Jema in the castle.
  [327] = { offset = (Event0147PandoraGuardDirectsPartyToJema & $FFFF) }
  ; House attendant directs the party upstairs to Elman and his daughter.
  [328] = { offset = (Event0148HouseAttendantDirectsPartyToElman & $FFFF) }
  ; Elman remains silent during the house conversation.
  [329] = { offset = (Event0149ElmanSilentGreeting & $FFFF) }
  ; The Girl says her father had Dyluck sent to lead the attack on Elinee.
  [330] = { offset = (Event014AGirlExplainsDyluckExpedition & $FFFF) }
  ; The Girl resolves to look for Dyluck herself.
  [331] = { offset = (Event014BGirlResolvesToFindDyluck & $FFFF) }
  ; House attendant says Elman and his daughter are at the castle arranging her marriage.
  [332] = { offset = (Event14CPandoraHouseMarriageArrangementText & $FFFF) }
  ; House attendant asks the Girl about her intended husband.
  [333] = { offset = (Event014DHouseAttendantAsksAboutMarriage & $FFFF) }
  ; Silent response from a Pandora resident.
  [334] = { offset = (Event14EPandoraSilence & $FFFF) }
  [335] = { offset = (Event014FEnd & $FFFF) }
  ; A resident says they must protect their family whatever happens.
  [336] = { offset = (Event150Observed & $FFFF) }
  ; A resident says they oppose war for the children's sake.
  [337] = { offset = (Event151Observed & $FFFF) }
  ; Lost Child Asks For Parents Dialogue
  [338] = { offset = (Event0152LostChildAsksForParentsDialogue & $FFFF) }
  ; Lost Child Seeks Parents Dialogue
  [339] = { offset = (Event0153LostChildSeeksParentsDialogue & $FFFF) }
  ; A resident refuses to discuss what is happening.
  [340] = { offset = (Event0154ResidentRefusesToDiscussTrouble & $FFFF) }
  ; A resident worries that both Grandma and Phanna have changed.
  [341] = { offset = (Event0155GrandmaAndPhannaHaveChanged & $FFFF) }
  ; A resident asks the party to help Phanna.
  [342] = { offset = (Event0156ResidentAsksPartyToHelpPhanna & $FFFF) }
  ; A resident links the strange behavior to gatherings at the southern ruins.
  [343] = { offset = (Event0157ResidentBlamesSouthernRuins & $FFFF) }
  ; A resident reports Grandma and Phanna missing and suspects the ruins.
  [344] = { offset = (Event0158GrandmaAndPhannaMissing & $FFFF) }
  ; Phanna and the Girl discuss whether Dyluck has returned safely.
  [345] = { offset = (Event0159GirlAndPhannaDiscussDyluck & $FFFF) }
  ; The Girl tells Elman she will stay away until she finds Dyluck.
  [346] = { offset = (Event015AGirlRefusesToReturnWithoutDyluck & $FFFF) }
  [347] = { offset = (Event015BEnd & $FFFF) }
  ; House attendant says Elman has been moping since his daughter left.
  [348] = { offset = (Event015CHouseAttendantWorriesAboutElman & $FFFF) }
  ; A child says both parents have returned to normal.
  [349] = { offset = (Event15DObserved & $FFFF) }
  ; A resident says the affected townspeople have lost the will to live.
  [350] = { offset = (Event015ETownspeopleLoseWillToLive & $FFFF) }
  ; Test story byte 1A, call event 07D7 and test the byte again before the event jump.
  [351] = { offset = (Event15FRuinsEntrance & $FFFF) }
  [352] = { offset = (Event0160JumpTo014E & $FFFF) }
  [353] = { offset = (Event0161JumpTo014E & $FFFF) }
  [354] = { offset = (Event0162JumpTo014E & $FFFF) }
  ; Jump to event $014E.
  [355] = { offset = (Event163RuinsResident & $FFFF) }
  [356] = { offset = (Event0164JumpTo014E & $FFFF) }
  ; Jump to event $014E.
  [357] = { offset = (Event165RuinsResident & $FFFF) }
  [358] = { offset = (Event0166JumpTo014E & $FFFF) }
  ; Phanna resists help and disappears into the crowd at the ruins.
  [359] = { offset = (Event167PhannaLeavesEntranceHall & $FFFF) }
  ; The party warns of immediate danger.
  [360] = { offset = (Event168RuinsWatchOut & $FFFF) }
  ; Locked-door message at the ruins.
  [361] = { offset = (Event0169RuinsDoorLocked & $FFFF) }
  ; If RAM_PANDORA_RUINS_STORY_STAGE is within $00-$07, jump to event $0169. Otherwise load map exit
  ; $031.
  [362] = { offset = (Event016AGateRuinsExit031OnStoryStage & $FFFF) }
  ; If RAM_PANDORA_RUINS_STORY_STAGE is within $00-$07, jump to event $0169. Otherwise load map exit
  ; $033.
  [363] = { offset = (Event016BGateRuinsExit033OnStoryStage & $FFFF) }
  ; Jump to event $0000 if RAM_PANDORA_RUINS_STORY_STAGE is in $03-$0F. Otherwise end.
  [364] = { offset = (Event16CRuinsProgressionGate & $FFFF) }
  ; Thanatos Trap And Wall Face Dialogue
  [365] = { offset = (Event16DThanatosTrapAndWallFaceDialogue & $FFFF) }
  ; Thanatos Aftermath Dialogue
  [366] = { offset = (Event016EThanatosAftermathDialogue & $FFFF) }
  ; Silent response during the ruins aftermath.
  [367] = { offset = (Event016FSilentRuinsAftermath & $FFFF) }
  ; Freed Villager Castle Advice Dialogue
  [368] = { offset = (Event0170FreedVillagerCastleAdviceDialogue & $FFFF) }
  ; Freed Villager Location Dialogue
  [369] = { offset = (Event0171FreedVillagerLocationDialogue & $FFFF) }
  ; Freed Woman Dishes Dialogue
  [370] = { offset = (Event0172FreedWomanDishesDialogue & $FFFF) }
  ; Jema Aftermath Dialogue
  [371] = { offset = (Event0173JemaAftermathDialogue & $FFFF) }
  ; Freed Grandmother Asks For Phanna Dialogue
  [372] = { offset = (Event0174FreedGrandmotherAsksForPhannaDialogue & $FFFF) }
  ; Freed Resident Headache Dialogue
  [373] = { offset = (Event0175FreedResidentHeadacheDialogue & $FFFF) }
  [374] = { offset = (Event0176End & $FFFF) }
  ; A resident grieves for Phanna.
  [375] = { offset = (Event0177ResidentGrievesForPhanna & $FFFF) }
  [376] = { offset = (Event0178End & $FFFF) }
  [377] = { offset = (Event0179End & $FFFF) }
  [378] = { offset = (Event017AEnd & $FFFF) }
  [379] = { offset = (Event017BEnd & $FFFF) }
  [380] = { offset = (Event017CEnd & $FFFF) }
  [381] = { offset = (Event017DEnd & $FFFF) }
  ; Clear the low nibble of story byte 0A, test story byte 13, call event 047F, move actors 01-04
  ; and invoke screen effect 08.
  [382] = { offset = (Event17EObserved & $FFFF) }
  ; The Girl confronts a soldier for helping Elman send Dyluck to the witch's castle.
  [383] = { offset = (Event017FGirlConfrontsSoldierAboutDyluck & $FFFF) }
  ; Jema tells the party he will investigate the people gathering at the ruins.
  [384] = { offset = (Event0180JemaInvestigatesRuinsGathering & $FFFF) }
  ; Pandora's King complains that the people are behaving like zombies.
  [385] = { offset = (Event0181PandoraKingDescribesZombies & $FFFF) }
  ; Pandora's Queen advises the banished boy to leave the troubled kingdom.
  [386] = { offset = (Event0182PandoraQueenAdvisesBoyToLeave & $FFFF) }
  ; Nobleman Peaceful Country Dialogue
  [387] = { offset = (Event0183NoblemanPeacefulCountryDialogue & $FFFF) }
  ; A guard denies permission to enter.
  [388] = { offset = (Event0184GuardRefusesEntry & $FFFF) }
  ; A resident explains that Tasnica is Pandora's ally.
  [389] = { offset = (Event0185PandoraAllianceWithTasnica & $FFFF) }
  ; The Girl recognizes the boy she rescued and asks him to help save Dyluck.
  [390] = { offset = (Event0186GirlAsksBoyToRescueDyluck & $FFFF) }
  ; The Girl rejects Elman's plans and insists on making her own decisions.
  [391] = { offset = (Event0187GirlRejectsElmanMarriagePlans & $FFFF) }
  ; Jump to event $0187 if RAM_PANDORA_DIALOGUE_STAGE is in $00-$01. Otherwise end.
  [392] = { offset = (Event0188CheckPandoraMarriageDialogueStage & $FFFF) }
  ; A resident says the region has been cursed by a witch.
  [393] = { offset = (Event0189ResidentBlamesWitchCurse & $FFFF) }
  ; A resident says Elman arranged his daughter's marriage and directs the party upstairs.
  [394] = { offset = (Event018ADirectionsToElmansDaughter & $FFFF) }
  ; Pandora Castle identification.
  [395] = { offset = (Event018BIdentifyPandoraCastle & $FFFF) }
  ; A resident suspects the northern witch is behind the recent changes.
  [396] = { offset = (Event018CResidentSuspectsNorthernWitch & $FFFF) }
  ; A resident asks whether the party has seen the Mana Tree.
  [397] = { offset = (Event018DResidentAsksAboutManaTree & $FFFF) }
  ; A child is waiting for Dyluck to return and play.
  [398] = { offset = (Event018EChildWaitsForDyluck & $FFFF) }
  ; A resident senses evil in the southern ruins.
  [399] = { offset = (Event018FResidentSensesEvilInRuins & $FFFF) }
  ; A resident recalls the Empire's attack about fifteen years earlier.
  [400] = { offset = (Event190Observed & $FFFF) }
  ; A resident wonders why the people at the ruins wear masks.
  [401] = { offset = (Event0191ResidentAsksAboutMasks & $FFFF) }
  ; Elman explains why he tried to arrange his daughter's marriage.
  [402] = { offset = (Event0192ElmanExplainsArrangedMarriage & $FFFF) }
  ; The offended nobleman calls off the marriage discussion.
  [403] = { offset = (Event0193NoblemanCallsOffMarriage & $FFFF) }
  ; The Girl calls out to Elman.
  [404] = { offset = (Event0194GirlCallsForElman & $FFFF) }
  ; Treasury guard explains that the treasure is reserved for the legendary knight.
  [405] = { offset = (Event0195GuardExplainsTreasuryRestriction & $FFFF) }
  ; A resident asks whether the party defeated the witch.
  [406] = { offset = (Event0196ResidentAsksAboutWitchDefeat & $FFFF) }
  ; A nobleman says Jema's prediction that the party would save the country was true.
  [407] = { offset = (Event197Observed & $FFFF) }
  ; A soldier confesses to feigning illness to avoid fighting the witch.
  [408] = { offset = (Event0198SoldierAdmitsFeigningIllness & $FFFF) }
  ; A resident says Dyluck's squad has not returned from Elinee's castle.
  [409] = { offset = (Event0199DyluckSquadMissing & $FFFF) }
  ; A resident reports that townspeople and soldiers have turned into zombies.
  [410] = { offset = (Event019AReportPeopleAndSoldiersTurnedToZombies & $FFFF) }
  ; A resident plans to leave Pandora because it is dangerous.
  [411] = { offset = (Event019BResidentPlansToLeavePandora & $FFFF) }
  ; An attendant says the King is in his room.
  [412] = { offset = (Event019CAttendantDirectsPartyToKing & $FFFF) }
  [413] = { offset = (Event019DEnd & $FFFF) }
  ; Jump to event $019F (Elman Family Argument Dialogue) if story byte $CF0D is $01. Otherwise end.
  [414] = { offset = (Event19EObserved & $FFFF) }
  ; Elman Family Argument Dialogue
  [415] = { offset = (Event019FElmanFamilyArgumentDialogue & $FFFF) }
  ; Empire Invasion Tragedy Dialogue
  [416] = { offset = (Event01A0EmpireInvasionTragedyDialogue & $FFFF) }
  ; Calm Down Advice Dialogue
  [417] = { offset = (Event01A1CalmDownAdviceDialogue & $FFFF) }
  ; Pandora King chamber identification.
  [418] = { offset = (Event1A2Observed & $FFFF) }
  ; King Looks Troubled Dialogue
  [419] = { offset = (Event01A3KingLooksTroubledDialogue & $FFFF) }
  [420] = { offset = (Event01A4End & $FFFF) }
  ; Pandora's King recognizes the Mana Sword wielder and offers the treasury.
  [421] = { offset = (Event1A5PandoraKingOffersTreasury & $FFFF) }
  ; Pandora's King thanks the party and invites them to return.
  [422] = { offset = (Event1A6PandoraKingThanksParty & $FFFF) }
  ; Resident reports that the King has recovered from his depression.
  [423] = { offset = (Event1A7Observed & $FFFF) }
  [424] = { offset = (Event01A8End & $FFFF) }
  [425] = { offset = (Event01A9End & $FFFF) }
  [426] = { offset = (Event01AAEnd & $FFFF) }
  [427] = { offset = (Event01ABEnd & $FFFF) }
  ; Test story byte 60 before calls to events 0791, 01BF, 078C and 079F.
  [428] = { offset = (GaiaSwitch01AC & $FFFF) }
  ; Test story byte 60 before a sequence of event calls and set its low nibble to 7.
  [429] = { offset = (GaiaSecondSwitch01AD & $FFFF) }
  ; Test story bytes 15 and 60 before calling event 01BF three times.
  [430] = { offset = (Event01AECheckStory15And60ForTripleCall01BF & $FFFF) }
  ; Call event 0007, then test story byte 61 against four values and conditionally jump.
  [431] = { offset = (GaiaSwitchRoute01AF & $FFFF) }
  ; Watts offers to reforge the rusty sword for 100 GP.
  [432] = { offset = (Script01B0DwarfInnWatts & $FFFF) }
  ; Watts invites the party to return if they change their minds about reforging.
  [433] = { offset = (Event01B1WattsReforgingFarewell & $FFFF) }
  ; Watts reforges the Mana Sword and notices that his hammer has begun to glow.
  [434] = { offset = (Script01B2DwarfInnWatts & $FFFF) }
  ; Watts repeats the 100 GP reforging offer.
  [435] = { offset = (Event01B3WattsRepeatsHundredGpOffer & $FFFF) }
  ; Watts tells the party to come back for the axe.
  [436] = { offset = (Event01B4WattsAxePickupReminder & $FFFF) }
  ; Watts discovers that Mana weapons gain power when held and offers his axe.
  [437] = { offset = (Script01B5SpriteWatts & $FFFF) }
  ; Watts explains Orb upgrades and shows the party a shortcut.
  [438] = { offset = (Script01B6SpriteWatts & $FFFF) }
  ; Watts asks which weapon is ready to upgrade.
  [439] = { offset = (Event1B7Observed & $FFFF) }
  ; Set the low nibbles of story bytes FD and FE, test bytes 60 and 15, and conditionally call or
  ; jump to events.
  [440] = { offset = (Script01B8GaiaRoomEntry & $FFFF) }
  ; The Elder thanks the party and explains how the Sprite lost its memory.
  [441] = { offset = (Script01B9Tropicallo & $FFFF) }
  ; Set place-name index $1E, then route the Gaia's Navel detour using Water Palace, Sprite, and
  ; Girl state.
  [442] = { offset = (Event01BARouteGaiasNavelDetour & $FFFF) }
  ; Replace the low nibble of RAM_GAIA_NAVEL_SWITCH_ROUTE with $1, then end the event.
  [443] = { offset = (Event01BBSetGaiasNavelSwitchRouteOne & $FFFF) }
  ; Set the low nibble of RAM_GAIA_NAVEL_SWITCH_ROUTE to $2, then jump to event $070E.
  [444] = { offset = (Event01BCSetGaiasNavelSwitchRouteTwo & $FFFF) }
  ; The Girl challenges the Underground Palace detour and asks where to go.
  [445] = { offset = (Event01BDGirlQuestionsUndergroundPalaceDetour & $FFFF) }
  ; The party senses something approaching from below.
  [446] = { offset = (Script01BETropicallo & $FFFF) }
  ; Increment the low nibble of story byte 60, reload map pieces, and return.
  [447] = { offset = (GaiaIncrementReload01BF & $FFFF) }
  ; Dwarf Village introduction.
  [448] = { offset = (Event01C0WelcomeToDwarfVillage & $FFFF) }
  ; A dwarf mentions the Sprite washed into the village and its magic show.
  [449] = { offset = (Event01C1DwarfDescribesSpriteExhibit & $FFFF) }
  ; A dwarf reports underground rumbling that sounds like digging.
  [450] = { offset = (Script01C2Dwarf & $FFFF) }
  ; A dwarf reacts to another small earthquake.
  [451] = { offset = (Script01C3Dwarf & $FFFF) }
  ; A dwarf says the Underground Palace was buried long ago.
  [452] = { offset = (Event01C4DwarfRecallsBuriedPalace & $FFFF) }
  ; The Girl refuses to enter and asks whether the boy will go alone.
  [453] = { offset = (Event01C5GirlRefusesToEnterPalace & $FFFF) }
  ; The Girl leaves the party to continue alone.
  [454] = { offset = (Event01C6GirlLeavesParty & $FFFF) }
  ; The Sprite and Elder discuss their staged performance and expected profits.
  [455] = { offset = (Script01C7SpriteRefund & $FFFF) }
  ; Jump to event $01C7 if RAM_SPRITE_SHOW_STORY_STAGE is $04. Otherwise end.
  [456] = { offset = (Script01C8SpriteRefund & $FFFF) }
  ; The Elder welcomes the party to Dwarf Village and suggests visiting the exhibit.
  [457] = { offset = (Event01C9ElderWelcomesPartyToVillage & $FFFF) }
  ; The Elder explains the Sprite's flood story and apologizes for the show.
  [458] = { offset = (Script01CASpriteRefund & $FFFF) }
  ; The Elder and Sprite repeat their apology for the show.
  [459] = { offset = (Script01CBSpriteRefund & $FFFF) }
  ; Exhibit attendant offers admission for 50 GP.
  [460] = { offset = (Script01CCDwarf & $FFFF) }
  ; Exhibit attendant invites the party to return.
  [461] = { offset = (Event01CDExhibitAttendantFarewell & $FFFF) }
  ; The dwarf presents the Rabiteman and then the Sprite Child.
  [462] = { offset = (Script01CEDwarf & $FFFF) }
  ; The Sprite thanks the party for the donation.
  [463] = { offset = (Script01CFDwarf & $FFFF) }
  ; The Sprite complains that local donations are not enough.
  [464] = { offset = (Event01D0SpriteComplainsAboutDonations & $FFFF) }
  ; Refund the Sprite exhibit's 50 GP admission, advance the refund counter, and suspend the modal
  ; window.
  [465] = { offset = (Script01D1SpriteRefund & $FFFF) }
  ; Refund the Sprite's 100 GP donation and clear the donation flag before returning.
  [466] = { offset = (Script01D2SpriteRefund & $FFFF) }
  ; The Sprite calls the boy brother and asks to be named.
  [467] = { offset = (Script01D3SpriteWatts & $FFFF) }
  ; The Elder explains how to reach the Underground Palace and why Elinee must remove the lava seal.
  [468] = { offset = (Script01D4SpriteWatts & $FFFF) }
  ; The Elder is pleased and calls the Sprite's attention to the news.
  [469] = { offset = (Script01D5Tropicallo & $FFFF) }
  ; The Elder pleads with the party and offers a Yes or No choice.
  [470] = { offset = (Event01D6ElderAppealsForHelp & $FFFF) }
  ; Neko offers services after meeting the party in an unusual place.
  [471] = { offset = (Event01D7NekoOffersServices & $FFFF) }
  ; The Girl screams when startled.
  [472] = { offset = (Script01D8Woods & $FFFF) }
  ; The Girl calls for help.
  [473] = { offset = (Event01D9GirlCallsForHelp & $FFFF) }
  ; The Girl recruits the boy to rescue Dyluck and joins the party.
  [474] = { offset = (Event01DAGirlJoinsDyluckRescue & $FFFF) }
  ; Test story byte 17, call events 0791 and 078C, set its low nibble to 1, and reload map pieces.
  [475] = { offset = (CastleEvent01DBEntranceGate & $FFFF) }
  ; The party finds the captured soldiers and asks where Dyluck is.
  [476] = { offset = (CastleEvent01DCRescuedSoldier & $FFFF) }
  ; The Sprite asks the boy to choose a name before joining.
  [477] = { offset = (Event01DDSpriteAsksForName & $FFFF) }
  ; The captured Neko explains his predicament and offers help.
  [478] = { offset = (CastleEvent01DECapturedNeko & $FFFF) }
  ; Neko offers Save, Buy, and Sell in the witch's castle.
  [479] = { offset = (CastleEvent01DFNekoServices & $FFFF) }
  ; Jump to event $0710 if RAM_ELINEE_CASTLE_PROGRESS is in $00-$05. Otherwise end.
  [480] = { offset = (CastleEvent01E0ElineeMusic & $FFFF) }
  ; Elinee threatens the noisy party in her castle.
  [481] = { offset = (CastleEvent01E1ElineeFirstAudience & $FFFF) }
  ; Call event 0506, increment the low nibble of story byte 53, set byte 17 to 6, and issue
  ; room/event transfers.
  [482] = { offset = (CastleResolutionEvent1E2SpikeyVictoryReturn & $FFFF) }
  ; Elinee says she has become an ordinary old woman and renounces further harm.
  [483] = { offset = (CastleResolutionEvent1E3ElineeAftermathDispatch & $FFFF) }
  ; Call event $0793 with a continuation to load map exit $050.
  [484] = { offset = (Script01E4Woods & $FFFF) }
  ; The Girl rejoins the party and renews her plan to save Dyluck.
  [485] = { offset = (Event01E5GirlRejoinsToRescueDyluck & $FFFF) }
  ; The Girl reacts to the creature and looks for something she bought from Neko.
  [486] = { offset = (Event01E6GirlSearchesForNekoPurchase & $FFFF) }
  ; Elinee sends Dyluck to the Pandora ruins and explains her dealings with Thanatos.
  [487] = { offset = (CastleEvent01E7DyluckAndSpikeySummoning & $FFFF) }
  ; Test story byte 53, call event 0785, increment and reload it six times, then call events 0788
  ; and 0783.
  [488] = { offset = (CastleEvent01E8MovingWallSequence & $FFFF) }
  ; Check Elinee Castle's three-person platform gates, hold and gather the party, then call the
  ; platform action.
  [489] = { offset = (CastleEvent01E9ThreePersonPlatform & $FFFF) }
  ; Elinee gives the party permission to take her chest's contents.
  [490] = { offset = (CastleResolutionEvent1EAElineeOffersChests & $FFFF) }
  ; Open a dialogue window, call event 01EA, then close the window.
  [491] = { offset = (Event01EBShowDialogueFromEvent01EA & $FFFF) }
  ; The party says the obstruction requires an axe.
  [492] = { offset = (Script01ECWoods & $FFFF) }
  ; Elinee apologizes and explains why she traded with Thanatos.
  [493] = { offset = (CastleResolutionEvent1EDElineeTransformationAndConfession & $FFFF) }
  ; Elinee offers to send the party outside.
  [494] = { offset = (CastleResolutionEvent1EEElineeTeleportChoice & $FFFF) }
  ; Call event 079C, increment the low nibble of story byte 5E, and reload map pieces.
  [495] = { offset = (Event01EFAdvanceStory5EAndReloadMapPieces & $FFFF) }
  ; Queue audio request 02/1D/0F/88, increment the low nibble of story byte 53, reload map pieces,
  ; and return.
  [496] = { offset = (CastleEvent01F0CastleUpperGalleryEntrance & $FFFF) }
  [497] = { offset = (Event01F1End & $FFFF) }
  ; Increment the low nibble of story byte 17, call event 0794, change room and jump to event 0617.
  [498] = { offset = (CastleResolutionEvent1F2ElineeTeleportAccepted & $FFFF) }
  [499] = { offset = (Event01F3End & $FFFF) }
  ; The speaker responds with a puzzled pause.
  [500] = { offset = (Event01F4PuzzledPause & $FFFF) }
  ; Elinee explains that the Underground Palace Orb responds to ice magic.
  [501] = { offset = (CastleResolutionEvent1F5ElineeUndergroundPalaceAdvice & $FFFF) }
  ; Luka summons the party to Water Palace and the Girl agrees to go along.
  [502] = { offset = (CastleResolutionEvent1F6LukaCallAndPartyAgreement & $FFFF) }
  [503] = { offset = (Event01F7End & $FFFF) }
  [504] = { offset = (Event01F8End & $FFFF) }
  [505] = { offset = (Event01F9End & $FFFF) }
  [506] = { offset = (Event01FAEnd & $FFFF) }
  [507] = { offset = (Event01FBEnd & $FFFF) }
  [508] = { offset = (Event01FCEnd & $FFFF) }
  ; The Girl recommends visiting the blacksmith in Gaia's Navel first.
  [509] = { offset = (Event01FDGirlSuggestsVisitingBlacksmith & $FFFF) }
  ; The Girl asks the party to return to the Haunted Forest route to Elinee's castle.
  [510] = { offset = (Event01FEGirlRequestsHauntedForestRoute & $FFFF) }
  ; Load map exit $00E with End as the continuation.
  [511] = { offset = (Event01FFLoadMapExit00E & $FFFF) }
  ; Mana Sword Power Dialogue
  [512] = { offset = (Event0200ManaSwordPowerDialogue & $FFFF) }
  ; Reenergize Sword Dialogue
  [513] = { offset = (Event0201ReenergizeSwordDialogue & $FFFF) }
  ; Become Hero Dialogue
  [514] = { offset = (Event0202BecomeHeroDialogue & $FFFF) }
  ; Luka recounts how the Mana Sword ended the ancients' battle over the Fortress.
  [515] = { offset = (Event0203LukaRecallsAncientManaSwordBattle & $FFFF) }
  ; Water Seed Ceremony
  [516] = { offset = (Event204WaterSeedCeremony & $FFFF) }
  ; Luka warns the party to restore the sword before the Empire revives the Fortress.
  [517] = { offset = (Event0205LukaWarnsOfFortressRevival & $FFFF) }
  ; Reaction of disbelief during the Mana Sword conversation.
  [518] = { offset = (Event0206DisbeliefAtManaSwordStory & $FFFF) }
  ; The speaker identifies a sign that Mana is fading.
  [519] = { offset = (Event0207SignsOfFadingMana & $FFFF) }
  ; The boy wonders whether drawing the sword made everyone angry.
  [520] = { offset = (Event0208BoyQuestionsDrawingTheSword & $FFFF) }
  ; Replace the low nibble of RAM_GIRL_RESCUE_COMPLETION with $2, then return to the caller.
  [521] = { offset = (Event0209SetGirlRescueStageTwo & $FFFF) }
  ; Luka describes the Seed theft and sends later visits to her encouragement dialogue.
  [522] = { offset = (Event020ALukaRecountsSeedTheft & $FFFF) }
  ; Clear the low nibble of story byte 50, call event 06F6, change room and call event 07C3.
  [523] = { offset = (Event20BObserved & $FFFF) }
  ; Set the low nibble of story byte 1E to 5 and byte 11 to 0E, call event 0505, then jump to event
  ; 020B.
  [524] = { offset = (Event20CObserved & $FFFF) }
  [525] = { offset = (Event020DJumpTo020B & $FFFF) }
  [526] = { offset = (Event020EJumpTo020B & $FFFF) }
  ; The Elder asks the party to reconsider helping the Sprite.
  [527] = { offset = (Event020FElderAsksPartyToReconsider & $FFFF) }
  ; The Elder asks the party to take care of the Sprite.
  [528] = { offset = (Event0210ElderEntrustsSpriteToParty & $FFFF) }
  ; Exhibit operator says he is not the Elder and offers to show his attraction.
  [529] = { offset = (Event0211ExhibitOperatorOffersTour & $FFFF) }
  ; Jema reports the Empire has withdrawn, gives the party an item, and warns that time is short.
  [530] = { offset = (Event212JemaUpperLandGuidance & $FFFF) }
  ; Jema says he is leaving to see Sage Luka.
  [531] = { offset = (Event213JemaFarewell & $FFFF) }
  [532] = { offset = (Event0214End & $FFFF) }
  [533] = { offset = (Event0215End & $FFFF) }
  [534] = { offset = (Event0216End & $FFFF) }
  [535] = { offset = (Event0217End & $FFFF) }
  ; Sprite gives the seasonal route clue: walk spring through winter, then spring again.
  [536] = { offset = (Event218SpriteSeasonPathClue & $FFFF) }
  ; A speaker reacts that a sound came from the right.
  [537] = { offset = (Event219Observed & $FFFF) }
  [538] = { offset = (Event021AEnd & $FFFF) }
  [539] = { offset = (Event021BEnd & $FFFF) }
  ; Test story bytes 0D and 0E and conditionally jump to events 021D or 021E; otherwise jump to
  ; 021F.
  [540] = { offset = (Script021CWoods & $FFFF) }
  ; Traveler says a girl entered the Haunted Forest alone.
  [541] = { offset = (Event021DTravelerSawGirlEnterHauntedForest & $FFFF) }
  ; Traveler recalls seeing a child swept into Gaia's Navel by floodwater.
  [542] = { offset = (Event021ETravelerSawChildInFlood & $FFFF) }
  ; Traveler is relieved that the party is safe.
  [543] = { offset = (Script021FWoods & $FFFF) }
  ; Kippo Village introduction.
  [544] = { offset = (Event0220WelcomeToKippoVillage & $FFFF) }
  ; Resident directs the party north to Gaia's Navel and the dwarves.
  [545] = { offset = (Event0221DirectionsToGaiasNavelDwarves & $FFFF) }
  ; A child identifies the village shop as their father's.
  [546] = { offset = (Event0222ChildDescribesFathersShop & $FFFF) }
  ; A woman remarks that her husband's brothers look alike.
  [547] = { offset = (Event0223WomanDescribesSimilarLookingBrothers & $FFFF) }
  ; A cannon operator identifies his own home and says his wife is upstairs.
  [548] = { offset = (Event0224CannonOperatorIdentifiesHome & $FFFF) }
  ; A resident comments on Kippo's reaction to news of the kingdom.
  [549] = { offset = (Event0225KippoReactsToNews & $FFFF) }
  ; A parent says Dyluck has been too busy to visit.
  [550] = { offset = (Event0226DyluckTooBusyToVisit & $FFFF) }
  ; Dyluck's mother insists he is safe after hearing he is missing.
  [551] = { offset = (Event0227DyluckMotherInsistsHeIsSafe & $FFFF) }
  ; Dyluck's father reacts to news of his disappearance.
  [552] = { offset = (Event0228DyluckFatherLearnsHeIsMissing & $FFFF) }
  ; Queue audio request 02/72/0F/88, increment the low nibble of story byte 1C, reload map pieces,
  ; and return.
  [553] = { offset = (Event229Observed & $FFFF) }
  ; Queue audio request 02/72/0F/88, increment the low nibble of story byte 1D, reload map pieces,
  ; and return.
  [554] = { offset = (Event22AObserved & $FFFF) }
  ; Call event 0791, increment the low nibbles of story bytes 1C and 1D, reload map pieces, and call
  ; event 078C.
  [555] = { offset = (Event22BObserved & $FFFF) }
  ; Test story bytes 1C and 1D and conditionally call event 0229 or jump to 022B.
  [556] = { offset = (Event22CObserved & $FFFF) }
  ; Test story bytes 1D and 1C and conditionally call event 022A or jump to 022B.
  [557] = { offset = (Event22DObserved & $FFFF) }
  ; Gnome thanks the party, apologizes for using them, and agrees to serve the Sprite.
  [558] = { offset = (Event22EGnomeMagic & $FFFF) }
  ; The party refuses to leave their companion behind.
  [559] = { offset = (Event022FPartyRefusesToLeaveCompanion & $FFFF) }
  ; Call event $07CE with a continuation to call event $078D.
  [560] = { offset = (WaterPalaceEvent230Observed & $FFFF) }
  ; Test story bytes 11 and A9, conditionally transfer, and call event 07CD.
  [561] = { offset = (WaterPalaceEvent231Observed & $FFFF) }
  ; If RAM_ROOM_MECHANISM_STATE_A9 equals $00, jump to event $0235. Otherwise jump to event $070B.
  [562] = { offset = (WaterPalaceEvent232Observed & $FFFF) }
  ; Call events 0500 and 0784, set the low nibble of story byte A9 to 1, reload map pieces, and jump
  ; to event 070B.
  [563] = { offset = (WaterPalaceEvent233TonpoleEncounter & $FFFF) }
  [564] = { offset = (Event0234JumpTo070B & $FFFF) }
  ; The party reacts with surprise.
  [565] = { offset = (WaterPalaceEvent235WaterfallEncounterChoreography & $FFFF) }
  ; A gnome confronts the party; Sprite insults him and challenges him.
  [566] = { offset = (Event236GnomeConfrontation & $FFFF) }
  ; Increment the low nibble of story byte 18, call event 0502, change room, call event 07D2, and
  ; increment the low nibble of story byte A8.
  [567] = { offset = (Event237FireGigasVictory & $FFFF) }
  ; Set the low nibble of story byte 61 to 4, test byte 18, and conditionally jump to events 072A or
  ; 071D.
  [568] = { offset = (Event238Observed & $FFFF) }
  ; Call event 0351, test story bytes 18 and 99, and conditionally jump to events.
  [569] = { offset = (Event239Observed & $FFFF) }
  ; The party examines the Underground Palace Orb and considers seeking Elinee's help.
  [570] = { offset = (Event023AUndergroundPalaceOrbAndElinee & $FFFF) }
  ; The party identifies the stage room.
  [571] = { offset = (Event23BStageRoomWarning & $FFFF) }
  ; Neko offers Save, Buy, and Sell after greeting the party in fair weather.
  [572] = { offset = (Event23CNekoMoogleVillageShop & $FFFF) }
  ; Watts remarks on the fresh air after leaving the underground village.
  [573] = { offset = (Event23DWattsFreshAir & $FFFF) }
  ; Call events 0480 and 0060, then jump to event 01B7.
  [574] = { offset = (Event23EObserved & $FFFF) }
  ; The party spots something and decides to leave.
  [575] = { offset = (Event023FPartySpotsSomethingAndLeaves & $FFFF) }
  ; Change room, clear the low nibble of story byte 54, and end the event.
  [576] = { offset = (Event240Observed & $FFFF) }
  ; Change room, test story byte 54 and conditionally increment its low nibble.
  [577] = { offset = (Event0241ChangeRoomAndAdvanceStory54 & $FFFF) }
  ; Change room, clear the low nibble of story byte 54, and end the event.
  [578] = { offset = (Event0242ChangeRoomAndClearStory54 & $FFFF) }
  ; Change room, test story byte 54 and conditionally increment its low nibble.
  [579] = { offset = (Event0243ChangeRoomAndAdvanceStory54 & $FFFF) }
  ; Load map exit $202 and clear the low nibble of the Upper Land transition stage.
  [580] = { offset = (Event0244LoadExit202AndClearUpperLandStage & $FFFF) }
  ; Advance the Upper Land transition stage when it is two and select an exit from the story phase.
  [581] = { offset = (Event0245AdvanceUpperLandStageAndSelectExit & $FFFF) }
  ; Reset the Upper Land transition stage and select an exit from the story phase.
  [582] = { offset = (Event0246ResetUpperLandStageAndSelectExit & $FFFF) }
  ; Change room, test story byte 54, and conditionally jump to event 024D.
  [583] = { offset = (Event247Observed & $FFFF) }
  ; Test story byte 20 twice for conditional jumps, then change room and jump to event 0711.
  [584] = { offset = (Event248Observed & $FFFF) }
  ; Load map exit $1F1 with a continuation to jump to event $070E.
  [585] = { offset = (Event249Observed & $FFFF) }
  ; Moogle greeting.
  [586] = { offset = (Event24AMoogleVillageGreeting & $FFFF) }
  ; The party realizes the Moogle is crying because Pebblers took over its village.
  [587] = { offset = (Event24BMoogleCryingTranslation & $FFFF) }
  ; The party celebrates that the Moogles can return to their village.
  [588] = { offset = (Event24CMoogleVillageRescued & $FFFF) }
  ; Jump to event $0219 if RAM_UPPER_LANDS_SPRITE_ROUTE_STATE is $01. Otherwise end.
  [589] = { offset = (Event24DObserved & $FFFF) }
  ; Load map exit $1F2 with a continuation to jump to event $0619.
  [590] = { offset = (Event024ELoadExit1F2ThenJump0619 & $FFFF) }
  ; A resident reports that the Empire sent monsters into the palace.
  [591] = { offset = (Event024FEmpireMonstersInPalace & $FFFF) }
  ; Sprite returns to find the village devastated and notices something nearby.
  [592] = { offset = (Event250SpriteVillageDevastated & $FFFF) }
  ; Call event 0506, increment the low nibble of story byte 22, set byte 21 to 3, refresh actors,
  ; reload map pieces and call event 07CB.
  [593] = { offset = (Event251Observed & $FFFF) }
  ; Jump to event $04E2.
  [594] = { offset = (Event252GrandpaConversationDispatch & $FFFF) }
  ; Grandpa offers to heal the party and asks whether to save the game.
  [595] = { offset = (Event253GrandpaHealingAndSave & $FFFF) }
  ; Test story byte 21 for two conditional event jumps, then change room.
  [596] = { offset = (Event0254RouteRoomChangeByStory21 & $FFFF) }
  ; Load map exit $040 with a continuation to jump to event $0704.
  [597] = { offset = (Event0255LoadExit040ThenJump0704 & $FFFF) }
  ; Load map exit $040 with a continuation to jump to event $0704.
  [598] = { offset = (Event0256LoadExit040ThenJump0704 & $FFFF) }
  ; Grandpa sends the party off with a farewell before the Wind Palace.
  [599] = { offset = (Event257WindPalaceEntry & $FFFF) }
  ; The Sprite recovers lost memories.
  [600] = { offset = (Event258SpriteMemoryReturns & $FFFF) }
  ; After landing, the party asks the Sprite to lead them through the forest.
  [601] = { offset = (Event259SpriteForgotForestRoute & $FFFF) }
  ; Call event 0352, test story byte 9A, conditionally jump to 025B and call event 0799.
  [602] = { offset = (Event25AObserved & $FFFF) }
  ; Call event 0794, set the low nibble of story byte 20 to 4, refresh actors and reload map pieces.
  [603] = { offset = (Event25BObserved & $FFFF) }
  ; Event $025C ends immediately.
  [604] = { offset = (Event25CObserved & $FFFF) }
  ; Castle guards require the King's permission before allowing entry.
  [605] = { offset = (Event025DCastleGuardRequiresKingsPermission & $FFFF) }
  ; The guard allows the party to pass.
  [606] = { offset = (Event025ECastleGuardGrantsPassage & $FFFF) }
  ; A resident confirms the King is inside.
  [607] = { offset = (Event25FKingInside & $FFFF) }
  ; Jump to event $061C.
  [608] = { offset = (Event260Observed & $FFFF) }
  ; Jump to event $04E3 (Truffle Legend Dialogue).
  [609] = { offset = (Event261Observed & $FFFF) }
  ; Nobleman King Truffle Dialogue
  [610] = { offset = (Event0262NoblemanKingTruffleDialogue & $FFFF) }
  ; White Dragon Rumor Dialogue
  [611] = { offset = (Event0263WhiteDragonRumorDialogue & $FFFF) }
  ; Mana Beast Legend Dialogue
  [612] = { offset = (Event0264ManaBeastLegendDialogue & $FFFF) }
  ; White Dragon Sighting Dialogue
  [613] = { offset = (Event0265WhiteDragonSightingDialogue & $FFFF) }
  ; Call event $079B with End as the continuation.
  [614] = { offset = (Event266Observed & $FFFF) }
  ; Watts is relieved the party has not left yet.
  [615] = { offset = (Event267Observed & $FFFF) }
  ; A resident says someone has told them about the party.
  [616] = { offset = (Event268Observed & $FFFF) }
  ; King Truffle encourages the party.
  [617] = { offset = (Event0269KingTruffleEncouragesParty & $FFFF) }
  ; A nobleman recognizes the party as the legendary knight and recalls the serpent that killed the
  ; last king.
  [618] = { offset = (Event026ANoblemanRecallsKnightAndSerpent & $FFFF) }
  ; Clear the low nibble of story byte 0A, queue audio request F1/00/00/00, and return.
  [619] = { offset = (Event26BScript & $FFFF) }
  ; Call the shared phase and audio reset when the event phase is in $01-$0F, then jump to $061C.
  [620] = { offset = (Event26CObserved & $FFFF) }
  ; Welcome To Matango Dialogue
  [621] = { offset = (Event026DWelcomeToMatangoDialogue & $FFFF) }
  ; Peaceful Matango Dialogue
  [622] = { offset = (Event026EPeacefulMatangoDialogue & $FFFF) }
  ; A resident identifies Fung Castle as King Truffle's home.
  [623] = { offset = (Event26FFungCastle & $FFFF) }
  ; Forest Danger Warning Dialogue
  [624] = { offset = (Event0270ForestDangerWarningDialogue & $FFFF) }
  ; Matango Greeting Dialogue
  [625] = { offset = (Event0271MatangoGreetingDialogue & $FFFF) }
  ; Gontma Farewell Dialogue
  [626] = { offset = (Event0272GontmaFarewellDialogue & $FFFF) }
  ; Not Leaving Yet Dialogue
  [627] = { offset = (Event0273NotLeavingYetDialogue & $FFFF) }
  ; A resident says they are not equipped to fight monsters.
  [628] = { offset = (Event274Observed & $FFFF) }
  ; A resident recommends seeking help from King Truffle.
  [629] = { offset = (Event275Observed & $FFFF) }
  ; King Truffle says he is counting on the party.
  [630] = { offset = (Event0276KingTruffleCountsOnParty & $FFFF) }
  ; Truffle Flammie Status Dialogue
  [631] = { offset = (Event0277TruffleFlammieStatusDialogue & $FFFF) }
  ; King Truffle explains Flammie's flight controls and points to the Lofty Mountains.
  [632] = { offset = (Event278Script & $FFFF) }
  ; King Truffle praises the party for caring for Flammie.
  [633] = { offset = (Event0279KingTruffleThanksFlammiesCaretakers & $FFFF) }
  [634] = { offset = (Event027AEnd & $FFFF) }
  [635] = { offset = (Event027BEnd & $FFFF) }
  ; Falling Rock Heard Dialogue
  [636] = { offset = (Event027CFallingRockHeardDialogue & $FFFF) }
  ; Change room, call event 07CD, test story byte 24 and conditionally increment it.
  [637] = { offset = (Event27DObserved & $FFFF) }
  ; Call event 0350, test story bytes 24 and 98, conditionally jump and call event 0799.
  [638] = { offset = (Event27EObserved & $FFFF) }
  ; Cannon Travel posts a temporary fuse shortage.
  [639] = { offset = (Event027FCannonTravelFuseShortage & $FFFF) }
  ; End if the shared event phase is $01. Otherwise submit song request $16 with parameters $18/$48.
  [640] = { offset = (Event280Observed & $FFFF) }
  ; Jump to event $0704 if RAM_MATANGO_ROUTE_STAGE is in $00-$04. Otherwise end.
  [641] = { offset = (Event281Observed & $FFFF) }
  ; Call the setup and Sword acquisition events, set Matango route stage to 5, and refresh the
  ; actors.
  [642] = { offset = (Event282Observed & $FFFF) }
  [643] = { offset = (Event0283End & $FFFF) }
  ; Jump to event $04E4 (Flammie Rescue Dialogue).
  [644] = { offset = (Event284Observed & $FFFF) }
  ; Jump to event $027D if RAM_MATANGO_ROUTE_STAGE is in $05-$0F. Otherwise end.
  [645] = { offset = (Event285Observed & $FFFF) }
  ; Test story byte 24 around a room change and optional call to event 07CD.
  [646] = { offset = (Event0286ChangeRoomAndTestStory24 & $FFFF) }
  ; Test story byte 24, conditionally jump, set bytes 24 and 0A, and call event 07CD.
  [647] = { offset = (Event287Observed & $FFFF) }
  ; Test story byte 28, conditionally jump, call event 07C2, and change room.
  [648] = { offset = (DesertEvent288Observed & $FFFF) }
  ; The exhausted party struggles through the desert and decides to find a town.
  [649] = { offset = (DesertEvent289DesertLanding & $FFFF) }
  ; The party, parched in the desert, spots help in the distance.
  [650] = { offset = (DesertEvent28ADesertExhaustion & $FFFF) }
  ; Desert travelers mistake the rescued party for Imperial spies before the commander intervenes.
  [651] = { offset = (DesertEvent28BSandshipPickupAndEnslavement & $FFFF) }
  ; The party spots a ship and decides to approach it.
  [652] = { offset = (DesertEvent28CShipSighted & $FFFF) }
  ; Wheres The Fire Dialogue
  [653] = { offset = (DesertEvent28DWheresTheFireDialogue & $FFFF) }
  ; A resident identifies the vessel as the Republic's secret sandship.
  [654] = { offset = (DesertEvent28ESecretSandship & $FFFF) }
  ; A resident explains that Admiral Meria commands the ship while his grandson Morie controls it.
  [655] = { offset = (DesertEvent28FMeriaAndMorie & $FFFF) }
  ; A resident warns that people rescued from the desert are enslaved.
  [656] = { offset = (DesertEvent290DesertSlaves & $FFFF) }
  ; Pirate Sergo recounts his past and explains why he stowed away on the sandship.
  [657] = { offset = (DesertEvent291SergoIntroducesHimself & $FFFF) }
  ; Sergo offers to help the party escape and sends them to the guards by the stairs.
  [658] = { offset = (DesertEvent292SergoEscapePlan & $FFFF) }
  ; Sergo's distraction lets the party pass the guard.
  [659] = { offset = (DesertEvent293FireDiversion & $FFFF) }
  ; Sergo says he enjoyed the encounter.
  [660] = { offset = (Event0294SergoEnjoyedEncounter & $FFFF) }
  ; A guard orders the party back to work while a worker jokes about life aboard ship.
  [661] = { offset = (DesertEvent295EngineRoomGuard & $FFFF) }
  ; The speaker complains of being too full after the meal.
  [662] = { offset = (DesertEvent296SpriteHasEaten & $FFFF) }
  ; A guard orders the party to show someone out.
  [663] = { offset = (DesertEvent297EscortSpriteOut & $FFFF) }
  ; Call event $0299 with End as the continuation.
  [664] = { offset = (DesertEvent298Observed & $FFFF) }
  ; A worker complains that a passenger ate all the ship's food.
  [665] = { offset = (DesertEvent299FoodConsumed & $FFFF) }
  ; Commander Morie Orders Dialogue
  [666] = { offset = (DesertEvent29ACommanderMorieOrdersDialogue & $FFFF) }
  ; The guards panic because rats have eaten the ship's food; the party offers help.
  [667] = { offset = (DesertEvent29BRatsFoodAlarm & $FFFF) }
  ; Morie demands a massage, prompting an argument with Admiral Meria and a servant.
  [668] = { offset = (DesertEvent29CMorieConfrontationAndEmpireAlarm & $FFFF) }
  ; Call event $07CE with End as the continuation.
  [669] = { offset = (DesertEvent29DObserved & $FFFF) }
  ; Geshtar reveals he expected the party and challenges them to a game.
  [670] = { offset = (DesertEvent29EGeshtarChallenge & $FFFF) }
  ; A combatant orders the party to surrender.
  [671] = { offset = (DesertEvent29FSurrender & $FFFF) }
  ; The party rejects the demand with a defiant reply.
  [672] = { offset = (DesertEvent2A0Resistance & $FFFF) }
  ; Call events 0504 and 07CA, set the low nibble of story byte 28 to 0C, and change room.
  [673] = { offset = (DesertEvent2A1Observed & $FFFF) }
  ; Morie mourns his damaged ship and Meria rebukes him.
  [674] = { offset = (DesertEvent2A2MorieLamentsShip & $FFFF) }
  ; Meria apologizes for Morie's conduct and praises the party's courage.
  [675] = { offset = (DesertEvent2A3MeriaApologizes & $FFFF) }
  ; Sergo offers to help if work comes up.
  [676] = { offset = (DesertEvent2A4SergoOffersWork & $FFFF) }
  ; Call event $02A9 with End as the continuation.
  [677] = { offset = (DesertEvent2A5Observed & $FFFF) }
  ; A crew member hopes the Admiral can become the knight he once was.
  [678] = { offset = (DesertEvent2A6AdmiralRenewed & $FFFF) }
  ; A rescue worker asks whether the party is leaving and offers a choice.
  [679] = { offset = (DesertEvent2A7RescueDepartureChoice & $FFFF) }
  ; Set the low nibble of story byte 28 to 0E, call event 02A9, and change room.
  [680] = { offset = (DesertEvent2A8Observed & $FFFF) }
  ; A traveler gives directions from Kakkara to the Fire Palace.
  [681] = { offset = (DesertEvent2A9KakkaraDirections & $FFFF) }
  ; Shipboard prompt asking whether to make a log entry.
  [682] = { offset = (DesertEvent2AARescueSaveChoice & $FFFF) }
  ; Call event $07CA with End as the continuation.
  [683] = { offset = (DesertEvent2ABObserved & $FFFF) }
  ; A shipboard authority orders the party to work.
  [684] = { offset = (DesertEvent2ACWorkOrder & $FFFF) }
  ; A resident thanks the party for returning the Mana Seed.
  [685] = { offset = (Event2ADKakkaraSeedThanks & $FFFF) }
  ; Amar mistakes a Faerie Walnut request, then recognizes the party wants the Mana Seed returned
  ; and warns about monsters.
  [686] = { offset = (Event2AEAmarFaerieWalnut & $FFFF) }
  ; A traveler says Cannon Travel now has a route to the Empire.
  [687] = { offset = (Event2AFScript & $FFFF) }
  ; King Amar explains the water shortage and that the Fire Palace's Mana Seed was stolen.
  [688] = { offset = (DesertEvent2B0KingAmarWaterAndSeed & $FFFF) }
  ; King Amar thanks the party for the Fire Seed but says the water has not returned.
  [689] = { offset = (Event02B1KingAmarReportsWaterStillMissing & $FFFF) }
  ; King Amar celebrates the returned water and rewards the party with the Moogle Belt.
  [690] = { offset = (Event2B2Script & $FFFF) }
  ; King Amar explains that Mana from the seed supplies the town's water.
  [691] = { offset = (Event2B3Script & $FFFF) }
  ; A resident reports that Salamando and the Fire Seed are missing.
  [692] = { offset = (DesertEvent2B4SalamandoAndSeedMissing & $FFFF) }
  ; Kakkara welcome dialogue.
  [693] = { offset = (DesertEvent2B5KakkaraWelcome & $FFFF) }
  ; A Kakkara resident reports that the wells have run dry.
  [694] = { offset = (DesertEvent2B6DryWells & $FFFF) }
  ; A resident plans to leave Kakkara for a warmer town in the Ice Country.
  [695] = { offset = (DesertEvent2B7IceCountryRumor & $FFFF) }
  ; A thirsty resident asks for water.
  [696] = { offset = (DesertEvent2B8Thirst & $FFFF) }
  ; A resident reports that Salamando has disappeared from the Fire Palace.
  [697] = { offset = (DesertEvent2B9SalamandoMissing & $FFFF) }
  ; A resident recognizes that the water has returned.
  [698] = { offset = (Event2BAScript & $FFFF) }
  ; A resident says they cannot drink another drop.
  [699] = { offset = (Event2BBScript & $FFFF) }
  ; Watts complains about the Kakkara heat.
  [700] = { offset = (DesertEvent2BCWattsDesertHeat & $FFFF) }
  ; A resident welcomes a friend through their friendship with the party.
  [701] = { offset = (Event2BDScript & $FFFF) }
  ; A resident says the Mana Seed has not restored the water and Kakkara needs a Sea Hare's tail.
  [702] = { offset = (Event2BEScript & $FFFF) }
  ; A resident calls for King Amar on seeing the change.
  [703] = { offset = (Event2BFScript & $FFFF) }
  ; Karon's Ferry presents its sign and a closed-for-lunch notice.
  [704] = { offset = (Event02C0KaronFerryLunchNotice & $FFFF) }
  ; Karon warns that the ferry is unsteady and says he will wait.
  [705] = { offset = (Event2C1Observed & $FFFF) }
  ; Karon says goodbye and invites the party to return.
  [706] = { offset = (Event2C2Observed & $FFFF) }
  ; Karon welcomes passengers and warns them not to get lost in the Moon Palace.
  [707] = { offset = (Event2C3KaronFerryFirstTrip & $FFFF) }
  ; Call event 0354, test story byte 9C, and conditionally jump to event 02C5.
  [708] = { offset = (Event02C4CheckStory9CAfterOrbTest & $FFFF) }
  ; Increment the low nibble of story byte 3B, change room, and jump to event 063A.
  [709] = { offset = (Event02C5AdvanceStory3BAndChangeRoom & $FFFF) }
  ; Test story byte 3B for two conditional room changes, then jump to event 063A.
  [710] = { offset = (Event02C6SelectRoomChangesByStory3B & $FFFF) }
  ; Test story byte 3B for two alternate conditional room changes, then jump to event 063A.
  [711] = { offset = (Event02C7SelectAlternateRoomChangesByStory3B & $FFFF) }
  ; Call event 0353, test story byte 9B, call event 0351, and test byte 99 for conditional jumps.
  [712] = { offset = (Event2C8FirePalaceFlameOrb & $FFFF) }
  ; The party reports putting out the fire.
  [713] = { offset = (Event2C9Script & $FFFF) }
  ; Call event 0507, set the low nibble of story byte 2C to 3, reload map pieces and test byte 26
  ; before the event jump.
  [714] = { offset = (Event2CAMinotaurVictory & $FFFF) }
  [715] = { offset = (Event02CBEnd & $FFFF) }
  ; A resident says Freeze magic cannot extinguish the flames.
  [716] = { offset = (Event02CCFreezeCannotExtinguishFlames & $FFFF) }
  ; The party spots the seed on the stage and raises the sword to restore it.
  [717] = { offset = (Event2CDFireSeedSwordPrompt & $FFFF) }
  ; A character reports that the Mana Seed has been stolen.
  [718] = { offset = (Event02CEReportStolenManaSeed & $FFFF) }
  ; A character reports that the King is unconscious.
  [719] = { offset = (Event02CFReportUnconsciousKing & $FFFF) }
  ; Call event $07C4 with a continuation to load map exit $366.
  [720] = { offset = (Event02D0Call07C4ThenLoadExit366 & $FFFF) }
  ; The King awakens confused after a servant urges him to come around.
  [721] = { offset = (Event2D1TasnicaSpyDefeated & $FFFF) }
  ; Jema warns that an Imperial spy is after the King.
  [722] = { offset = (Event2D2TasnicaSpyWarning & $FFFF) }
  ; A guard says he is watching the King.
  [723] = { offset = (Event02D3GuardWatchesKing & $FFFF) }
  ; The spy impersonates the King, orders the party arrested, and reveals the deception.
  [724] = { offset = (Event2D4TasnicaConfrontSpy & $FFFF) }
  ; The King says he doubted the young sword wielder but now believes in them.
  [725] = { offset = (Event2D5Observed & $FFFF) }
  ; Jema says the party must learn courage and leaves to fight the Empire.
  [726] = { offset = (Event2D6TasnicaJochLead & $FFFF) }
  ; A resident says Jema is studying Mana's power.
  [727] = { offset = (Event02D7JemaStudiesManaPower & $FFFF) }
  ; A resident senses something evil about the Dark Stalker.
  [728] = { offset = (Event2D8Observed & $FFFF) }
  ; A resident says the Republic and Pandora are allies.
  [729] = { offset = (Event2D9Observed & $FFFF) }
  ; A resident says the kingdom's navy has dwindled to one sandship.
  [730] = { offset = (Event2DAObserved & $FFFF) }
  ; A resident praises Meria's growing reputation.
  [731] = { offset = (Event2DBObserved & $FFFF) }
  ; A resident recounts Jema and Serin's friendship and Jema's retirement after Serin died.
  [732] = { offset = (Event2DCObserved & $FFFF) }
  ; A guard vows to keep Imperial spies out.
  [733] = { offset = (Event2DDObserved & $FFFF) }
  ; Medicine Dialogue
  [734] = { offset = (Event02DEMedicineDialogue & $FFFF) }
  ; A guard asks where the spy went.
  [735] = { offset = (Event2DFObserved & $FFFF) }
  ; Tasnica Castle identification.
  [736] = { offset = (Event2E0Observed & $FFFF) }
  ; A resident declares that Tasnica will defeat the Empire.
  [737] = { offset = (Event2E1Observed & $FFFF) }
  ; A resident says Serin taught the people to live in the castle after they moved there fifteen
  ; years ago.
  [738] = { offset = (Event2E2Observed & $FFFF) }
  ; A resident says Mana is growing weak.
  [739] = { offset = (Event2E3Observed & $FFFF) }
  ; A resident praises Jema as the realm's finest warrior and recalls Serin as his equal.
  [740] = { offset = (Event2E4Observed & $FFFF) }
  ; A resident wonders what the Emperor is planning.
  [741] = { offset = (Event2E5Observed & $FFFF) }
  ; A resident warns that the Emperor is targeting the King.
  [742] = { offset = (Event2E6Observed & $FFFF) }
  ; A resident says war is imminent.
  [743] = { offset = (Event2E7Observed & $FFFF) }
  ; A resident explains that Mana Seeds seal the sunken continent the Empire wants to raise.
  [744] = { offset = (Event2E8Observed & $FFFF) }
  ; A resident vows that the Empire will not take the castle.
  [745] = { offset = (Event2E9Observed & $FFFF) }
  ; A resident compares the castle to a large town.
  [746] = { offset = (Event2EAObserved & $FFFF) }
  ; A resident thinks they recognize the party.
  [747] = { offset = (Event2EBObserved & $FFFF) }
  ; A resident greets the party as the King's rescuer.
  [748] = { offset = (Event2ECObserved & $FFFF) }
  ; A resident hails the party as the Mana Knight.
  [749] = { offset = (Event2EDObserved & $FFFF) }
  ; A girl and the sprite tease each other about who is tiny.
  [750] = { offset = (Event2EEObserved & $FFFF) }
  ; A resident explains that the party is in the castle's heart.
  [751] = { offset = (Event2EFObserved & $FFFF) }
  ; A resident asks how the party got there.
  [752] = { offset = (Event2F0Script & $FFFF) }
  ; A resident greets the party.
  [753] = { offset = (Event2F1Script & $FFFF) }
  ; A resident screams in surprise.
  [754] = { offset = (Event2F2Script & $FFFF) }
  ; A resident says the island is a turtle shell.
  [755] = { offset = (Event2F3Script & $FFFF) }
  ; A resident complains that nothing ever happens.
  [756] = { offset = (Event2F4Script & $FFFF) }
  ; An escapee explains that they fled the Empire because the Emperor has gone mad.
  [757] = { offset = (Event2F5Script & $FFFF) }
  ; A resident says they would rather be poor than die.
  [758] = { offset = (Event2F6Script & $FFFF) }
  ; A young couple announces that they are married.
  [759] = { offset = (Event2F7Script & $FFFF) }
  ; A resident says love matters more than age and adults do not understand.
  [760] = { offset = (Event2F8Script & $FFFF) }
  ; A resident gives the party a Sea Hare's tail and says they will keep one for themselves.
  [761] = { offset = (Event2F9Script & $FFFF) }
  ; If story byte $7ECF6F is within $00-$02, jump to event $0711. Otherwise jump to event $070E.
  [762] = { offset = (Event2FAScript & $FFFF) }
  ; Load map exit $276 and open the unfinished diary if story byte $7ECF6F equals $02.
  [763] = { offset = (Event2FBScript & $FFFF) }
  ; Unfinished Diary Dialogue
  [764] = { offset = (Event02FCUnfinishedDiaryDialogue & $FFFF) }
  ; Jema congratulates the King and party after the spy is defeated.
  [765] = { offset = (Event2FDObserved & $FFFF) }
  ; A visitor discusses the ancient planetarium and hints that a crystal orb is hidden there.
  [766] = { offset = (Event02FEAncientPlanetariumOrbRumor & $FFFF) }
  [767] = { offset = (Event02FFEnd & $FFFF) }
  ; Test story byte 10 around calls to events 00D2 and 00D4, clear byte FA, and jump to event 0310.
  [768] = { offset = (Script0300PotosFinalExit & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $1, then jump to event $0312.
  [769] = { offset = (CastleEvent0301Observed & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $2, then jump to event $0310.
  [770] = { offset = (ShopEvent0302_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $3, then jump to event $0310.
  [771] = { offset = (ShopEvent0303_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $4, then jump to event $0310.
  [772] = { offset = (ShopEvent0304_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $5, then jump to event $0310.
  [773] = { offset = (Event305Observed & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $6, then jump to event $0312.
  [774] = { offset = (ShopEvent0306_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $7, then jump to event $0310.
  [775] = { offset = (Event307Observed & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $8, then jump to event $0310.
  [776] = { offset = (Script0308Event & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $9, then jump to event $0310.
  [777] = { offset = (DesertEvent309Observed & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $A, then jump to event $0310.
  [778] = { offset = (ShopEvent030A_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $B, then jump to event $0310.
  [779] = { offset = (Event30BScript & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $C, then jump to event $0310.
  [780] = { offset = (Event30CScript & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $D, then jump to event $0310.
  [781] = { offset = (ShopEvent030D_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $E, then jump to event $0310.
  [782] = { offset = (ShopEvent030E_SetVariant & $FFFF) }
  ; Set the low nibble of RAM_SHOP_ID to $F, then jump to event $0312.
  [783] = { offset = (ShopEvent030F_SetVariant & $FFFF) }
  ; A shopkeeper asks what the party would like to buy or sell.
  [784] = { offset = (Script0310PotosFinalExit & $FFFF) }
  ; Farewell dialogue after the shop interaction.
  [785] = { offset = (Script0311PotosFinalExit & $FFFF) }
  ; Select the Buy inventory using shop ID $00-$0F, then return to the Buy or Sell prompt.
  [786] = { offset = (Script0312PotosFinalExit & $FFFF) }
  ; Open the Sell ring and then return to the Buy or Sell prompt.
  [787] = { offset = (Event313Observed & $FFFF) }
  ; Merchant follow-up Buy or Sell prompt.
  [788] = { offset = (Script0314PotosFinalExit & $FFFF) }
  ; Prepare the modal and live money windows, open the Sell ring, then return to the Buy or Sell
  ; prompt.
  [789] = { offset = (Event0315OpenSellRingThenBuyOrSellPrompt & $FFFF) }
  [790] = { offset = (Event0316End & $FFFF) }
  [791] = { offset = (Event0317End & $FFFF) }
  ; Neko offers mountain-climbing supplies and a save service.
  [792] = { offset = (Event318Script & $FFFF) }
  ; Neko greets the party, wishes them luck, and offers shop services.
  [793] = { offset = (Event319NekoFarewellShopDialogue & $FFFF) }
  [794] = { offset = (Event031AEnd & $FFFF) }
  [795] = { offset = (Event031BEnd & $FFFF) }
  [796] = { offset = (Event031CEnd & $FFFF) }
  [797] = { offset = (Event031DEnd & $FFFF) }
  [798] = { offset = (Event031EEnd & $FFFF) }
  [799] = { offset = (Event031FEnd & $FFFF) }
  ; 5 GP inn price text.
  [800] = { offset = (Script0320PotosBanishment & $FFFF) }
  ; 10 GP inn price text.
  [801] = { offset = (Event0321InnPriceTenGp & $FFFF) }
  ; 15 GP inn price text.
  [802] = { offset = (Script0322DwarfInnWatts & $FFFF) }
  ; 30 GP inn price text.
  [803] = { offset = (Event0323InnPriceThirtyGp & $FFFF) }
  ; 50 GP inn price text.
  [804] = { offset = (Script0324Event & $FFFF) }
  ; 100 GP inn price text.
  [805] = { offset = (Event325Script & $FFFF) }
  ; 120 GP inn price text.
  [806] = { offset = (Event326Script & $FFFF) }
  ; 150 GP inn price text.
  [807] = { offset = (Event0327InnPriceHundredFiftyGp & $FFFF) }
  ; 200 GP inn price text.
  [808] = { offset = (Event328Observed & $FFFF) }
  [809] = { offset = (Event0329End & $FFFF) }
  [810] = { offset = (Event032AEnd & $FFFF) }
  [811] = { offset = (Event032BEnd & $FFFF) }
  [812] = { offset = (Event032CEnd & $FFFF) }
  [813] = { offset = (Event032DEnd & $FFFF) }
  [814] = { offset = (Event032EEnd & $FFFF) }
  [815] = { offset = (Event032FEnd & $FFFF) }
  ; Inn prompt opening before the room price.
  [816] = { offset = (Script0330DwarfInnWatts & $FFFF) }
  ; Inn prompt price suffix and confirmation choices.
  [817] = { offset = (Script0331DwarfInnWatts & $FFFF) }
  ; Snapshot party death states, select an inn payment tier, and branch on the payment result.
  [818] = { offset = (InnDispatch0332 & $FFFF) }
  ; Set the sprite moving east for 12 ticks, then return.
  [819] = { offset = (InnSpriteWakeHelper0333 & $FFFF) }
  ; Snapshot the boy's death status for the inn sequence.
  [820] = { offset = (InnDeathSnapshotHelpers0334 & $FFFF) }
  ; Snapshot the Girl's death status for the inn sequence.
  [821] = { offset = (Event0335SnapshotGirlDeathForInn & $FFFF) }
  ; Snapshot the Sprite's death status for the inn sequence.
  [822] = { offset = (Event0336SnapshotSpriteDeathForInn & $FFFF) }
  ; A shopkeeper says the party does not have enough money.
  [823] = { offset = (Script0337SpriteWatts & $FFFF) }
  ; Set the boy moving west for 12 ticks, then return.
  [824] = { offset = (InnBedActorHelpers0338 & $FFFF) }
  ; Set the girl moving west for 12 ticks, then return.
  [825] = { offset = (Event0339MoveGirlWest & $FFFF) }
  ; Set the sprite moving west for 12 ticks, then return.
  [826] = { offset = (Event033AMoveSpriteWest & $FFFF) }
  ; Assign action $A3 to the boy and return.
  [827] = { offset = (Event033BBoyActionA3 & $FFFF) }
  ; Assign action $A3 to the girl and return.
  [828] = { offset = (Event033CGirlActionA3 & $FFFF) }
  ; Assign action $A3 to the sprite and return.
  [829] = { offset = (Event033DSpriteActionA3 & $FFFF) }
  ; Set the boy moving east for 12 ticks, then return.
  [830] = { offset = (Event033EMoveBoyEast & $FFFF) }
  ; Set the girl moving east for 12 ticks, then return.
  [831] = { offset = (Event033FMoveGirlEast & $FFFF) }
  ; Request a 5 GP debit, then return.
  [832] = { offset = (InnPaymentHelpers0340 & $FFFF) }
  ; Request a 10 GP debit, then return.
  [833] = { offset = (Event0341Debit10Gp & $FFFF) }
  ; Request a 15 GP debit, then return.
  [834] = { offset = (Event0342Debit15Gp & $FFFF) }
  ; Request a 30 GP debit, then return.
  [835] = { offset = (Event0343Debit30Gp & $FFFF) }
  ; Request a 50 GP debit, then return.
  [836] = { offset = (Event0344Debit50Gp & $FFFF) }
  ; Request a 100 GP debit, then return.
  [837] = { offset = (Event0345Debit100Gp & $FFFF) }
  ; Request a 120 GP debit, then return.
  [838] = { offset = (Event0346Debit120Gp & $FFFF) }
  ; Request a 150 GP debit, then return.
  [839] = { offset = (Event0347Debit150Gp & $FFFF) }
  ; Request a 200 GP debit, then return.
  [840] = { offset = (Event0348Debit200Gp & $FFFF) }
  [841] = { offset = (Event0349End & $FFFF) }
  [842] = { offset = (Event034AEnd & $FFFF) }
  [843] = { offset = (Event034BEnd & $FFFF) }
  [844] = { offset = (Event034CEnd & $FFFF) }
  [845] = { offset = (Event034DEnd & $FFFF) }
  [846] = { offset = (Event034EEnd & $FFFF) }
  [847] = { offset = (Event034FEnd & $FFFF) }
  ; Crystal Orb helper for Gnome. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [848] = { offset = (Event350Observed & $FFFF) }
  ; Crystal Orb helper for Undine. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [849] = { offset = (Event351Observed & $FFFF) }
  ; Crystal Orb helper for Sylphid. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [850] = { offset = (Event352CrystalOrbSylphidSpell & $FFFF) }
  ; Crystal Orb helper for Salamando. Test stored spell IDs, update the result stage, or route to
  ; the elemental hint.
  [851] = { offset = (Event353Script & $FFFF) }
  ; Crystal Orb helper for Lumina. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [852] = { offset = (Event0354TestLuminaCrystalOrbSpell & $FFFF) }
  ; Crystal Orb helper for Shade. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [853] = { offset = (Event0355TestShadeCrystalOrbSpell & $FFFF) }
  ; Crystal Orb helper for Luna. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [854] = { offset = (Event0356TestLunaCrystalOrbSpell & $FFFF) }
  ; Crystal Orb helper for Dryad. Test stored spell IDs, update the result stage, or route to the
  ; elemental hint.
  [855] = { offset = (Event0357TestDryadCrystalOrbSpell & $FFFF) }
  ; Insert Gnome's name into the elemental hint.
  [856] = { offset = (Event0358InsertGnomeNameInHint & $FFFF) }
  ; Insert Undine's name into the elemental hint.
  [857] = { offset = (Event359Script & $FFFF) }
  ; Insert Sylphid's name into the elemental hint.
  [858] = { offset = (Event35ARevealSylphidWeakness & $FFFF) }
  ; Insert Salamando's name into the elemental hint.
  [859] = { offset = (Event35BScript & $FFFF) }
  ; Insert Lumina's name into the elemental hint.
  [860] = { offset = (Event35CObserved & $FFFF) }
  ; Insert Shade's name into the elemental hint.
  [861] = { offset = (Event035DInsertShadeNameInHint & $FFFF) }
  ; Insert Luna's name into the elemental hint.
  [862] = { offset = (Event035EInsertLunaNameInHint & $FFFF) }
  ; Insert Dryad's name into the elemental hint.
  [863] = { offset = (Event035FInsertDryadNameInHint & $FFFF) }
  ; Elemental hint suffix confirming that the named magic will work.
  [864] = { offset = (Event360Observed & $FFFF) }
  [865] = { offset = (Event0361End & $FFFF) }
  [866] = { offset = (Event0362End & $FFFF) }
  ; The Elder warns the party that leaving now means they cannot return and directs them to find the
  ; Magic Rope.
  [867] = { offset = (Event0363ElderWarnsPartyToFindMagicRope & $FFFF) }
  ; The Elder reports that Jema left with Pandoran soldiers.
  [868] = { offset = (Event364ElderReportsJemaDeparture & $FFFF) }
  ; Jema reports that thieves are below and sends the party to investigate while he handles the
  ; palace.
  [869] = { offset = (Event0365JemaSendsPartyAfterThieves & $FFFF) }
  ; The Elder wonders what could have made the enormous hole.
  [870] = { offset = (Event366ElderInspectsHole & $FFFF) }
  ; The Elder welcomes the party back and remarks that they seem older.
  [871] = { offset = (Event367ElderWelcomesPartyBack & $FFFF) }
  ; Test story bytes D7 and 1B around a room change and conditional event jumps.
  [872] = { offset = (Event368Observed & $FFFF) }
  ; Jump to event $036F if RAM_WATER_SEED_RECOVERY_STAGE is $01. Otherwise end.
  [873] = { offset = (Event369Observed & $FFFF) }
  ; The defeated boss drops the Mana Seed; the party plans to return it to the Water Palace.
  [874] = { offset = (Event36ARecoverWaterSeedAndReturn & $FFFF) }
  ; Change room, test story byte 1B and conditionally jump to event 036D.
  [875] = { offset = (Event36BObserved & $FFFF) }
  ; Change to an alternate room, test story byte 1B and conditionally jump to event 036D.
  [876] = { offset = (Event036CChangeRoomAndTestStory1B & $FFFF) }
  ; The boss urges the boys to collect the party, then loses control as their energy surges.
  [877] = { offset = (Event36DScorpionArmyKilroyMalfunction & $FFFF) }
  ; Test story byte 1B and conditionally change room.
  [878] = { offset = (Event036EChooseRoomChangeByStory1B & $FFFF) }
  ; The Scorpion army admits stealing the Water Seed and threatens to keep the party from leaving.
  [879] = { offset = (Event36FScorpionArmyIntroducesKilroy & $FFFF) }
  ; Todo Village introduction.
  [880] = { offset = (Script0370Event & $FFFF) }
  ; A resident says a paradise is hidden in the Crystal Forest.
  [881] = { offset = (Script0371Event & $FFFF) }
  ; A resident complains of being hungry.
  [882] = { offset = (Script0372Event & $FFFF) }
  ; A resident mentions a strange old man in the Ice Forest.
  [883] = { offset = (Script0373Event & $FFFF) }
  ; A resident notices the weather becoming unbearably warm.
  [884] = { offset = (Script0374Event & $FFFF) }
  ; Watts complains about the cold and asks about weapon upgrades.
  [885] = { offset = (Script0375Event & $FFFF) }
  ; The blacksmith asks about an unfamiliar person.
  [886] = { offset = (Script0376Event & $FFFF) }
  [887] = { offset = (Event0377End & $FFFF) }
  ; Watts says the town smells like war and asks whether the party found weapon orbs.
  [888] = { offset = (Event378Script & $FFFF) }
  [889] = { offset = (Event0379End & $FFFF) }
  [890] = { offset = (Event037AEnd & $FFFF) }
  [891] = { offset = (Event037BEnd & $FFFF) }
  ; Rudolph reports that his master has been taken by a monster in the Ice Palace.
  [892] = { offset = (Script037CEvent & $FFFF) }
  ; Rudolph thanks the party for rescuing his master.
  [893] = { offset = (Event37DRudolphAfterSantaRescue & $FFFF) }
  ; Santa promises to make children happy again.
  [894] = { offset = (Event37ESantaAfterRescue & $FFFF) }
  ; Load map exit $14D with a continuation to jump to event $0704.
  [895] = { offset = (Script037FEvent & $FFFF) }
  ; Test story bytes 26 and 27 for conditional event jumps, then issue room and event transfers.
  [896] = { offset = (Script0380Event & $FFFF) }
  ; Call event 0505, set the low nibble of story byte 26 to 2, then issue room and event transfers.
  [897] = { offset = (Script0381Event & $FFFF) }
  ; Test story byte 27, conditionally jump, then issue room and event transfers.
  [898] = { offset = (Event0382RouteRoomAndEventByStory27 & $FFFF) }
  ; Load map exit $145 with a continuation to jump to event $0724.
  [899] = { offset = (Event0383LoadExit145ThenJump0724 & $FFFF) }
  ; A resident explains how to use the stove and asks the party to relight it when it cools.
  [900] = { offset = (Script0384Event & $FFFF) }
  ; Resort greeting that compares the climate to the tropics.
  [901] = { offset = (Script0385Event & $FFFF) }
  ; A resident says the resort is going to be beautiful.
  [902] = { offset = (Script0386Event & $FFFF) }
  ; A resident says the resort attracts wealth and impresses kings.
  [903] = { offset = (Script0387Event & $FFFF) }
  ; A resident declares that money is better than Mana.
  [904] = { offset = (Script0388Event & $FFFF) }
  ; A resident marvels that the resort stays hot while it snows outside.
  [905] = { offset = (Script0389Event & $FFFF) }
  [906] = { offset = (Event038AEnd & $FFFF) }
  ; Load map exit $15F with a continuation to jump to event $0724.
  [907] = { offset = (Event038BLoadExit15FThenJump0724 & $FFFF) }
  ; A resident hears something and asks whether to open it.
  [908] = { offset = (Script038CEvent & $FFFF) }
  ; The boss blames the party for ruining the scheme; boys report a strange old man took Salamando.
  [909] = { offset = (Script038DEvent & $FFFF) }
  ; A worker says the residents are treated like slaves and warns the party to watch the stove.
  [910] = { offset = (Script038EEvent & $FFFF) }
  ; A resident boasts that the resort is popular.
  [911] = { offset = (Script038FEvent & $FFFF) }
  ; A resident says they moved from Gold City.
  [912] = { offset = (Script0390Event & $FFFF) }
  ; A resident says it is fashionable to own a second house at the resort.
  [913] = { offset = (Script0391Event & $FFFF) }
  ; A resident praises the resort.
  [914] = { offset = (Script0392Event & $FFFF) }
  ; A resident credits his wife with finding the resort.
  [915] = { offset = (Script0393Event & $FFFF) }
  [916] = { offset = (Event0394End & $FFFF) }
  [917] = { offset = (Event0395End & $FFFF) }
  ; Mara wishes the party luck.
  [918] = { offset = (Event0396MaraWishesPartyLuck & $FFFF) }
  ; Mara reveals her husband was caught with the Gold Tower Key, gives it to the party, and vows
  ; revenge.
  [919] = { offset = (Event397MaraGivesGoldTowerKey & $FFFF) }
  ; Hold party control, move actor 80, wait, increment the low nibble of story byte 30, and refresh
  ; room actors.
  [920] = { offset = (Event398MaraFirstEncounter & $FFFF) }
  ; Mara reveals she is a Tasnican spy, gives the sewer route and password 634, and continues her
  ; husband's work.
  [921] = { offset = (Event399MaraPassword634 & $FFFF) }
  ; Southtown introduction.
  [922] = { offset = (Event39ASouthtownWelcome & $FFFF) }
  ; A resident compares the sizes of Southtown and Northtown.
  [923] = { offset = (Event39BScript & $FFFF) }
  ; A resident comments on Mara, who lives nearby.
  [924] = { offset = (Event39CScript & $FFFF) }
  [925] = { offset = (Event039DEnd & $FFFF) }
  ; A resident mentions the small box Mara always carries.
  [926] = { offset = (Event39EScript & $FFFF) }
  ; A resident says the Emperor prepares for peace by building a monster force for war.
  [927] = { offset = (Event39FScript & $FFFF) }
  [928] = { offset = (Event03A0End & $FFFF) }
  ; A guard forbids loitering.
  [929] = { offset = (Event3A1Script & $FFFF) }
  ; Move actor 80, wait, loop action 81, wait for timer 20, increment the low nibble of story byte
  ; 31, and refresh actors.
  [930] = { offset = (Event3A2SewerGuardFirstMeeting & $FFFF) }
  ; If RAM_SOUTHTOWN_MARA_STAGE is within $02-$0F, jump to event $03A4. Otherwise jump to event
  ; $05B1.
  [931] = { offset = (Event3A3SewerGuardPasswordAdmission & $FFFF) }
  ; A guard prompts the party to enter the secret number.
  [932] = { offset = (Event3A4SewerPasswordPrompt & $FFFF) }
  ; A resident warns the party to keep password 634 quiet.
  [933] = { offset = (Event03A5KeepSewerPasswordSecret & $FFFF) }
  ; Sewer password response giving all three digits.
  [934] = { offset = (Event03A6RevealSewerPassword & $FFFF) }
  ; A guard recognizes the password and lets the party in.
  [935] = { offset = (Event3A7SewerGuardOpensPassage & $FFFF) }
  ; Clear the low nibble of story byte 0A and call events 07CE and 078D.
  [936] = { offset = (Event3A8SewerEntry & $FFFF) }
  ; Call event 07C3, test story byte 32 and conditionally jump to event 03AA.
  [937] = { offset = (Event3A9Script & $FFFF) }
  ; Krissie questions the party, then welcomes them to the Resistance after learning Jema sent them.
  [938] = { offset = (Event3AAScript & $FFFF) }
  [939] = { offset = (Event03ABEnd & $FFFF) }
  ; A resident recalls the Empire's past war with the Republic.
  [940] = { offset = (Event3ACScript & $FFFF) }
  ; A resident lists the Empire's main territories.
  [941] = { offset = (Event3ADScript & $FFFF) }
  ; Northtown introduction identifying it as the Empire's capital.
  [942] = { offset = (Event3AEScript & $FFFF) }
  ; A child says Phanna gave them candy and they can get more at the ruins.
  [943] = { offset = (Event3AFScript & $FFFF) }
  ; A frightened child calls for their mother.
  [944] = { offset = (Event3B0Script & $FFFF) }
  ; A man asks where his wife is and says she has been acting strangely.
  [945] = { offset = (Event3B1Script & $FFFF) }
  ; Silent dialogue response.
  [946] = { offset = (Event3B2Script & $FFFF) }
  ; A guard admits anyone who has business at the castle.
  [947] = { offset = (Event3B3Script & $FFFF) }
  ; A soldier says the Empire will find the Resistance base.
  [948] = { offset = (Event3B4Script & $FFFF) }
  ; A resident says something is hidden under the coral to the south.
  [949] = { offset = (Event3B5Script & $FFFF) }
  ; A resident urges the party to keep hoping.
  [950] = { offset = (Event3B6Script & $FFFF) }
  ; A resident welcomes the party to make themselves at home.
  [951] = { offset = (Event3B7Script & $FFFF) }
  ; A woman says she must dress for the castle party.
  [952] = { offset = (Event3B8Script & $FFFF) }
  ; A resident says their sister is imagining the castle parties.
  [953] = { offset = (Event3B9Script & $FFFF) }
  ; A resident fears for their family as the Emperor expands his war.
  [954] = { offset = (Event3BAScript & $FFFF) }
  ; A resident mentions their large family.
  [955] = { offset = (Event3BBScript & $FFFF) }
  ; A child asks whether dinner is ready.
  [956] = { offset = (Event3BCScript & $FFFF) }
  ; A doctor says Phanna's vital signs are abnormal but reassures the party she will recover.
  [957] = { offset = (Event03BDDoctorAssessesPhanna & $FFFF) }
  [958] = { offset = (Event03BEEnd & $FFFF) }
  [959] = { offset = (Event03BFEnd & $FFFF) }
  ; White Dragon Rumor Confirmed Dialogue
  [960] = { offset = (Event03C0WhiteDragonRumorConfirmedDialogue & $FFFF) }
  ; A resident compares the creature with larger ones.
  [961] = { offset = (Event03C1ResidentComparesCreatureSizes & $FFFF) }
  ; Krissie wishes the party luck.
  [962] = { offset = (Event3C2Script & $FFFF) }
  ; A girl says Krissie leads the Resistance.
  [963] = { offset = (Event3C3Script & $FFFF) }
  ; A member explains that Krissie kept the Resistance together after her father was caught.
  [964] = { offset = (Event3C4Script & $FFFF) }
  ; A resident dates the start of the trouble to fifteen years ago.
  [965] = { offset = (Event3C5Script & $FFFF) }
  ; A resident says Krissie had to grow up too quickly.
  [966] = { offset = (Event3C6Script & $FFFF) }
  ; Dialogue urging the party to get moving.
  [967] = { offset = (Event3C7Script & $FFFF) }
  ; A member names the Emperor's four bodyguards.
  [968] = { offset = (Event3C8Script & $FFFF) }
  ; A resident comments on the activity at the nearby ruins.
  [969] = { offset = (Event3C9Script & $FFFF) }
  ; A child talks about playing war.
  [970] = { offset = (Event3CAScript & $FFFF) }
  ; A member warns that Imperial troops are searching for the Resistance.
  [971] = { offset = (Event3CBScript & $FFFF) }
  ; A member says the Resistance base is well disguised.
  [972] = { offset = (Event3CCScript & $FFFF) }
  ; A member says they have heard Krissie crying at night.
  [973] = { offset = (Event3CDScript & $FFFF) }
  ; Krissie says the Resistance will keep fighting until the Emperor makes peace and reassures the
  ; party about Phanna.
  [974] = { offset = (Event03CEKrissieExplainsResistanceAndPhanna & $FFFF) }
  ; Phanna's silent recovery dialogue.
  [975] = { offset = (Event03CFPhannaSilentRecovery & $FFFF) }
  ; A resident points toward a cave and warns that monsters guard the Palace of Darkness.
  [976] = { offset = (Event3D0Script & $FFFF) }
  ; A resident warns that monsters patrol the peak and hopes Sage Joch is safe.
  [977] = { offset = (Event3D1Script & $FFFF) }
  ; A resident welcomes the party to Mandala in the Lofty Mountains.
  [978] = { offset = (Event3D2Script & $FFFF) }
  ; A resident says the ancient temple draws visitors from far away.
  [979] = { offset = (Event3D3Script & $FFFF) }
  ; A resident explains that Mana sustains the cosmos but is fading as people stop cherishing life.
  [980] = { offset = (Event3D4Script & $FFFF) }
  ; A resident says the Mana Tree watches over the Pure Land.
  [981] = { offset = (Event3D5Script & $FFFF) }
  ; A resident is less impressed when the party says they flew there.
  [982] = { offset = (Event03D6ResidentReactsToFlyingParty & $FFFF) }
  ; A resident welcomes the party to the town.
  [983] = { offset = (Event3D7Script & $FFFF) }
  ; A resident says Joch and his disciple Jehk live on the peak.
  [984] = { offset = (Event3D8Script & $FFFF) }
  ; Watts comments on the long climb.
  [985] = { offset = (Event3D9Script & $FFFF) }
  ; Farewell dialogue wishing the party luck.
  [986] = { offset = (Event3DAScript & $FFFF) }
  ; Jehk says the test has begun and the party must win to pass.
  [987] = { offset = (Event3DBObserved & $FFFF) }
  ; Joch and Jehk explain the courage trial and ask whether the party will attempt it.
  [988] = { offset = (Event3DCScript & $FFFF) }
  ; Jehk tells the party to leave, then changes his answer when they say Joch is in.
  [989] = { offset = (Event3DDJehkSageAdvice & $FFFF) }
  ; Jehk warns that the party cannot escape its fears.
  [990] = { offset = (Event03DEJehkWarnsOfInescapableFears & $FFFF) }
  [991] = { offset = (Event03DFJumpTo04E5 & $FFFF) }
  ; Jump to event $0705.
  [992] = { offset = (Event3E0Script & $FFFF) }
  ; Jump to event $0705.
  [993] = { offset = (Event3E1Script & $FFFF) }
  ; A girl asks whether the party came to meditate.
  [994] = { offset = (Event3E2Script & $FFFF) }
  ; Meditation chant.
  [995] = { offset = (Event3E3Script & $FFFF) }
  ; A resident explains that the temple's orbs preserve data from the Mana Fortress war.
  [996] = { offset = (Event3E4Script & $FFFF) }
  ; A resident says Sage Joch lives high on the mountain.
  [997] = { offset = (Event3E5Script & $FFFF) }
  ; A resident describes the test Sage Joch requires before meeting visitors.
  [998] = { offset = (Event3E6Script & $FFFF) }
  ; A resident asks to be left alone while thinking.
  [999] = { offset = (Event3E7Script & $FFFF) }
  ; A resident mentions the girl who brings flowers.
  [1000] = { offset = (Event3E8Script & $FFFF) }
  ; A damaged broadcast reports Lorima's missile attack on the Empire.
  [1001] = { offset = (Event03E9LorimaMissileAttackBroadcast & $FFFF) }
  ; Recorded song fragment and static.
  [1002] = { offset = (Event03EARecordedSongAndStatic & $FFFF) }
  ; Recorded static followed by a report that the device is broken.
  [1003] = { offset = (Event03EBBrokenDeviceStatic & $FFFF) }
  ; The party reacts to the device exploding.
  [1004] = { offset = (Event03ECPartyReactsToDeviceExplosion & $FFFF) }
  ; A damaged broadcast carries an argument over whether Mana can be exhausted.
  [1005] = { offset = (Event03EDBroadcastDebatesManaExhaustion & $FFFF) }
  ; A damaged quiz show answers a question about Abraham Lincoln and names a new champion.
  [1006] = { offset = (Event03EELincolnQuizShowBroadcast & $FFFF) }
  ; A broadcast reports that the Mana Beast struck the Fortress, then cuts off as it approaches.
  [1007] = { offset = (Event03EFManaBeastAttacksFortressBroadcast & $FFFF) }
  ; Recorded static and beep message.
  [1008] = { offset = (Event03F0RecordedStaticAndBeeps & $FFFF) }
  [1009] = { offset = (Event03F1End & $FFFF) }
  [1010] = { offset = (Event03F2End & $FFFF) }
  [1011] = { offset = (Event03F3End & $FFFF) }
  [1012] = { offset = (Event03F4End & $FFFF) }
  [1013] = { offset = (Event03F5End & $FFFF) }
  [1014] = { offset = (Event03F6End & $FFFF) }
  [1015] = { offset = (Event03F7End & $FFFF) }
  [1016] = { offset = (Event03F8End & $FFFF) }
  [1017] = { offset = (Event03F9End & $FFFF) }
  [1018] = { offset = (Event03FAEnd & $FFFF) }
  [1019] = { offset = (Event03FBEnd & $FFFF) }
  [1020] = { offset = (Event03FCEnd & $FFFF) }
  [1021] = { offset = (Event03FDEnd & $FFFF) }
  [1022] = { offset = (Event03FEEnd & $FFFF) }
  ; Transfer to the original finale credits event $04FD.
  [1023] = { offset = (Event03FFTransferToFinaleCredits & $FFFF) }
endDataStructs
  incsrc "../assets/native/events-bank-c9.asm"

; The archived renderer reuses menu scratch while it scrolls the BG3 tilemap.
struct ArchivedDialogueScroll RAM_MENU_COUNT_OR_OFFSET
  .scrolled_pixels: db ; Increments with BG3 Y. Every 16 pixels completes one row.
  .__gap_1: db
  .stream_offset: dw ; Byte offset of the next control or glyph in the copied stream.
  .blank_runs_left: db ; Each run copies 32 template bytes and clears the next 32.
  .__gap_5: db[25]
  .row_offset: dw ; Starts at two and wraps after the last $80-byte stride.
endstruct

ALT_DIALOGUE_TILE_BUFFER_WRAM = $7E9400

; Bank C9 stores a relocated copy of the alternate renderer that runs from bank CC.
ArchivedAlternateDialogue_DispatchState:
  PHB
  LDA.b #$7E
  PHA
  PLB
  LDA.b #$7D
  STA.w DialogueRender.service_marker & $FFFF
  LDA.b #$01
  STA.l (DialogueMenuControls.tilemap_mode_flags & $FFFF)
  LDA.b #$00
  XBA
  LDA.w ArchivedAlternateDialogueWork.phase_index
  ASL
  TAX
  JSR (ArchivedAlternateDialogueStateDispatch[0].offset & $FFFF,x)
  PLB
  RTL

ArchivedAlternateDialogue_LoadTileResources:
  LDA.b #(ALT_DIALOGUE_TILE_BUFFER_WRAM >> 16)
  XBA
  LDA.b #(TitleAndCreditsGlyphTilesLz >> 16)
  LDX.w #(TitleAndCreditsGlyphTilesLz & $FFFF)
  LDY.w #(ALT_DIALOGUE_TILE_BUFFER_WRAM & $FFFF)
  JSL.l DecompressLz_LongCall
  REP #$20
  LDA.w #$4800
  STA.l (DialogueMenuControls.tile_vram_word_address & $FFFF)
  LDA.w #$0400
  STA.l (DialogueMenuControls.tile_byte_count & $FFFF)
  LDA.w #$0800
  STA.l (DialogueMenuControls.tilemap_byte_count & $FFFF)
  SEP #$20
  LDA.l (DialogueMenuControls.service_flags & $FFFF)
  ORA.b #$07
  STA.l (DialogueMenuControls.service_flags & $FFFF)
  LDX.w #ALT_DIALOGUE_FIRST_ROW_OFFSET
  STX.w (ArchivedDialogueScroll.row_offset & $FFFF)
  JSR.w (ArchivedAlternateDialogue_CopyStreamThroughSentinel & $FFFF)
  INC.w ArchivedAlternateDialogueWork.phase_index
  RTS

ArchivedAlternateDialogue_InitializePaletteAndScroll:
  LDX.w #$0800

ArchivedAlternateDialogue_ClearNextInitializationByte:
  STZ.w ((ALT_DIALOGUE_TILE_BUFFER_WRAM - 1) & $FFFF),x
  DEX
  BNE ArchivedAlternateDialogue_ClearNextInitializationByte
  PHB
  LDA.b #$00
  PHA
  PLB
  LDA.b #$44
  TSB.w DialogueMenuControls.service_flags & $FFFF
  REP #$20
  STZ.w RAM_BG3_SCROLL_X & $FFFF
  LDA.w #$001C
  STA.w RAM_BG3_SCROLL_Y & $FFFF
  LDY.w #$0000
  LDX.w #$0000
  SEP #$20
  LDA.b #$06

ArchivedAlternateDialogue_CopyNextPaletteColorByte:
  XBA
  LDA.l ArchivedAlternateDialoguePaletteColors,x
  STA.w (RAM_BASE_PALETTE + $02) & $FFFF,y
  INX
  INY
  XBA
  DEC
  BNE ArchivedAlternateDialogue_CopyNextPaletteColorByte
  PLB
  INC.w ArchivedAlternateDialogueWork.phase_index
  RTS

ArchivedAlternateDialogue_DecodeRowUntilYield:
  JSR.w (ArchivedAlternateDialogue_ClearCurrentTileRow & $FFFF)
  LDX.w (ArchivedDialogueScroll.row_offset & $FFFF)
  STX.w DialogueRender.window_tilemap_base & $FFFF
  LDY.w ArchivedDialogueScroll.stream_offset & $FFFF

ArchivedAlternateDialogue_ReadNextStreamGlyph:
  LDA.b #$00
  XBA
  LDA.w (ALTERNATE_DIALOGUE_STREAM_WRAM & $FFFF),y
  SEC
  SBC.b #ALT_DIALOGUE_CONTROL_BASE
  BCS ArchivedAlternateDialogue_DispatchStreamControl
  LDA.b #ALT_DIALOGUE_GLYPH_DISPATCH_SLOT

ArchivedAlternateDialogue_DispatchStreamControl:
  ASL
  TAX
  JSR (ArchivedAlternateDialogueControlDispatch[0].offset & $FFFF,x)
  BCC ArchivedAlternateDialogue_ReadNextStreamGlyph
  STY.w ArchivedDialogueScroll.stream_offset & $FFFF
  LDA.b #$03
  STA.w ArchivedAlternateDialogueWork.row_scroll_phase
  LDA.l (DialogueMenuControls.service_flags & $FFFF)
  ORA.b #$44
  STA.l (DialogueMenuControls.service_flags & $FFFF)
  INC.w ArchivedAlternateDialogueWork.phase_index
  RTS

ArchivedAlternateDialogue_SetColumnFromStream:
  INY
  REP #$20
  LDA.w (ALTERNATE_DIALOGUE_STREAM_WRAM & $FFFF),y
  INY
  AND.w #$00FF
  ASL
  CLC
  ADC.w (ArchivedDialogueScroll.row_offset & $FFFF)
  STA.w (DialogueRender.window_tilemap_base & $FFFF)
  SEP #$20
  RTS

ArchivedAlternateDialogue_ResetRowPhase:
  INY
  STZ.w ArchivedDialogueScroll.scrolled_pixels & $FFFF
  CLC
  RTS

ArchivedAlternateDialogue_YieldAndAdvanceState:
  INY
  INC.w ArchivedAlternateDialogueWork.phase_index
  STZ.w ArchivedDialogueScroll.scrolled_pixels & $FFFF
  JSR.w (ArchivedAlternateDialogue_AdvanceWrappedRow & $FFFF)
  SEC
  RTS

ArchivedAlternateDialogue_YieldAndAdvanceRow:
  INY
  JSR.w (ArchivedAlternateDialogue_AdvanceWrappedRow & $FFFF)
  SEC
  RTS

ArchivedAlternateDialogue_EmitGlyphTile:
  LDX.w DialogueRender.window_tilemap_base & $FFFF
  LDA.w (ALTERNATE_DIALOGUE_STREAM_WRAM & $FFFF),y
  INY
  CMP.b #ALT_DIALOGUE_SPACE_BYTE
  BEQ ArchivedAlternateDialogue_UseSpaceTileIndex
  CMP.b #ALT_DIALOGUE_PERIOD_BYTE
  BEQ ArchivedAlternateDialogue_UsePeriodTileIndex
  SEC
  SBC.b #ALT_DIALOGUE_GLYPH_BYTE_BASE
  BRA ArchivedAlternateDialogue_CommitGlyphTileWord

ArchivedAlternateDialogue_UseSpaceTileIndex:
  LDA.b #$00
  BRA ArchivedAlternateDialogue_CommitGlyphTileWord

ArchivedAlternateDialogue_UsePeriodTileIndex:
  LDA.b #ALT_DIALOGUE_PERIOD_GLYPH

ArchivedAlternateDialogue_CommitGlyphTileWord:
  REP #$20
  AND.w #$00FF
  ASL
  CLC
  ADC.w #ALT_DIALOGUE_TILE_WORD_BASE
  STA.w (ALT_DIALOGUE_TILE_BUFFER_WRAM & $FFFF),x
  INX
  INX
  TXA
  STA.w DialogueRender.window_tilemap_base & $FFFF
  SEP #$20
  CLC
  RTS

ArchivedAlternateDialogue_TickRowScrollPhase:
  LDA.w ArchivedAlternateDialogueWork.row_scroll_phase
  DEC
  AND.b #$01
  STA.w ArchivedAlternateDialogueWork.row_scroll_phase
  BNE ArchivedAlternateDialogue_ReturnAfterScrollPhaseTick
  LDA.l (RAM_BG3_SCROLL_Y & $FFFF)
  INC
  STA.l (RAM_BG3_SCROLL_Y & $FFFF)
  INC.w ArchivedDialogueScroll.scrolled_pixels & $FFFF
  LDA.w ArchivedDialogueScroll.scrolled_pixels & $FFFF
  AND.b #$0F
  BNE ArchivedAlternateDialogue_ReturnAfterScrollPhaseTick
  DEC.w ArchivedAlternateDialogueWork.phase_index

ArchivedAlternateDialogue_ReturnAfterScrollPhaseTick:
  RTS

ArchivedAlternateDialogue_ScrollAndClearRows:
  LDA.w ArchivedAlternateDialogueWork.row_scroll_phase
  DEC
  AND.b #$01
  STA.w ArchivedAlternateDialogueWork.row_scroll_phase
  BNE ArchivedAlternateDialogue_ReturnAfterWrappedScrollCycle
  LDA.l (RAM_BG3_SCROLL_Y & $FFFF)
  INC
  STA.l (RAM_BG3_SCROLL_Y & $FFFF)
  INC.w ArchivedDialogueScroll.scrolled_pixels & $FFFF
  LDA.w ArchivedDialogueScroll.scrolled_pixels & $FFFF
  PHA
  AND.b #$0F
  BNE ArchivedAlternateDialogue_RestorePhaseAfterOptionalRowTransfer
  JSR.w (ArchivedAlternateDialogue_ClearCurrentTileRow & $FFFF)
  JSR.w (ArchivedAlternateDialogue_AdvanceWrappedRow & $FFFF)
  LDA.l (DialogueMenuControls.service_flags & $FFFF)
  ORA.b #$44
  STA.l (DialogueMenuControls.service_flags & $FFFF)

ArchivedAlternateDialogue_RestorePhaseAfterOptionalRowTransfer:
  PLA
  CMP.b #$00
  BNE ArchivedAlternateDialogue_ReturnAfterScrollPhaseTick
  INC.w ArchivedAlternateDialogueWork.phase_index

ArchivedAlternateDialogue_ReturnAfterWrappedScrollCycle:
  RTS

ArchivedAlternateDialogue_FinishAndResetState:
  STZ.w DialogueRender.service_marker & $FFFF
  STZ.w ArchivedAlternateDialogueWork.phase_index
  LDA.b #$00
  STA.l (DialogueMenuControls.tilemap_mode_flags & $FFFF)
  STA.l (RAM_BG3_SCROLL_Y & $FFFF)
  REP #$20
  LDA.w #$0536
  STA.l (DialogueMenuControls.tilemap_byte_count & $FFFF)
  SEP #$20
  RTS

ArchivedAlternateDialogue_InitializeBlankRows:
  JSL.l SpriteEffects_InitializeAmbientParticlesLongEntry
  STZ.w ArchivedAlternateDialogueWork.phase_index
  LDX.w #$0000
  LDY.w #$0000
  LDA.b #$04
  STA.w ArchivedDialogueScroll.blank_runs_left & $FFFF

ArchivedAlternateDialogue_BeginNextBlankTemplateRun:
  LDA.b #$20

ArchivedAlternateDialogue_CopyNextBlankTemplateByte:
  XBA
  LDA.l AlternateDialogueBlankRowTileTemplate,x
  STA.w (ALT_DIALOGUE_TILE_BUFFER_WRAM & $FFFF),y
  INX
  INY
  XBA
  DEC
  BNE ArchivedAlternateDialogue_CopyNextBlankTemplateByte
  PHX
  LDA.b #$00
  LDX.w #$0020

ArchivedAlternateDialogue_ClearNextInterRunByte:
  STA.w (ALT_DIALOGUE_TILE_BUFFER_WRAM & $FFFF),y
  INY
  DEX
  BNE ArchivedAlternateDialogue_ClearNextInterRunByte
  PLX
  DEC.w ArchivedDialogueScroll.blank_runs_left & $FFFF
  BNE ArchivedAlternateDialogue_BeginNextBlankTemplateRun
  STA.w (ALT_DIALOGUE_TILE_BUFFER_WRAM & $FFFF),y
  LDA.b #$05
  STA.w DialogueMenuControls.tilemap_mode_flags & $FFFF
  LDA.l (DialogueMenuControls.service_flags & $FFFF)
  ORA.b #$04
  STA.l (DialogueMenuControls.service_flags & $FFFF)
  REP #$20
  LDA.l (DialogueMenuControls.stream_address & $FFFF)
  INC
  INC
  STA.l (DialogueMenuControls.stream_address & $FFFF)
  SEP #$20
  STZ.w DialogueRender.service_marker & $FFFF
  LDA.b #$04
  STA.l (DialogueMenuControls.tilemap_mode_flags & $FFFF)
  RTS

ArchivedAlternateDialogue_CopyStreamThroughSentinel:
  LDX.w #$0000
  STX.w ArchivedDialogueScroll.stream_offset & $FFFF
  REP #$20
  LDA.l (DialogueMenuControls.stream_address & $FFFF)
  TAY
  SEP #$20
  LDA.l (DialogueMenuControls.stream_bank & $FFFF)
  PHB
  PHA
  PLB
  LDX.w #$0000

ArchivedAlternateDialogue_CopyCreditsSourceByte:
  ; DB is the caller's stream bank and Y holds its full 16-bit address.
  LDA.w $0000,y
  STA.l ALTERNATE_DIALOGUE_STREAM_WRAM,x
  INX
  INY
  CMP.b #ALT_DIALOGUE_STREAM_SEGMENT_END
  BNE ArchivedAlternateDialogue_CopyCreditsSourceByte
  LDA.b #$00
  STA.l ALTERNATE_DIALOGUE_STREAM_WRAM,x
  REP #$20
  TYA
  STA.l (DialogueMenuControls.stream_address & $FFFF)
  SEP #$20
  PLB
  RTS

ArchivedAlternateDialogue_AdvanceWrappedRow:
  REP #$20
  LDA.w (ArchivedDialogueScroll.row_offset & $FFFF)
  CLC
  ADC.w #ALT_DIALOGUE_ROW_STRIDE_BYTES
  CMP.w #ALT_DIALOGUE_ROW_RING_BYTES
  BCC ArchivedAlternateDialogue_StoreAdvancedWrappedRowOffset
  LDA.w #ALT_DIALOGUE_FIRST_ROW_OFFSET

ArchivedAlternateDialogue_StoreAdvancedWrappedRowOffset:
  STA.w (ArchivedDialogueScroll.row_offset & $FFFF)
  SEP #$20
  RTS

ArchivedAlternateDialogue_ClearCurrentTileRow:
  LDX.w (ArchivedDialogueScroll.row_offset & $FFFF)
  LDA.b #ALT_DIALOGUE_CLEAR_ROW_BYTES

ArchivedAlternateDialogue_ClearNextCurrentRowByte:
  STZ.w (ALT_DIALOGUE_TILE_BUFFER_WRAM & $FFFF),x
  INX
  DEC
  BNE ArchivedAlternateDialogue_ClearNextCurrentRowByte
  RTS

; The initializer copies all six bytes to CGRAM colors 1-3.
ArchivedAlternateDialoguePaletteColors:
  includeAsset("../assets/palettes/rom-palettes.json", "som.palette.bgr555", palette: "C9FFDB")

; Phase indexes 0-6 select near subroutines in bank C9.
dataStructs ArchivedAlternateDialogueStateDispatch: BankPointer count 7 firstindex 0
  [0] = { offset = (ArchivedAlternateDialogue_LoadTileResources & $FFFF) }
  [1] = { offset = (ArchivedAlternateDialogue_InitializePaletteAndScroll & $FFFF) }
  [2] = { offset = (ArchivedAlternateDialogue_DecodeRowUntilYield & $FFFF) }
  [3] = { offset = (ArchivedAlternateDialogue_TickRowScrollPhase & $FFFF) }
  [4] = { offset = (ArchivedAlternateDialogue_ScrollAndClearRows & $FFFF) }
  [5] = { offset = (ArchivedAlternateDialogue_FinishAndResetState & $FFFF) }
  [6] = { offset = (ArchivedAlternateDialogue_InitializeBlankRows & $FFFF) }
endDataStructs

; Controls $7C-$7F select slots 0-3. Ordinary glyphs select slot 4.
dataStructs ArchivedAlternateDialogueControlDispatch: BankPointer count 5 firstindex 0
  [0] = { offset = (ArchivedAlternateDialogue_SetColumnFromStream & $FFFF) }
  [1] = { offset = (ArchivedAlternateDialogue_ResetRowPhase & $FFFF) }
  [2] = { offset = (ArchivedAlternateDialogue_YieldAndAdvanceState & $FFFF) }
  [3] = { offset = (ArchivedAlternateDialogue_YieldAndAdvanceRow & $FFFF) }
  [4] = { offset = (ArchivedAlternateDialogue_EmitGlyphTile & $FFFF) }
endDataStructs

; Surviving 24-bit operand of the archived reset call. Its stored target is nine bytes into the current routine.
dataStruct ArchivedDialogueResetClippedTarget: LongPointer, { address = Dialogue_ResetDecoderState + $09 }

ArchivedDialogueResetReturn:
  PLB
  PLP
  RTL

  db $FF
