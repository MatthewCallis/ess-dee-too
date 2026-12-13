; Generated bank 005.

org $C50000

  incsrc "../assets/native/songs/Song_FarThunder_Continued.asm"

Song_TheWindNeverCeases:
  incsrc "../assets/native/songs/Song_TheWindNeverCeases.asm"

Song_CloseYourEyelids:
  incsrc "../assets/native/songs/Song_CloseYourEyelids.asm"

Song_SpiritOfTheNight:
  incsrc "../assets/native/songs/Song_SpiritOfTheNight.asm"

Song_FlightIntoTheUnknown:
  incsrc "../assets/native/songs/Song_FlightIntoTheUnknown.asm"

Song_WhatTheForestTaughtMe:
  incsrc "../assets/native/songs/Song_WhatTheForestTaughtMe.asm"

Song_EternalRecurrence:
  incsrc "../assets/native/songs/Song_EternalRecurrence.asm"

Song_TheOracle:
  incsrc "../assets/native/songs/Song_TheOracle.asm"

Song_TellAStrangeTale:
  incsrc "../assets/native/songs/Song_TellAStrangeTale.asm"

Song_IntoTheThickOfIt:
  incsrc "../assets/native/songs/Song_IntoTheThickOfIt.asm"

Song_RoseAndGhost:
  incsrc "../assets/native/songs/Song_RoseAndGhost.asm"

Song_DidYouSeeTheSea:
  incsrc "../assets/native/songs/Song_DidYouSeeTheSea.asm"

Song_TheColorOfTheSummerSky:
  incsrc "../assets/native/songs/Song_TheColorOfTheSummerSky.asm"

Song_Menu:
  incsrc "../assets/native/songs/Song_Menu.asm"

Song_TheLegend:
  incsrc "../assets/native/songs/Song_TheLegend.asm"

Song_DancingBeasts:
  incsrc "../assets/native/songs/Song_DancingBeasts.asm"

Song_Victory:
  incsrc "../assets/native/songs/Song_Victory.asm"

Song_BossDefeated:
  incsrc "../assets/native/songs/Song_BossDefeated.asm"

Song_CannonTravelLaunch:
  incsrc "../assets/native/songs/Song_CannonTravelLaunch.asm"

Song_CannonTravel:
  incsrc "../assets/native/songs/Song_CannonTravel.asm"

Song_Ceremony:
  incsrc "../assets/native/songs/Song_Ceremony.asm"

Song_APrayerAndAWhisper:
  incsrc "../assets/native/songs/Song_APrayerAndAWhisper.asm"

Song_NewContinentRises:
  incsrc "../assets/native/songs/Song_NewContinentRises.asm"

Song_HappeningsOnAMoonlightNight:
  incsrc "../assets/native/songs/Song_HappeningsOnAMoonlightNight.asm"

Song_ACuriousHappening:
  incsrc "../assets/native/songs/Song_ACuriousHappening.asm"

; The event requests this length-prefixed fanfare through audio command $01.
Song_UnknownFanfare21:
  incsrc "../assets/native/songs/Song_UnknownFanfare21.asm"

Song_AWish:
  incsrc "../assets/native/songs/Song_AWish.asm"

; The event requests this length-prefixed fanfare through audio command $01.
Song_UnknownFanfare23:
  incsrc "../assets/native/songs/Song_UnknownFanfare23.asm"

Song_MonarchOnTheShore:
  incsrc "../assets/native/songs/Song_MonarchOnTheShore.asm"

Song_SteelAndTraps:
  incsrc "../assets/native/songs/Song_SteelAndTraps.asm"

Song_StarOfDarkness:
  incsrc "../assets/native/songs/Song_StarOfDarkness.asm"

Song_PureNight:
  incsrc "../assets/native/songs/Song_PureNight.asm"

Song_KindMemories:
  incsrc "../assets/native/songs/Song_KindMemories.asm"

Song_MidgeMallet:
  incsrc "../assets/native/songs/Song_MidgeMallet.asm"

Song_AlwaysTogether:
  incsrc "../assets/native/songs/Song_AlwaysTogether.asm"

Song_TheHolyIntruder:
  incsrc "../assets/native/songs/Song_TheHolyIntruder.asm"

Song_FlammieComing:
  incsrc "../assets/native/songs/Song_FlammieComing.asm"

Song_InTheDarknessDepths:
  incsrc "../assets/native/songs/Song_InTheDarknessDepths.asm"

Song_AngelsFear:
  incsrc "../assets/native/songs/Song_AngelsFear.asm"

Song_SquaresoftLogo:
  incsrc "../assets/native/songs/Song_SquaresoftLogo.asm"

Song_MarasKey:
  incsrc "../assets/native/songs/Song_MarasKey.asm"

Song_GotAnItem:
  incsrc "../assets/native/songs/Song_GotAnItem.asm"

Song_ElementalAcquired:
  incsrc "../assets/native/songs/Song_ElementalAcquired.asm"

Song_GiveLoveItsRightfulTime:
  incsrc "../assets/native/songs/Song_GiveLoveItsRightfulTime.asm"

Song_TheCurse:
  incsrc "../assets/native/songs/Song_TheCurse.asm"

Song_TheSecondTruthFromTheLeft:
  incsrc "../assets/native/songs/Song_TheSecondTruthFromTheLeft.asm"

Song_IWontForget:
  incsrc "../assets/native/songs/Song_IWontForget.asm"

Song_AllyJoins:
  incsrc "../assets/native/songs/Song_AllyJoins.asm"

Song_ToReachTomorrow:
  incsrc "../assets/native/songs/Song_ToReachTomorrow.asm"

Song_OneOfThemIsHope:
  incsrc "../assets/native/songs/Song_OneOfThemIsHope.asm"

Song_AConclusion:
  incsrc "../assets/native/songs/Song_AConclusion.asm"

Song_MeridianDance:
  incsrc "../assets/native/songs/Song_MeridianDance.asm"

Song_TheWingsNoLongerBeat:
  incsrc "../assets/native/songs/Song_TheWingsNoLongerBeat.asm"

Song_Prophecy:
  incsrc "../assets/native/songs/Song_Prophecy.asm"
  assert ProphecyPairedUploadGuard - Song_Prophecy == $00030F

StoredProphecySequenceTrailingFF:
  fillWith($FF, $0017)
