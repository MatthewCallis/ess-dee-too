; Event $0000 ends immediately.
Script0000PotosBanishment:
  emit SomEndEvent

; Event $0001. Check the talking player and chest state before setting up and calling the shared
; chest opening.
ChestOpen0001:
  emit SomTestActorFieldAnyBits, { actorSelector = $00, fieldOffset = $91, literal = $12 }
  %SomJumpEvent($0000)
  emit SomTestActorFieldEqual, { actorSelector = $00, fieldOffset = $E3, literal = $FB }
  %SomCallEvent($0009)
  emit SomTestActorFieldAtLeast, { actorSelector = $80, fieldOffset = $81, literal = $01 }
  %SomJumpEvent($0000)
  emit SomIfTalkingPartyMember, { playerSlot = $00 }
  %SomCallEvent($0003)
  emit SomIfTalkingPartyMember, { playerSlot = $01 }
  %SomCallEvent($0004)
  emit SomIfTalkingPartyMember, { playerSlot = $02 }
  %SomCallEvent($0005)
  emit SomWriteActorPageByte, { actorSelector = $80, fieldOffset = $81, value = $FF }
  emit SomRunSystemOperation, { operation = $0C }
  %SomCallEvent($0002)
  emit SomEndEvent

; Event $0002. Run the shared chest opening animation, including the party and chest actions.
ChestOpening0002:
  emit SomTestActorFieldAnyBits, { actorSelector = $00, fieldOffset = $91, literal = $12 }
  %SomJumpEvent($0000)
  emit SomTestActorFieldEqual, { actorSelector = $00, fieldOffset = $E3, literal = $FB }
  emit SomRunSystemOperation, { operation = $08 }
  emit SomTestActorFieldEqual, { actorSelector = $00, fieldOffset = $E3, literal = $FB }
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $40 }
  emit SomPlayActorAction, { actorSelector = $80, action = $81 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $80, action = $83 }
  emit SomPlayActorAction, { actorSelector = $00, action = $9B }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $00 }
  emit SomLoopActorAction, { actorSelector = $00, action = $80 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $80, action = $82 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0003. Write $00 to actor field $1AC of the talking NPC, then return.
CastleEvent0003Observed:
  emit SomWriteActorPageByte, { actorSelector = $80, fieldOffset = $AC, value = $00 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0004. Write $01 to actor field $1AC of the talking NPC, then return.
Event4Script:
  emit SomWriteActorPageByte, { actorSelector = $80, fieldOffset = $AC, value = $01 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0005. Write $02 to actor field $1AC of the talking NPC, then return.
Event5Script:
  emit SomWriteActorPageByte, { actorSelector = $80, fieldOffset = $AC, value = $02 }
  emit SomReturnFromCall
  emit SomEndEvent

; Assign the loop action to actor selector 00, then end the event.
; Event $0006. Loop Actor Action And End
Event0006LoopActorActionAndEnd:
  emit SomLoopActorAction, { actorSelector = $00, action = $80 }
  emit SomEndEvent

; Observed event 0007.
; Event $0007. Loop action 80 for actor 00, clear actor field 9B, and return.
Script0007Woods:
  emit SomLoopActorAction, { actorSelector = $00, action = $80 }
  emit SomWriteActorPageByte, { actorSelector = $00, fieldOffset = $9B, value = $00 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0008. Mana Sword revival sequence guarded by the revival stage.
Event0008ReviveManaSword:
  emit SomTestStoryRange, { selector = (RAM_MANA_SWORD_REVIVAL_STAGE & $FF), inclusiveBounds = $1F }
  %SomJumpEvent((EventScriptPointersC9[$00A].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomIncrementStoryNibble, { selector = (RAM_MANA_SWORD_REVIVAL_STAGE & $FF) }
  emit SomIncrementStoryNibble, { selector = $FF }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$348].offset - EventScriptPointersCA[$300].offset) / 2)))
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$0A5].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$382].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomCallEvent((EventScriptPointersC9[$00B].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$349].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomDecrementStoryNibble, { selector = $FF }
  emit SomEndEvent

; Event $0009. Run system operation 08, restore resources with flags 44, and return.
Event9Script:
  emit SomRunSystemOperation, { operation = $08 }
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $44 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $000A. Call event $000B with End as the continuation.
Event000ACallManaSwordRevivalAnnouncement:
  %SomCallEvent((EventScriptPointersC9[$00B].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomEndEvent

; Event $000B. Mana Sword revival announcement.
Event000BAnnounceManaSwordRevival:
  emit SomOpenDialogueWindow
  text SomDialogue, "Revived Mana Sword!"
  emit SomQueueAudioRequest, { command = $02, id = $16, parameter2 = $0F, parameter3 = $88 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Event $000C ends immediately.
Event000CEnd:
  emit SomEndEvent

; Event $000D ends immediately.
Event000DEnd:
  emit SomEndEvent

; Event $000E ends immediately.
Event000EEnd:
  emit SomEndEvent

; Event $000F ends immediately.
Event000FEnd:
  emit SomEndEvent

; Event $0010. Warning that Elinee is draining people's energy.
Event0010ElineeEnergyDrainWarning:
  text SomDialogue, " The witch Elinee is\n draining people's energy."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0011. Direction to Gaia's Navel.
Event0011DirectionsToGaiasNavel:
  text SomDialogue, " Head for Gaia's Navel!\n"
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0012. Dialogue asking the party to stay behind.
Event0012AskPartyToStayBehind:
  text SomDialogue, " Don't come with me!\n"
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0013. Report that the troops sent to fight Elinee were captured.
Event0013TroopsCapturedByElinee:
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n The troops I sent to fight\n the witch were captured..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $11 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$17F].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $0014 ends immediately.
Event0014End:
  emit SomEndEvent

; Event $0015 ends immediately.
Event0015End:
  emit SomEndEvent

; Event $0016 ends immediately.
Event0016End:
  emit SomEndEvent

; Event $0017 ends immediately.
Event0017End:
  emit SomEndEvent

; Event $0018 ends immediately.
Event0018End:
  emit SomEndEvent

; Event $0019 ends immediately.
Event0019End:
  emit SomEndEvent

; Event $001A ends immediately.
Event001AEnd:
  emit SomEndEvent

; Event $001B ends immediately.
Event001BEnd:
  emit SomEndEvent

; Event $001C ends immediately.
Event001CEnd:
  emit SomEndEvent

; Event $001D ends immediately.
Event001DEnd:
  emit SomEndEvent

; Event $001E. Jehk announces Sage Joch.
Event1EScript:
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nJEHK:Sage Joch "
  emit SomReturnFromCall
  emit SomEndEvent

; Event $001F. Jehk says the Sage is out and turns the party away.
Event1FScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEHK:Go away!\n The Sage is out!\n"
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0020. A traveler explains that Tasnica lies west after the party hears someone has left
; for the Republic.
Event20Script:
  %SomCallEvent($001F)
  text SomDialogue, "All:What luck..."
  %SomCallEvent($001E)
  text SomDialogue, "has left\n for Tasnica. The Republic's to the west of here."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0021. A traveler directs the party to the Palace of Darkness, where Joch has gone.
Event21Script:
  %SomCallEvent($001F)
  text SomDialogue, "All:WHAT!?"
  %SomCallEvent($001E)
  text SomDialogue, "went to the\nPalace of Darkness.\nYou saw it on the way here."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0022. The party is told that Joch left for Gold Isle to the northeast.
; CallEvent in an original bounded event record.
Event0022JochGoldIsleDirections:
  %SomCallEvent($001F)
  text SomDialogue, "All:Where is Joch?"
; CallEvent in an original bounded event record.
  %SomCallEvent($001E)
  text SomDialogue, "left for\n the Gold Isle.\n It's northeast of here."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0023. The party learns that Joch went to the Moon Palace at the edge of Kakkara Desert.
Event23Script:
  %SomCallEvent($001F)
  text SomDialogue, "All:Surprise..."
  %SomCallEvent($001E)
  text SomDialogue, "went to the\n Moon Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " It floats eerily in the\n Sea of Wonders at\n Kakkara Desert's end..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0024. Jehk introduces Sage Joch and identifies himself as Joch's disciple.
Event24Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEHK:Before you sits his\n reverence, Joch!\n I'm his desciple, Jehk."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $0025. Jehk sends the party back to finish the training.
Event0025JehkFinishTraining:
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$348].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomScreenTint, { mode = $06, targetRgbFlags = $FFFF }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $38 }
  %SomCallEvent($0749)
  emit SomTestStoryRange, { selector = $3F, inclusiveBounds = $6F }
  %SomJumpEvent($0027)
  emit SomOpenDialogueWindow
  text SomDialogue, "JEHK:What's wrong with you?\n Your training is not yet\n complete. Try again!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($041B)
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $84 }
  emit SomEndEvent

; Event $0026. Sage Joch wishes the party luck.
Event26Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "JOCH:Good luck!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0027. Joch tells the party to set aside training and attend to more urgent matters.
Event0027JochPostponeTraining:
  emit SomOpenDialogueWindow
  text SomDialogue, "JOCH:Training is important,\n but you have MORE important things to do now."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$01B].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $84 }
  emit SomEndEvent

; Event $0028. Jump to event $04E0.
Event0028JumpTo04E0:
  %SomJumpEvent(($0400 | ((EventScriptPointersCA[$0E0].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomEndEvent

; Event $0029. Krissie checks on the party and offers a boost.
Event0029KrissieOffersBoost:
  emit SomOpenDialogueWindow

; Editable dialogue text in event $029, at offset 1 from its directory start.
Event029KrissiePartyHealingDialogue:
  text SomDialogue, "KRISSIE:Everyone okay?\n Take care of yourselves.\n Here's a little boost."
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$01B].offset - EventScriptPointersCA[$000].offset) / 2)))
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $002A. A man reports that Thanatos betrayed the Emperor.
; Editable dialogue text in event $02A, at offset 0 from its directory start.
Event02AThanatosBetraysEmperorDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "MAN:Thanatos's bunch\n double-crossed the Emperor. What are they up to?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $002B. A man tells the party that some of his men are inside.
Event002BMenWaitingInside:
  emit SomOpenDialogueWindow
  text SomDialogue, "Some of my men are inside."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $002C. Sergo reports that the ocean has calmed and Meria has changed her mind.
; Editable dialogue text in event $02C, at offset 0 from its directory start.
Event02CSergoOceanCalmDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "SERGO:Yahoo! Hey! It's my\n friend from the Sandship!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " The ocean's suddenly grown\n calm! And Meria's had a\n complete change of heart!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $002D. A warning that the destination is forbidden and unexplored.
; Editable dialogue text in event $02D, at offset 0 from its directory start.
Event02DForbiddenPlaceWarningDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, " It's a forbidden place. No\n one's been there. Beware!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $002E ends immediately.
Event002EEnd:
  emit SomEndEvent

; Event $002F phanna follow up.
; Event $002F. Phanna thanks the party and wishes the Girl luck finding Dyluck.
; Editable dialogue text in event $02F, at offset 0 from its directory start.
Event02FPhannaDyluckFollowupDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "PHANNA:"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "! Thanks!\n Hope you see Dyluck soon!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0030 phanna apology.
; Event $0030. Phanna apologizes for her jealousy and reconciles with the Girl.
; Editable dialogue text in event $030, at offset 0 from its directory start.
Event030PhannaApologyDialogue:
  emit SomTestStoryRange, { selector = $4D, inclusiveBounds = $1F }
  %SomJumpEvent($002F)
  emit SomIncrementStoryNibble, { selector = $4D }
  emit SomOpenDialogueWindow
  text SomDialogue, "PHANNA:"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "! I said\n some awful things..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Forget it!\n You weren't...yourself!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "PHANNA:I guess I was\n jealous of you two..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, " Thanatos noticed, and used\n it to his advantage."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Phanna, look at me!\n ...Friends, okay?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0059)
  %SomJumpEvent($002F)
  emit SomEndEvent

; Event $0031 mara betrayal.
; Event $0031. Mara responds to the Emperor's betrayal.
; Editable dialogue text in event $031, at offset 0 from its directory start.
Event031MaraEmperorBetrayalDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "MARA:So sad that the\n Emperor was betrayed..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0032 resistance girl aftermath.
; Event $0032. The Girl fears for the world despite the Emperor's defeat.
; Editable dialogue text in event $032, at offset 0 from its directory start.
Event032ResistanceGirlAftermathDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:The Emperor's been\n stopped, but the world's\n finished..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0033 ends immediately.
Event0033End:
  emit SomEndEvent

; Event $0034 ends immediately.
Event0034End:
  emit SomEndEvent

; Event $0035 ends immediately.
Event0035End:
  emit SomEndEvent

; Event $0036 ends immediately.
Event0036End:
  emit SomEndEvent

; Event $0037 ends immediately.
Event0037End:
  emit SomEndEvent

; Event 38.
; Event $0038. Increment the low nibble of story byte 18, call event 079F, reload map pieces and
; refresh actors.
Event38Observed:
  emit SomIncrementStoryNibble, { selector = $18 }
  %SomCallEvent($079F)
  emit SomReloadMapPieces
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0039 ends immediately.
Event0039End:
  emit SomEndEvent

; Event $003A ends immediately.
Event003AEnd:
  emit SomEndEvent

; Event $003B ends immediately.
Event003BEnd:
  emit SomEndEvent

; Event $003C ends immediately.
Event003CEnd:
  emit SomEndEvent

; Event $003D ends immediately.
Event003DEnd:
  emit SomEndEvent

; Event $003E ends immediately.
Event003EEnd:
  emit SomEndEvent

; Girl recruitment helper $003F. Set state and return
; Event $003F. Replace the low nibble of RAM_PANDORA_DIALOGUE_STAGE with $3, then return to the
; caller.
GirlRecruitmentState003F:
  emit SomSetStoryVariable, { selector = $13, value = $03 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0040. Name the Girl and announce that she joined.
; Girl recruitment script $0040. Initialize the joining party member
GirlRecruitment0040:
  emit SomOpenDialogueWindow
  text SomDialogue, "\nPlease name this young lady."
  emit SomSetDialogueSegmentControl, { flags = $0C }
  text SomDialogue, "▼"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomRunSystemOperation, { operation = $01 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Okay!\n You can call me "
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomIncrementStoryNibble, { selector = $0D }
  emit SomRefreshRoomActors
  emit SomActivateActor, { selector = $01 }
  emit SomQueueAudioRequest, { command = $01, id = $35, parameter2 = $0F, parameter3 = $FF }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $07 }
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, " joined!"
  emit SomWaitForInputOrTimer, { timerOrInput = $14 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $C0, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $C0 }
  emit SomSetStoryVariable, { selector = $12, value = $05 }
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $02 }
  %SomJumpEvent($003F)
  emit SomReturnFromCall
  emit SomEndEvent

; Sprite naming, initialization and party activation.
; Event $0041. Name the Sprite and announce that the Sprite joined.
Script0041SpriteWatts:
  emit SomClearDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $08 }
  text SomDialogue, "Please name\n"
  emit SomSetDialogueSegmentControl, { flags = $04 }
  text SomDialogue, "this little sprite!\n"
  emit SomSetDialogueSegmentControl, { flags = $0D }
  text SomDialogue, "▼"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomRunSystemOperation, { operation = $02 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, "? What kinda\n name is that?\n"
  emit SomIfTalkingPartyMember, { playerSlot = $01 }
  %SomJumpEvent($0042)
  text SomDialogue, " Like, ah, nice to meet ya!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomIncrementStoryNibble, { selector = $0E }
  emit SomSetStoryVariable, { selector = $14, value = $06 }
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomRefreshRoomActors
  emit SomActivateActor, { selector = $02 }
  emit SomQueueAudioRequest, { command = $01, id = $35, parameter2 = $0F, parameter3 = $FF }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $07 }
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, " joined!"
  emit SomWaitForInputOrTimer, { timerOrInput = $14 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $C6, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $C6 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0042. Party recruitment dialogue without a naming prompt.
Event0042RecruitPartyMemberWithoutNaming:
  text SomDialogue, " Well, let's go!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomIncrementStoryNibble, { selector = $0E }
  emit SomSetStoryVariable, { selector = $14, value = $06 }
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomRefreshRoomActors
  emit SomActivateActor, { selector = $02 }
  emit SomQueueAudioRequest, { command = $01, id = $35, parameter2 = $0F, parameter3 = $FF }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $07 }
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, " joined!"
  emit SomWaitForInputOrTimer, { timerOrInput = $14 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $C6, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $C6 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0043 ends immediately.
Event0043End:
  emit SomEndEvent

; Event $0044 ends immediately.
Event0044End:
  emit SomEndEvent

; Event $0045 ends immediately.
Event0045End:
  emit SomEndEvent

; Event $0046 ends immediately.
Event0046End:
  emit SomEndEvent

; Event $0047. Run system operation 11 and end the event.
Event0047RunSystemOperation11:
  emit SomRunSystemOperation, { operation = $11 }
  emit SomEndEvent

; Event $0048 ends immediately.
Event0048End:
  emit SomEndEvent

; Event $0049 ends immediately.
Event0049End:
  emit SomEndEvent

; Event $004A ends immediately.
Event004AEnd:
  emit SomEndEvent

; Event $004B ends immediately.
Event004BEnd:
  emit SomEndEvent

; Event $004C ends immediately.
Event004CEnd:
  emit SomEndEvent

; Event $004D ends immediately.
Event004DEnd:
  emit SomEndEvent

; Event $004E ends immediately.
Event004EEnd:
  emit SomEndEvent

; Event $004F. Request modal suspension and transfer to the save prompt.
Script004FPotosBanishment:
  emit SomEraseSuspendedDialogueService
  %SomJumpEvent($0050)
  emit SomEndEvent

; Shared event 0050. Captured text: " Save your game?\n"; "Yes"; "No ".
; Event $0050. Save game confirmation.
; Shared save-question dialogue and menu command. This capture supplies return exit $006D through
; the native save-menu entry.
InnSavePrompt0050:
  emit SomOpenDialogueWindow
  text SomDialogue, " Save your game?\n"
  emit SomSetDialogueSegmentControl, { flags = $02 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0B }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  emit SomRunSystemOperation, { operation = $06 }
  %SomJumpEvent($0000)
  emit SomEndEvent

; Event $0051. Assign action $83 to all three party members, wait for completion, and return.
DesertEvent51Observed:
  emit SomPlayActorAction, { actorSelector = $01, action = $83 }
  emit SomPlayActorAction, { actorSelector = $02, action = $83 }
  emit SomPlayActorAction, { actorSelector = $03, action = $83 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0052. Turn all three party members north, wait for their actions, and return.
CastleEvent0052Observed:
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0053. Turn all three party members south, wait for their actions, and return.
DesertEvent53Observed:
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event script $0054.
; Event $0054. Turn all three party members east, wait for their actions, and return.
Script0054Event:
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0055. Turn all three party members west, wait for their actions, and return.
Event0055FacePartyWestThenWait:
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0056. Assign action $A8 to all three party members, wait for completion and eight more
; timer ticks, then return.
Script0056Dwarf:
  emit SomPlayActorAction, { actorSelector = $01, action = $A8 }
  emit SomPlayActorAction, { actorSelector = $02, action = $A8 }
  emit SomPlayActorAction, { actorSelector = $03, action = $A8 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0057. Assign action $A9 to all three party members, wait for completion and eight more
; timer ticks, then return.
Event0057PartyActionA9ThenWait:
  emit SomPlayActorAction, { actorSelector = $01, action = $A9 }
  emit SomPlayActorAction, { actorSelector = $02, action = $A9 }
  emit SomPlayActorAction, { actorSelector = $03, action = $A9 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0058. Assign action $A8 to the boy, wait for completion and eight more timer ticks,
; then return.
DesertEvent58Observed:
  emit SomPlayActorAction, { actorSelector = $01, action = $A8 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0059. Assign action $A8 to the girl, wait for completion and eight more timer ticks,
; then return.
Event59Script:
  emit SomPlayActorAction, { actorSelector = $02, action = $A8 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Assign one-shot action A8 to selector 3, wait for eligible actions, execute wait 08 and
; return. A selector alone does not establish actor presence.
; Event $005A. Assign action $A8 to the sprite, wait for completion and eight more timer ticks,
; then return.
Event005APlaySpriteActionA8:
  emit SomPlayActorAction, { actorSelector = $03, action = $A8 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $005B. Assign action $A9 to the boy, wait for completion and eight more timer ticks,
; then return.
Event005BBoyActionA9ThenWait:
  emit SomPlayActorAction, { actorSelector = $01, action = $A9 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $005C. Assign action $A9 to the girl, wait for completion and eight more timer ticks,
; then return.
Event5CScript:
  emit SomPlayActorAction, { actorSelector = $02, action = $A9 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $005D. Assign action $A9 to the sprite, wait for completion and eight more timer ticks,
; then return.
DesertEvent5DObserved:
  emit SomPlayActorAction, { actorSelector = $03, action = $A9 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event 005E observed in the Sprite/Watts sequence
; Event $005E. Assign action $A8 to the talking player, wait for completion and eight more timer
; ticks, then return.
Script005ESpriteWatts:
  emit SomPlayActorAction, { actorSelector = $00, action = $A8 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event 005F observed in the opening/sword sequence; adjacent directory pointers bound this
; owner
; Event $005F. Assign action $A9 to the talking player, wait for completion and eight more timer
; ticks, then return.
Script005FOpening:
  emit SomPlayActorAction, { actorSelector = $00, action = $A9 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0060. Assign action $8C to all three party members, wait for completion, and return.
CastleResolutionEvent60Observed:
  emit SomPlayActorAction, { actorSelector = $01, action = $8C }
  emit SomPlayActorAction, { actorSelector = $02, action = $8C }
  emit SomPlayActorAction, { actorSelector = $03, action = $8C }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; The directory gives event 0061 its own one-byte End slot.
; Event $0061 ends immediately.
Event0061End:
  emit SomEndEvent

; Call the stored actor setup event and open the dialogue window.
; Event $0062. Neko greets the party and offers a choice between staying and shopping.
; Call the stored actor setup event and open the dialogue window. Event 0062 enters at the
; two-byte call to the stored actor setup event 005E.
; At +$01 in this record. Low event ID of the actor setup call. The command tag supplies its
; page.
NekoServiceActorSetupCall:
NekoServicePromptCommands = NekoServiceActorSetupCall
NekoServiceActorSetupSlot = pc()+1
  %SomCallEvent((EventScriptPointersC9[$5E].offset - EventScriptPointersC9[0].offset) / 2)

; Open the dialogue window before the first glyph of the service prompt.
NekoServiceOpenWindow:
  emit SomOpenDialogueWindow

; Neko's greeting and offer before the stay or shop choice.
Event062NekoServiceOfferText:
  text SomDialogue, "Neko:Really? Nya ha!\n What'll it be?\n ("

; Neko service. Reset choice-column count
; Clear the option-column count before defining the service choices.
NekoServiceResetChoiceColumns:
  emit SomResetChoiceColumns

; Neko service. Stay option at column 3
; Append column 3 for Stay.
NekoServiceStayChoiceColumn:
  emit SomAppendChoiceColumn, { column = $03 }

; Stay option after Neko assigns its choice column.
Event062NekoStayChoiceText:
  text SomDialogue, "Stay"

; Neko service. Shop option at column 10
; Append column 10 for Shop.
NekoServiceShopChoiceColumn:
  emit SomAppendChoiceColumn, { column = $0A }

; Shop option before the service choice dispatch.
Event062NekoShopChoiceText:
  text SomDialogue, "Shop )"
; Dispatch the choice and store the first branch to the service refusal event.
  emit SomDispatchDialogueChoice
  %SomJumpEvent((EventScriptPointersC9[$63].offset - EventScriptPointersC9[0].offset) / 2)
  %SomJumpEvent($0064)
  %SomJumpEvent($0065)
Event062ChoiceEnd:
  emit SomEndEvent

; Neko service refusal.
; Event $0063. Neko turns away the party because he is busy.
Event63NekoServiceRefused:
  %SomCallEvent($005F)
  emit SomOpenDialogueWindow
  text SomDialogue, "Neko:I'm kinda busy.\n Do me a favor and SCAT!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0064. Neko offers lodging for 30 GP.
Event0064NekoThirtyGpInnOffer:
  emit SomSetStoryVariable, { selector = $FD, value = $00 }
  emit SomSetStoryVariable, { selector = $FE, value = $01 }
  emit SomSetStoryVariable, { selector = $F9, value = $03 }
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney

; Neko quotes the 30 GP nightly rate before the inn confirmation.
Event064NekoInnPricePromptText:
  text SomDialogue, " 30 GP/night would be\n purrrfect. Meow?\n"

Event064SetChoiceSegmentControl:
  emit SomSetDialogueSegmentControl, { flags = $03 }

; Stored $CB text control between the inn choice-segment setup and the first column command.
Event064NekoInnChoicePrefixControl:
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }

; Yes choice in the first inn confirmation column.
Event064NekoInnYesChoiceText:
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }

; No choice in the second inn confirmation column.
Event064NekoInnNoChoiceText:
  text SomDialogue, "No  )"
; The next three commands are cancel, first confirm, and second confirm.
  emit SomDispatchDialogueChoice
  %SomJumpEvent($004F)
  %SomJumpEvent($0332)
  %SomJumpEvent($004F)
  emit SomEndEvent

; Event $0065. Neko opens the Buy or Sell prompt.
Event0065NekoBuyOrSellPrompt:
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney

; Neko introduces the items before the buy or sell choice.
Event065NekoShopOfferText:
  text SomDialogue, " Purrfectly priceless\n items available!\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }

; Buy choice in the first shop column.
Event065NekoBuyChoiceText:
  text SomDialogue, "Buy"
  emit SomAppendChoiceColumn, { column = $0A }

; Sell choice in the second shop column.
Event065NekoSellChoiceText:
  text SomDialogue, "Sell )"
; The next three commands are cancel, first confirm, and second confirm.
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0311)
  %SomJumpEvent($0301)
  %SomJumpEvent($0313)
  emit SomEndEvent

; Event $0066 ends immediately.
Event0066End:
  emit SomEndEvent

; Event $0067 ends immediately.
Event0067End:
  emit SomEndEvent

; Event $0068 ends immediately.
Event0068End:
  emit SomEndEvent

; Event $0069 ends immediately.
Event0069End:
  emit SomEndEvent

; Event $006A ends immediately.
Event006AEnd:
  emit SomEndEvent

; Event $006B ends immediately.
Event006BEnd:
  emit SomEndEvent

; Event $006C ends immediately.
Event006CEnd:
  emit SomEndEvent

; Event $006D ends immediately.
Event006DEnd:
  emit SomEndEvent

; Event $006E ends immediately.
Event006EEnd:
  emit SomEndEvent

; Event $006F ends immediately.
Event006FEnd:
  emit SomEndEvent

; Event $0070. Jump to event $04E1.
Event0070JumpTo04E1:
  %SomJumpEvent(($0400 | ((EventScriptPointersCA[$0E1].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomEndEvent

; Event $0071 ends immediately.
Event0071End:
  emit SomEndEvent

; Event $0072 ends immediately.
Event0072End:
  emit SomEndEvent

; Event $0073 ends immediately.
Event0073End:
  emit SomEndEvent

; Event $0074 ends immediately.
Event0074End:
  emit SomEndEvent

; Event $0075 ends immediately.
Event0075End:
  emit SomEndEvent

; Event $0076 ends immediately.
Event0076End:
  emit SomEndEvent

; Event $0077 ends immediately.
Event0077End:
  emit SomEndEvent

; Event $0078 ends immediately.
Event0078End:
  emit SomEndEvent

; Event $0079 ends immediately.
Event0079End:
  emit SomEndEvent

; Event $007A ends immediately.
Event007AEnd:
  emit SomEndEvent

; Event $007B ends immediately.
Event007BEnd:
  emit SomEndEvent

; Event $007C ends immediately.
Event007CEnd:
  emit SomEndEvent

; Event $007D ends immediately.
Event007DEnd:
  emit SomEndEvent

; Event $007E ends immediately.
Event007EEnd:
  emit SomEndEvent

; Event $007F ends immediately.
Event007FEnd:
  emit SomEndEvent

; Event $0080 ends immediately.
Event0080End:
  emit SomEndEvent

; Event $0081. Geshtar threatens Luka over the Water Seed and offers the party a choice to
; surrender it or run.
Event81GeshtarThreatensLuka:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  %SomCallEvent($0791)
  %SomCallEvent($078C)
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $38 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $38 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $18 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $20 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $28 }
  emit SomWaitForActorActions
  %SomCallEvent($0480)
  emit SomDecrementStoryNibble, { selector = $01 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Luka!\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $42 }
  emit SomWaitForActorActions
  text SomDialogue, "LUKA:Get out of here fast!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $48 }
  emit SomWaitForActorActions
  text SomDialogue, "GESHTAR:Who have we here?\n I'm Geshtar, of the Empire!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Hand over that seed or\n Luka's had it!\nLUKA:DON'T!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n▼  What will you do?\n  ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $04 }
  text SomDialogue, "Hand it over"
  emit SomAppendChoiceColumn, { column = $13 }
  text SomDialogue, "Run )"
  emit SomDispatchDialogueChoice
; DisabledCancelChoice in the original bounded event storage.
  emit SomEndEvent
  emit SomEndEvent
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($0082)
  %SomJumpEvent($0083)
  emit SomEndEvent

; Event $0082. Geshtar voice line after the party answers.
Event0082GeshtarReplyToParty:
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GESHTAR:Atta boy!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent((EventScriptPointersC9[$084].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomEndEvent

; Event $0083. Geshtar immobilizes the party after Luka urges them to escape.
Event83GeshtarImmobilizesParty:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $48 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $50 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $58 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "GESHTAR:Idiot!\n"
  %SomCallEvent($0410)
  %SomCallEvent($0787)
  emit SomPlayActorAction, { actorSelector = $01, action = $8D }
  emit SomPlayActorAction, { actorSelector = $02, action = $8D }
  emit SomPlayActorAction, { actorSelector = $03, action = $8D }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Ouch! Can't move!"
  emit SomScreenEffect, { mode = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($0084)
  emit SomEndEvent

; Event $0084. Geshtar reports the seed is present, breaks its seal, and summons Jabberwocky as
; a "gift."
Event84GeshtarSummonsJabberwocky:
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $90, value = $02 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GESHTAR:So glad the seed's\n here. Too bad we have to\n break the seal!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  text SomDialogue, "LUKA:Stop it!\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  text SomDialogue, "GESHTAR:Well, nice to have\n met you all!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomChangeRoom, { opcode = $18, exitIdLow = $A0 }
  emit SomIncrementStoryNibble, { selector = $FF }
  %SomCallEvent($06EB)
  emit SomOpenDialogueWindow
  text SomDialogue, " As a little gift I'd like\n you to have my little pet!\n Remember to feed him!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $FF }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $0085 ends immediately.
Event0085End:
  emit SomEndEvent

; Event $0086 ends immediately.
Event0086End:
  emit SomEndEvent

; Event $0087 ends immediately.
Event0087End:
  emit SomEndEvent

; Event $0088 ends immediately.
Event0088End:
  emit SomEndEvent

; Event $0089 ends immediately.
Event0089End:
  emit SomEndEvent

; Event $008A ends immediately.
Event008AEnd:
  emit SomEndEvent

; Event $008B ends immediately.
Event008BEnd:
  emit SomEndEvent

; Event $008C ends immediately.
Event008CEnd:
  emit SomEndEvent

; Event $008D ends immediately.
Event008DEnd:
  emit SomEndEvent

; Stored End command for event $008E
; Event $008E ends immediately.
Event008EEnd:
  emit SomEndEvent

; Stored End command for event $008F
; Event $008F ends immediately.
Event008FEnd:
  emit SomEndEvent

; Event $0090 ends immediately.
Event0090End:
  emit SomEndEvent

; Event $0091 ends immediately.
Event0091End:
  emit SomEndEvent

; Event $0092 ends immediately.
Event0092End:
  emit SomEndEvent

; Event $0093 ends immediately.
Event0093End:
  emit SomEndEvent

; Event $0094 ends immediately.
Event0094End:
  emit SomEndEvent

; Event $0095 ends immediately.
Event0095End:
  emit SomEndEvent

; Event $0096 ends immediately.
Event0096End:
  emit SomEndEvent

; Event $0097 ends immediately.
Event0097End:
  emit SomEndEvent

; Event $0098 ends immediately.
Event0098End:
  emit SomEndEvent

; Neko service menu: Watcha got? / Not really.
; Event $0099. Merchant prompt asking whether the party wants to see the stock.
Event99NekoServiceMenu:
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
  text SomDialogue, " Need anything?\n("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, "Watcha got?"
  emit SomAppendChoiceColumn, { column = $0F }
  text SomDialogue, "Not really. )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  %SomJumpEvent($0062)
  %SomJumpEvent($0063)
  emit SomEndEvent

; Event $009A ends immediately.
Event009AEnd:
  emit SomEndEvent

; Event $009B ends immediately.
Event009BEnd:
  emit SomEndEvent

; Event $009C ends immediately.
Event009CEnd:
  emit SomEndEvent

; Event $009D ends immediately.
Event009DEnd:
  emit SomEndEvent

; Event $009E ends immediately.
Event009EEnd:
  emit SomEndEvent

; Event $009F ends immediately.
Event009FEnd:
  emit SomEndEvent

; Event $00A0 ends immediately.
Event00A0End:
  emit SomEndEvent

; Event $00A1 ends immediately.
Event00A1End:
  emit SomEndEvent

; Event $00A2 ends immediately.
Event00A2End:
  emit SomEndEvent

; Event $00A3 ends immediately.
Event00A3End:
  emit SomEndEvent

; Event $00A4 ends immediately.
Event00A4End:
  emit SomEndEvent

; Event $00A5 ends immediately.
Event00A5End:
  emit SomEndEvent

; Event $00A6 ends immediately.
Event00A6End:
  emit SomEndEvent

; Event $00A7 ends immediately.
Event00A7End:
  emit SomEndEvent

; Event $00A8 ends immediately.
Event00A8End:
  emit SomEndEvent

; Event $00A9. Jump to event $014E.
Event00A9JumpTo014E:
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Event $00AA. Lighthouse keeper Pecard explains the coral reef and the sunken continent.
EventAAObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm Pecard, caretaker of\nthis lighthouse."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "To the northeast is a\ncoral reef. Under it\nlies a sunken continent."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "The Mana Palace is really\na switch that will refloat\nthe continent!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nThe power of the ancients\nmust have been incredible!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00AB. Jump to event $071C.
Event00ABJumpTo071C:
  %SomJumpEvent(($0700 | ((EventScriptPointersCA[$31C].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomEndEvent

; Event $00AC ends immediately.
Event00ACEnd:
  emit SomEndEvent

; Event $00AD ends immediately.
Event00ADEnd:
  emit SomEndEvent

; Event $00AE. The party reports that a force is holding them back.
Event00AEPartyHeldBackByForce:
  emit SomOpenDialogueWindow
  text SomDialogue, " Some force is\n holding us back!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $00AF ends immediately.
Event00AFEnd:
  emit SomEndEvent

; Event $00B0. Gold City resident introduces the city.
EventB0Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the Empire's Gold\nCity."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B1. Resident remarks that all of Gold Isle is made of gold.
Event00B1GoldIsleMadeOfGold:
  emit SomOpenDialogueWindow
  text SomDialogue, "This whole island is made\nof gold!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $00B2. Resident wonders where King Manmon found the gold.
EventB2Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "Where did King Manmon find\nall this gold?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B3. Resident explains the sealed Light Palace and the missing tower key.
EventB3GoldCityKeyLead:
  emit SomTestStoryRange, { selector = $30, inclusiveBounds = $22 }
  emit SomIncrementStoryNibble, { selector = $30 }
  emit SomOpenDialogueWindow
  text SomDialogue, "King Manmon sealed off the\nLight Palace, at the edge\nof town."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nThe tower key was stolen by\na spy from Tasnica. Caught\nhim in Southtown."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nBut the key was never found!What's in that tower?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B4. Resident complains about Gold City's prices.
EventB4GoldCityCostOfLiving:
  emit SomOpenDialogueWindow
  text SomDialogue, "It's too expensive to live\nhere!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B5. Resident says Gold Isle is sinking and people have moved to Ice Country.
EventB5Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "This island's sinking under\nthe weight of the gold!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Many have left here, and\ngone north to the Ice\nCountry."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B6. Resident identifies King Manmon's home and the first-floor hotel.
EventB6Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "King Manmon lives here.\nThe 1st floor is a hotel."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B7. Guard bars entry to the Golden Tower.
EventB7Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "Beyond is the Golden Tower.\nNo one may enter."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B8. Resident explains that alchemy uses Mana to turn rocks into gold.
EventB8Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "Alchemists can turn rocks\ninto gold using Mana..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "But first you have to learn\nalchemy, don't ya!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00B9. Resident boasts that Gold City is the richest place in the world.
EventB9Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "Ha! This is the world's\nrichest place!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00BA. Visitors say they asked Manmon for gold.
EventBAObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "We came to see if Manmon\ncould give us some gold..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00BB. Resident declares that gold is what matters in life.
EventBBObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "What matters in life is...\nGOLD!!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00BC. Watts explains how he took over an unused place.
EventBCObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:He, he! No one was\n using this place, so..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($023E)
  emit SomEndEvent

; Event $00BD. Merchant starts a greeting and then refuses to deal with the party.
EventBDObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Welcome! What am I saying?\nI don't want to deal with\nyou."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00BE. Resident envies those who moved to the northern resort.
EventBEObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm jealous. Everyone's\nmoved to the resort up\nnorth."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00BF ends immediately.
Event00BFEnd:
  emit SomEndEvent

; Event $00C0. King Manmon claims the gold for himself.
EventC0Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "MANMON:Money...MONEY!\n And it's all MINE!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00C1 ends immediately.
Event00C1End:
  emit SomEndEvent

; Event $00C2 ends immediately.
Event00C2End:
  emit SomEndEvent

; Event $00C3 ends immediately.
Event00C3End:
  emit SomEndEvent

; Event $00C4. Dialogue reacting to the gold's disappearance.
EventC4Script:
  text SomDialogue, "Huh!? All gone?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Stored End command for event $00C5
; Event $00C5. Event00C5End
Event00C5End:
  emit SomEndEvent

; Stored End command for event $00C6
; Event $00C6. Event00C6End
Event00C6End:
  emit SomEndEvent

; Stored End command for event $00C7
; Event $00C7. Event00C7End
Event00C7End:
  emit SomEndEvent

; Stored End command for event $00C8
; Event $00C8. Event00C8End
Event00C8End:
  emit SomEndEvent

; Stored End command for event $00C9
; Event $00C9. Event00C9End
Event00C9End:
  emit SomEndEvent

; Stored End command for event $00CA
; Event $00CA. Event00CAEnd
Event00CAEnd:
  emit SomEndEvent

; Stored End command for event $00CB
; Event $00CB. Event00CBEnd
Event00CBEnd:
  emit SomEndEvent

; Stored End command for event $00CC
; Event $00CC. Event00CCEnd
Event00CCEnd:
  emit SomEndEvent

; Event $00CD. Traveler directs the party through the great forest to the Upper Land.
EventCDObserved:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " The Upper Land is huge!\n Reach it by going through\n the great forest."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $23 }
  %SomCallEvent($00F7)
  %SomJumpEvent($0619)
  emit SomEndEvent

; Event 00CE.
; Event $00CE. 50 GP Cannon Travel menu for Water Palace or Gaia's Navel.
Script00CEPotosFinalExit:
  emit SomTestStoryRange, { selector = $1E, inclusiveBounds = $7F }
  %SomJumpEvent($00D1)
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $00 }
  %SomJumpEvent($00FB)
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent($0408)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Hi! Travel special:\n 50 GP per trip!\n("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, "WaterPalace"
  emit SomAppendChoiceColumn, { column = $0E }
  text SomDialogue, "Gaia'sNavel )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00FD)
  %SomJumpEvent($00FE)
  emit SomEndEvent

; Event $00CF. 50 GP Cannon Travel menu for Potos or Gaia's Navel.
Event00CFCannonPotosOrGaiasNavelMenu:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$008].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
Event0CFOpenLiveMoneyWindow:
  emit SomShowCurrentMoney

; The Cannon Man quotes 50 GP per trip before the destination choice.
Event0CFCannonTravelPricePromptText:
  text SomDialogue, " Howdy!\n 50 GP per trip!\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }

; Potos choice in the first cannon destination column.
Event0CFCannonTravelPotosChoiceText:
  text SomDialogue, "Potos"
  emit SomAppendChoiceColumn, { column = $0A }

; Gaia's Navel choice in the second cannon destination column.
Event0CFCannonTravelGaiaChoiceText:
  text SomDialogue, "Gaia's Navel )"
; The next three commands are cancel, first confirm, and second confirm.
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00EF)
  %SomJumpEvent($00F0)
  emit SomEndEvent

; Event $00D0. 50 GP Cannon Travel menu for Kakkara or Ice Country.
DesertEventD0Observed:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent($0408)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Slap me 50 GP and\n I'll send ya flying!\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Kakkara"
  emit SomAppendChoiceColumn, { column = $0B }
  text SomDialogue, "Ice Country )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00EC)
  %SomJumpEvent($00ED)
  emit SomEndEvent

; Event $00D1. 50 GP Cannon Travel menu for Water Palace or Upper Land.
EventD1Observed:
  emit SomTestStoryRange, { selector = $1E, inclusiveBounds = $77 }
; IncrementStoryNibble in an original bounded event record.
  emit SomIncrementStoryNibble, { selector = $1E }
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent($0408)
  emit SomOpenDialogueWindow
; RequestModalWindowDraw in the original bounded event storage.
  emit SomPresentSuspendedDialogueService
; OpenLiveMoneyWindow in the original bounded event storage.
  emit SomShowCurrentMoney
  text SomDialogue, " 50 GP per trip! Where to?\n("
; ResetChoiceColumns in an original bounded event record.
  emit SomResetChoiceColumns
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "WaterPalace"
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $0F }
  text SomDialogue, "UpperLand )"
; DispatchDialogueChoice in the original bounded event storage.
  emit SomDispatchDialogueChoice
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($00FF)
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($00FD)
  %SomJumpEvent($00CD)
  emit SomEndEvent

; Directory entry $00D2 and the following pointer bound this stored script to 58 bytes.
; Event $00D2. Elder Errand Dialogue
Event00D2ElderErrandDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, " "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! On an errand for\n the Elder?\n Best hurry along!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Shared shaken-nerves dialogue; bartender observed.
; Event $00D3. A resident says the events have left them shaken.
Script00D3PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "Whew!\nMy nerves are shot!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Merchant: the Elder ordered him to sell.
; Event $00D4. Merchant says the Elder ordered him to sell to the party.
Script00D4PotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm only selling you stuff\n'cause the Elder ordered\nit."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Merchant: equip purchased armor.
; Event $00D5. Merchant explains that newly bought armor must be equipped.
Script00D5PotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, "You have to equip new armor\nfor it to protect you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomEraseSuspendedDialogueService
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $00D6 ends immediately.
Event00D6End:
  emit SomEndEvent

; Event $00D7 ends immediately.
Event00D7End:
  emit SomEndEvent

; Event $00D8 ends immediately.
Event00D8End:
  emit SomEndEvent

; Event $00D9 ends immediately.
Event00D9End:
  emit SomEndEvent

; Event $00DA. If RAM_PANDORA_PHANNA_STORY_STAGE is within $09-$0F, jump to event $0305.
; Otherwise jump to event $014E.
EventDAObserved:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent($0305)
  %SomJumpEvent($014E)
  emit SomEndEvent

; Event $00DB. Shopkeeper offers the Buy or Sell menu.
Event00DBShopBuyOrSellPrompt:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$302].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomSetStoryVariable, { selector = $FA, value = $02 }
  emit SomOpenDialogueWindow
  text SomDialogue, " Whoa, a customer. Nothin'\n much here, though."
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$080].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Buy"
  emit SomAppendChoiceColumn, { column = $09 }
  text SomDialogue, "Sell )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00D5)
  %SomJumpEvent($0312)
  %SomJumpEvent($0313)
  emit SomEndEvent

; Event $00DC. Innkeeper offers a bed for 10 GP.
; Kingdom inn greeting and 10-GP fee selection
; Kingdom inn greeting, dialogue and dispatch. Only fee fields and terminator are decoded;
; intervening text/control remains opaque.
KingdomInnGreeting00DC:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent($0321)
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomSetStoryVariable, { selector = $F9, value = $01 }
  emit SomOpenDialogueWindow
  text SomDialogue, " Wanna stay?\n Help yourself to a bed!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Whoa! That'll be 10 GP!\n"
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  text SomDialogue, " ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Phew, okay!"
  emit SomAppendChoiceColumn, { column = $11 }
  text SomDialogue, "Nope! )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($004F)
  %SomJumpEvent($0332)
  %SomJumpEvent($004F)
  emit SomEndEvent

; Event $00DD ends immediately.
Event00DDEnd:
  emit SomEndEvent

; Event $00DE ends immediately.
Event00DEEnd:
  emit SomEndEvent

; Cannon offer: 50 GP, Water Palace or Pandora; no purchase observed.
; Event $00DF. 50 GP Cannon Travel menu for Water Palace or Pandora.
Script00DFWoods:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent($0408)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Air delivery for 50 GP!\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Water Palace"
  emit SomAppendChoiceColumn, { column = $11 }
  text SomDialogue, "Pandora )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00F4)
  %SomJumpEvent($00F5)
  emit SomEndEvent

; Event $00E0. 50 GP Cannon Travel menu for Matango or Kakkara.
EventE0Cannon50GpChoices:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent($0408)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Hey! 50 GP and you're\n outta here!\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Matango"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "Kakkara )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00EA)
  %SomJumpEvent($00EB)
  emit SomEndEvent

; Event $00E1. 50 GP Cannon Travel menu for Matango or Ice Country.
DesertEventE1Observed:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent($0408)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Where ya headed? Your\n choice 50 GP!\n"
  emit SomTestStoryRange, { selector = $93, inclusiveBounds = $12 }
  %SomJumpEvent($00E3)
  text SomDialogue, " ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Matango"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "Ice Country )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00E7)
  %SomJumpEvent($00E8)
  emit SomEndEvent

; Event $00E2. 50 GP Cannon Travel offer to Kakkara Desert.
Event00E2CannonKakkaraFareOffer:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$008].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Helloo! 50 GP'll get ya\n to the Kakkara Desert!\n  ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $04 }
  text SomDialogue, "Nope!"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "Sure! )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00FF)
  %SomJumpEvent($00E6)
  emit SomEndEvent

; Event $00E3. Numbered Cannon Travel choices for Matango, Ice Country, and the Empire.
EventE3Script:
  emit SomClearDialogueWindow
  text SomDialogue, " 1:Matango\n 2:Ice Country\n 3:The Empire"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, " 1 "
  emit SomAppendChoiceColumn, { column = $07 }
  text SomDialogue, " 2 "
  emit SomAppendChoiceColumn, { column = $0B }
  text SomDialogue, " 3 )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($00E7)
  %SomJumpEvent($00E8)
  %SomJumpEvent($00E9)
  emit SomEndEvent

; Event $00E4 ends immediately.
Event00E4End:
  emit SomEndEvent

; Event $00E5. Cannon operator says low gunpowder limits the route to Matango.
Event00E5CannonMatangoGunpowderShortage:
  emit SomOpenDialogueWindow
  text SomDialogue, " Sorry! Not enough\n gunpowder. Matango's my\n limit."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Event $00E6. Cannon operator offers to take the party back.
Event00E6CannonReturnFlightOffer:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Hey, hey! Heading back?\n Leave it to me!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $31 }
  %SomCallEvent($00F7)
  %SomJumpEvent($061F)
  emit SomEndEvent

; Event $00E7. Cannon operator accepts the flight to Matango.
Event00E7CannonAcceptMatangoFlight:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Matango? No problem!\n"
  %SomCallEvent($00FC)
Event0E7CannonTravelRoute:
  emit SomCannonTravel, { route = $2E }
  %SomCallEvent($00F7)
  %SomJumpEvent($061C)
  emit SomEndEvent

; Event script $00E8.
; Event $00E8. Cannon operator warns about the cold in Ice Country.
Script00E8Event:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Don't catch cold in\n the Ice Country!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $2F }
  %SomCallEvent($00F7)
  %SomJumpEvent($061D)
  emit SomEndEvent

; Event $00E9. Cannon operator tells the party to keep a low profile in the Empire.
EventE9Script:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Keep a low profile while\n in the Empire!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $30 }
  %SomCallEvent($00F7)
  %SomJumpEvent($0620)
  emit SomEndEvent

; Event $00EA. Cannon operator wishes the party a safe flight to Matango.
Event00EACannonMatangoSafeFlight:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Matango?\n Have a safe trip!\n"
  %SomCallEvent($00FC)
Event0EACannonTravelRoute:
  emit SomCannonTravel, { route = $2C }
  %SomCallEvent($00F7)
  %SomJumpEvent($061C)
  emit SomEndEvent

; Event $00EB. Cannon operator warns the party against getting stranded.
EventEBKakkaraCannonDestination:
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $00 }
  %SomJumpEvent($00E5)
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Make sure ya don't get\n stranded!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $2D }
  %SomCallEvent($00F7)
  %SomJumpEvent($061F)
  emit SomEndEvent

; Event $00EC. Cannon operator agrees to attempt the long flight to the desert.
DesertEventECObserved:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $1F }
  %SomJumpEvent($00F2)
  emit SomOpenDialogueWindow
  text SomDialogue, " All the way to the desert,\n huh? Well... let's try it.\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $24 }
  %SomCallEvent($00F7)
  %SomJumpEvent($061E)
  emit SomEndEvent

; Event $00ED. Cannon operator mentions the destination's cold weather.
Event00EDCannonColdDestinationWarning:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Gets pretty cold up there.\n"
  %SomCallEvent($00FC)
Event0EDCannonTravelRoute:
  emit SomCannonTravel, { route = $25 }
  %SomCallEvent($00F7)
  %SomJumpEvent($061D)
  emit SomEndEvent

; Event $00EE. Boarding call for the flight to Pandora.
Event00EECannonPandoraBoardingCall:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " All aboard for Pandora!\n"
  %SomCallEvent($00FC)
Event0EECannonTravelRoute:
  emit SomCannonTravel, { route = $27 }
  %SomCallEvent($00F7)
  %SomJumpEvent($0610)
  emit SomEndEvent

; Event $00EF. Boarding call for the flight to Potos.
Event00EFCannonPotosBoardingCall:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow

; Departure line for the selected Potos cannon route.
Event0EFCannonPotosDepartureText:
  text SomDialogue, " Hop aboard for Potos.\n"
  %SomCallEvent($00FC)
Event0EFCannonTravelRoute:
  emit SomCannonTravel, { route = $26 }
  %SomCallEvent($00F7)
  %SomJumpEvent($0610)
  emit SomEndEvent

; Event $00F0. Cannon Travel announcement for Gaia's Navel.
Event00F0CannonGaiasNavelBoardingCall:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow

; Departure line for the selected Gaia's Navel cannon route.
Event0F0CannonGaiaDepartureText:
  text SomDialogue, " Next stop, Gaia's Navel!\n"
  %SomCallEvent($00FC)
Event0F0CannonTravelRoute:
  emit SomCannonTravel, { route = $2A }
  %SomCallEvent($00F7)
  %SomJumpEvent($0705)
  emit SomEndEvent

; Event $00F1. Short Cannon Travel announcement for Pandora.
Event00F1CannonPandoraAnnouncement:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " For Pandora!\n"
  %SomCallEvent($00FC)
Event0F1CannonTravelRoute:
  emit SomCannonTravel, { route = $2B }
  %SomCallEvent($00F7)
  %SomJumpEvent($0613)
  emit SomEndEvent

; Event $00F2. Cannon operator accepts the desert flight and apologizes for the prior attempt.
Event00F2CannonDesertFlightApology:
  emit SomOpenDialogueWindow
  text SomDialogue, " Desert? No problem now.\n Sorry about last time!\n"
  %SomCallEvent((EventScriptPointersC9[$0FC].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomCannonTravel, { route = $32 }
  %SomCallEvent((EventScriptPointersC9[$0F7].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$21F].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomEndEvent

; Event $00F3. Cannon operator accepts the flight to Ice Country.
Event00F3CannonIceCountryFlight:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Ice Country? Okay! See ya!\n"
  %SomCallEvent($00FC)
Event0F3CannonTravelRoute:
  emit SomCannonTravel, { route = $25 }
  %SomCallEvent($00F7)
  %SomJumpEvent($061D)
  emit SomEndEvent

; Event $00F4. Cannon operator wishes the party a good flight to Water Palace.
EventF4Observed:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Water Palace?\n Have a nice flight!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $29 }
  %SomCallEvent($00F7)
  %SomJumpEvent($070E)
  emit SomEndEvent

; Event $00F5. Cannon operator warns that the people of Pandora are in a bad mood.
Event00F5CannonPandoraMoodWarning:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " They're a little moody\n in Pandora...\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $22 }
  %SomCallEvent($00F7)
  %SomJumpEvent($0613)
  emit SomEndEvent

; Event $00F6 ends immediately.
Event00F6End:
  emit SomEndEvent

; Event F7C.
; Event $00F7. Move actor 00, sequence action A2 on actors 01-03, issue party-visibility command
; 05, and return.
EventF7CannonPartyEntry:
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $01, action = $A2 }
  emit SomPlayActorAction, { actorSelector = $02, action = $A2 }
  emit SomPlayActorAction, { actorSelector = $03, action = $A2 }
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomPlayActorAction, { actorSelector = $02, action = $A2 }
  emit SomPlayActorAction, { actorSelector = $03, action = $A2 }
  emit SomTogglePartyVisibility, { opcode = $05 }
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomPlayActorAction, { actorSelector = $03, action = $A2 }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Event $00F8. Cannon Travel refuses the fare because the party has too little money.
Event00F8CannonRejectInsufficientFare:
  emit SomOpenDialogueWindow

; Cannon fare refusal when the party lacks the required money.
Event0F8CannonFareShortfallText:
  text SomDialogue, " Sorry! You need a bit\n more money!\n"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Cannon refusal: walk west to the Water Palace.
; Event $00F9. Cannon operator gives walking directions west to Water Palace.
Script00F9PotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, " Well, if you want to walk\n to the Water Palace, head\n west."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $00FA and the following directory entry bound the message and its command tail.
; Event $00FA. Dont Get Hurt Dialogue
Event00FADontGetHurtDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, " Don't get hurt!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $20 }
  %SomCallEvent($00F7)
  %SomJumpEvent($070E)
  emit SomEndEvent

; Cannon network introduction and Jema's prepaid fare.
; Event $00FB. Cannon Travel brothers introduce their service and offer the Water Palace trip
; Jema paid for.
Script00FBPotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, " Hi!  We, the Cannon Travel\n brothers  are building\n a global network!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Going to the Water Palace?\n Jema's already left. He\n paid your way, too! Hop in!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Thank you!"
  emit SomAppendChoiceColumn, { column = $0F }
  text SomDialogue, "No thanks! )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($00FA)
  %SomJumpEvent($00F9)
  emit SomEndEvent

; Event FCC. Dialogue: " Just slide into the cannon!".
; Event $00FC. Cannon operator tells the party to board and runs the launch sequence.
EventFCCannonLaunchAndArrival:
  text SomDialogue, " Just slide into the cannon!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $48 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $94 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $30 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $CC }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $20 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $8C }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomTogglePartyVisibility, { opcode = $04 }
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomQueueAudioRequest, { command = $02, id = $C8, parameter2 = $00, parameter3 = $CC }
  emit SomPlayActorAction, { actorSelector = $09, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomQueueAudioRequest, { command = $01, id = $19, parameter2 = $0A, parameter3 = $FF }
  emit SomScreenEffect, { mode = $00 }
  emit SomScreenEffect, { mode = $03 }
  emit SomIncrementStoryNibble, { selector = $57 }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $01 }
  emit SomScreenEffect, { mode = $04 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomEndPartySceneHold
  emit SomQueueAudioRequest, { command = $01, id = $1A, parameter2 = $0A, parameter3 = $FF }
  emit SomSetStoryVariable, { selector = $57, value = $00 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $00FD. Cannon operator confirms the Water Palace destination.
Event00FDCannonConfirmWaterPalace:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Water Palace? Leave the\n flying to me!\n"
  %SomCallEvent($00FC)
Event0FDCannonTravelRoute:
  emit SomCannonTravel, { route = $20 }
  %SomCallEvent($00F7)
  %SomJumpEvent($070E)
  emit SomEndEvent

; Event FEC. Dialogue: " Gaia's Navel?\n That's a breeze!\n".
; Event $00FE. Cannon operator confirms the Gaia's Navel destination.
EventFECannonGaiaNavelPayment:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($00F8)
  %SomCallEvent($0797)
  %SomCallEvent($0410)
  emit SomOpenDialogueWindow
  text SomDialogue, " Gaia's Navel?\n That's a breeze!\n"
  %SomCallEvent($00FC)
  emit SomCannonTravel, { route = $21 }
  %SomCallEvent($00F7)
  %SomJumpEvent($0705)
  emit SomEndEvent

; Observed event 00FF.
; Event $00FF. Request modal suspension and end the event.
Script00FFWoods:
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Event 100; adjacent script pointers bound this complete object
; Event $0100. If RAM_MANA_SWORD_STORY_STAGE is within $01-$0F, jump to event $01FF. Otherwise
; jump to event $0400.
IntroEvent0100:
  emit SomTestStoryRange, { selector = $00, inclusiveBounds = $1F }
  %SomJumpEvent($01FF)
  %SomJumpEvent($0400)
  emit SomEndEvent

; Event 0101 observed in the opening/sword sequence; adjacent directory pointers bound this
; owner.
; Event $0101. The boy falls from the log and realizes he cannot climb back up.
Script0101Opening:
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $00, action = $A2 }
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomTogglePartyVisibility, { opcode = $05 }
  emit SomQueueAudioRequest, { command = $02, id = $20, parameter2 = $00, parameter3 = $88 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  %SomCallEvent($005F)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Ouch! Phew..!\n"
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  text SomDialogue, " No way to get back up!\n Now what am I going to do?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0749)
  emit SomEndEvent

; Event 0102 observed in the opening/sword sequence; adjacent directory pointers bound this
; owner.
; Event $0102. The boy reacts in confusion at the waterfall.
Script0102Opening:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $1F }
  %SomJumpEvent($0000)
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, ".."
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "....\n"
  emit SomSetDialogueSegmentControl, { flags = $06 }
  text SomDialogue, "...."
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "...."
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":??"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event 0103 observed in the opening/sword sequence; adjacent directory pointers bound this
; owner.
; Event $0103. The boy pulls the Mana Sword and encounters its ghost.
Script0103Opening:
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $04 }
  text SomDialogue, "...."
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "....\n"
  emit SomSetDialogueSegmentControl, { flags = $05 }
  text SomDialogue, "Remove the sword..."
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  %SomCallEvent($012D)
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Who are you"
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  text SomDialogue, "...and\n what's this sword doing\n here?"
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0748)
  emit SomScreenEffect, { mode = $08 }
  emit SomWriteActorPageByte, { actorSelector = $00, fieldOffset = $90, value = $01 }
  emit SomPlayActorAction, { actorSelector = $00, action = $AD }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Urrrrrrrgh!"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomIncrementStoryNibble, { selector = $10 }
  emit SomRefreshRoomActors
  emit SomIncrementStoryNibble, { selector = $00 }
  emit SomWriteActorPageByte, { actorSelector = $00, fieldOffset = $90, value = $00 }
  text SomDialogue, " Huh!?"
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomCloseDialogueWindow
  emit SomWriteActorPageByte, { actorSelector = $00, fieldOffset = $90, value = $01 }
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Ow! That light...\n so bright I can't see..."
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomIncrementStoryNibble, { selector = $0A }
  emit SomRefreshRoomActors
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  text SomDialogue, "\n Ahhhhh! A g...g...ghost!"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomClearDialogueWindow
  text SomDialogue, "  ..."
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "..."
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomInsertPartyName, { partySlot = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "..."
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "..."
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "\n  It is I "
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "who asked"
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "..."
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "\n  the sword"
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  text SomDialogue, "..."
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomClearDialogueWindow
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":!?"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomDecrementStoryNibble, { selector = $0A }
  emit SomRefreshRoomActors
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  text SomDialogue, "\n Say what?"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, "\n You mean this sword?.."
  emit SomWriteActorPageByte, { actorSelector = $00, fieldOffset = $90, value = $00 }
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomCloseDialogueWindow
  emit SomQueueAudioRequest, { command = $01, id = $18, parameter2 = $04, parameter3 = $FF }
  emit SomIncrementStoryNibble, { selector = $00 }
  emit SomScreenEffect, { mode = $07 }
  %SomCallEvent($0749)
  emit SomOpenDialogueWindow
  %SomCallEvent($073D)
  emit SomQueueAudioRequest, { command = $01, id = $1C, parameter2 = $8A, parameter3 = $0F }
  text SomDialogue, "  The brilliant light is\n  gone in an instant."
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  %SomCallEvent($005F)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":I have to get back!\n"
  emit SomIncrementStoryNibble, { selector = $C1 }
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event 0104 observed in the opening/sword sequence; adjacent directory pointers bound this
; owner.
; Event $0104. The boy identifies the village path and looks for a way through the undergrowth.
Script0104Opening:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $11 }
  %SomJumpEvent($0126)
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $2F }
  %SomJumpEvent($0000)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":The village is this\n way. I have to find\n something to cut through!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event 0105 observed in the opening Potos route; adjacent directory pointers bound this owner.
; Event $0105. The boy is surprised to find a Rabite by the falls.
Script0105Potos:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $3F }
  %SomJumpEvent($0000)
  emit SomHoldPartyControl
  emit SomSetStoryVariable, { selector = $10, value = $03 }
  %SomCallEvent($0748)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Whoa! What's a\n Rabite doing in a place\n like this?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($070E)
  emit SomEndEvent

; Event 0106 observed in the opening/sword sequence; adjacent directory pointers bound this
; owner. Full intro execution and text documented in full-new-game-intro.
; Event $0106. Elliott and Timothy warn the boy about the Elder and the ghost.
Script0106Opening:
  %SomCallEvent($073D)
  emit SomQueueAudioRequest, { command = $01, id = $1C, parameter2 = $4A, parameter3 = $2F }
  %SomCallEvent($078D)
  emit SomHoldPartyControl
  emit SomOpenDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $03 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Hey! "
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  text SomDialogue, "Guys!\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  text SomDialogue, " Wait "
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  text SomDialogue, "up!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C6 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $0C, value = $01 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomTogglePartyVisibility, { opcode = $05 }
  emit SomRefreshRoomActors
  emit SomPlayActorAction, { actorSelector = $00, action = $88 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $00, action = $88 }
  emit SomWaitForActorActions
  text SomDialogue, " Aaaaaah!"
  emit SomLoopActorAction, { actorSelector = $00, action = $9D }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $A0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $80 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELLIOTT:Shh! Be quiet!\n The Elder will find us\n here and he'll be mad!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  text SomDialogue, "TIMOTHY:Yeah. We're not\n supposed to be here.\n There's a ghost around!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $80 }
  emit SomWaitForActorActions
  text SomDialogue, "ELLIOTT:Ha! Do you really\n believe that? People say\n that to scare us!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  text SomDialogue, " But I heard Grandma say\n something about a shiny\n object near the falls."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomLoopActorAction, { actorSelector = $00, action = $80 }
  text SomDialogue, "TIMOTHY:That must be some\n kind of treasure!\n We have to find it!"
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $D0 }
  emit SomLoopActorAction, { actorSelector = $00, action = $88 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Help! I'm falling!"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomClearDialogueWindow
  emit SomSetStoryVariable, { selector = $01, value = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $90 }
  emit SomWaitForActorActions
  text SomDialogue, " Aaahhhh"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $BF }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $BF }
  emit SomPlayActorAction, { actorSelector = $00, action = $A0 }
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $42 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $42 }
  %SomCallEvent($0748)
  text SomDialogue, "hhhhhh!"
  emit SomWaitForActorActions
  emit SomCloseDialogueWindow
  emit SomTogglePartyVisibility, { opcode = $04 }
  emit SomSetStoryVariable, { selector = $01, value = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $05, action = $82 }
  emit SomLoopActorAction, { actorSelector = $06, action = $82 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $82 }
  emit SomTestStoryRange, { selector = $00, inclusiveBounds = $00 }
  %SomJumpEvent($0101)
  emit SomTogglePartyVisibility, { opcode = $05 }
  emit SomEndEvent

; Event 0107 observed in the opening Potos route; adjacent directory pointers bound this owner.
; Event $0107. A resident reports seeing a flash near the falls.
Script0107Potos:
  emit SomOpenDialogueWindow
  text SomDialogue, "Did you see that, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "?\nA minute ago something lit\nup the sky near the falls."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nI have a real bad feeling\nabout this..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event 0108 observed in the opening Potos route; adjacent directory pointers bound this owner.
; Event $0108. A resident tells the boy that the Elder is looking for him.
Script0108Potos:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! The Elder was\nlooking for you. What did\nyou do this time?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Bar entrance warning.
; Event $0109. A resident comments on the unfamiliar man in the village.
Script0109PotosPit:
  emit SomOpenDialogueWindow
  text SomDialogue, "There's a strange guy in\nhere. He looks kinda scary."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event 010A observed in the opening Potos route; adjacent directory pointers bound this owner.
; Event $010A. A resident warns the boy to stop playing with the sword.
Script010APotos:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AF }
  %SomJumpEvent($0116)
  emit SomOpenDialogueWindow
  text SomDialogue, "Hey, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! Stop playing\nwith that sword before you\nhurt someone!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Potos exit guard; pre-banishment warning observed.
; Event $010B. A villager warns that monsters have surrounded Potos.
Script010BPotosBanishment:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AA }
  %SomJumpEvent($011A)
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $BF }
  %SomJumpEvent($011B)
  emit SomOpenDialogueWindow
  text SomDialogue, "Haaaalp! Monsters have\nsurrounded the village.\nSomething's wrong.▼"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nWe'd better stay inside!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Elder confrontation, earthquake, fall and pit dialogue.
; Event $010C. The Elder and the boys discuss the sword before the village attack.
Script010CPotosPit:
  emit SomSetStoryVariable, { selector = $10, value = $05 }
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! You're not\n hurt! They just told me\n what happened."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $4E }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "ELLIOTT:I thought you were\n a goner!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "TIMOTHY:I told you it was\n stupid to bring someone\n like HIM along!"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $C0 }
  text SomDialogue, "ELDER:You idiots! Weren't\n you told not to go there?"
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $42 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELDER:Huh? "
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!\n What's that you have?\n ...Oh, no! It couldn't be!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  text SomDialogue, "ELLIOTT:Cool! Did you find\n the treasure?\nTIMOTHY:Way to go!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nELDER:What have you done?!\n How could YOU have pulled\n out the Mana Sword?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It's impossible!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "TIMOTHY:THE Mana Sword?!\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  text SomDialogue, " Legend has it that our\n village is finished..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  text SomDialogue, "ELDER:..If the sword is\n removed.\n And here it is!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  text SomDialogue, " It is said that the Mana\n Sword has been protecting\n our village from disaster."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "ELLIOTT:So that's it!\n That's why all the monsters are attacking us now!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  %SomCallEvent($005F)
  text SomDialogue, " How could an outsider like\n you yank out the sword and\n bring doom to us all!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0787)
  emit SomPlayActorAction, { actorSelector = $00, action = $8C }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomWaitForActorActions
  %SomCallEvent($0787)
  emit SomPlayActorAction, { actorSelector = $00, action = $8C }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Hey! Stop it!\nELLIOTT:YOU did it!"
  %SomCallEvent($0787)
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $44 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $D8 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $56 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "ELLIOTT:It's your fault!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $D8 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $58 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $52 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $58 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $44 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "ELLIOTT:You!\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Please, stop!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0785)
  emit SomScreenEffect, { mode = $02 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomScreenEffect, { mode = $08 }
  emit SomGatherOtherPartyActors
  emit SomOpenDialogueWindow
  text SomDialogue, "  Waaah!  Earthquake!.."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomScreenEffect, { mode = $03 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $E0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $10 }
  %SomCallEvent($0798)
  %SomCallEvent($0748)
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomReloadMapPieces
  emit SomRefreshRoomActors
  emit SomPlayActorAction, { actorSelector = $00, action = $AE }
  emit SomWaitForActorActions
  emit SomTogglePartyVisibility, { opcode = $04 }
  emit SomOpenDialogueWindow
  text SomDialogue, "  Aaaaaaah..."
  emit SomCloseDialogueWindow
  emit SomScreenEffect, { mode = $04 }
  emit SomScreenTint, { mode = $06, targetRgbFlags = $0000 }
  emit SomWaitForActorActions
  emit SomChangeRoom, { opcode = $18, exitIdLow = $8D }
  emit SomTogglePartyVisibility, { opcode = $05 }
  emit SomIncrementStoryNibble, { selector = $FF }
  emit SomOpenDialogueWindow
  text SomDialogue, "ELLIOTT:Help! A m...monster!"
  %SomCallEvent($07C4)
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForActorActions
  text SomDialogue, " You have a sword, don't\n you? Use it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "MAN:Hey! Can you hear me?\n Watch how the monster\n moves before attacking!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $0B, value = $01 }
  emit SomDecrementStoryNibble, { selector = $FF }
  emit SomEndPartySceneHold
  emit SomEndEvent

; Event $010D. Issue movement FF to actors 04-08, wait for their actions, and return.
Event010DMoveActors04Through08ThenWait:
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $FF }
  emit SomWaitForActorActions
  emit SomReturnFromCall
  emit SomEndEvent

; Timothy: Elder summons reminder.
; Event $010E. Timothy tells the boy to leave.
Script010EPotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "TIMOTHY:Get going!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Bartender.
; Event $010F. A resident asks what happened after seeing Elliott nearly faint.
Script010FPotosPit:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $49 }
  %SomJumpEvent($00D3)
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AF }
  %SomJumpEvent($0115)
  emit SomOpenDialogueWindow
  text SomDialogue, "Oh, it's you, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ".\nElliott was pale and about\nto faint. What happened?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Bar woman.
; Event $0110. A resident wonders why a knight has come to the village.
Script0110PotosPit:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AF }
  %SomJumpEvent($0118)
  emit SomOpenDialogueWindow
  text SomDialogue, "That guy seems to be a\nknight from somewhere.\nWhat's he doing here?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Silent man.
; Event $0111. The man responds with silence.
Script0111PotosPit:
  emit SomOpenDialogueWindow
  text SomDialogue, "MAN: ..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Mantis defeat: pull-up dialogue and Elliott's scream; continuation through Jema's departure is
; observed in the Potos follow-up.
; Event $0112. Jema helps the boy out and explains why the sword was drawn.
Script0112MantisFight:
  %SomCallEvent($0501)
  emit SomSetStoryVariable, { selector = $0B, value = $02 }
  emit SomOpenDialogueWindow
  text SomDialogue, "MAN:You did it!\n Wait there, I'll pull\n you up."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomQueueAudioRequest, { command = $01, id = $14, parameter2 = $00, parameter3 = $FF }
  emit SomSetStoryVariable, { selector = $10, value = $07 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $8E }
  emit SomOpenDialogueWindow
  text SomDialogue, "ELLIOTT:Waaaaaah!!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $3F }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $3F }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $0C }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $81 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "MAN:That appears to be the\n real Mana Sword.\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Huh? What?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMAN:It is supposed to be\n pulled out by a knight in\n times of great trouble."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Problem is, you're too\n young! Something must have\n happened to the Mana Sword."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Here! It's yours!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "MAN:Sorry, but the sword is\n losing its power, and must\n be re-energized!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Only the person who pulled\n it free can do that.\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What should I do?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMAN:Visit Sage Luka in the\n Water Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " She's been protecting these lands for over 200 years.\n Listen to her advice."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $78 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $FF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $78 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "TIMOTHY:"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! The Elder\n wants you in his house!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "MAN:Well, I have to be off.\n Oh, my name is Jema."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "JEMA:I'll wait for you\n inside the Water Palace!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomLoopActorAction, { actorSelector = $05, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomSetStoryVariable, { selector = $10, value = $09 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Elder-house entry routing: CF10=9 calls banishment event 04E6
; Event $0113. If RAM_POTOS_STORY_STAGE is within $0A-$0F, jump to event $0000. Otherwise jump
; to event $04E6.
Script0113PotosBanishment:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AF }
  %SomJumpEvent($0000)
  %SomJumpEvent($04E6)
  emit SomEndEvent

; Elder's repeatable apology; CF09=1 continues to farewell event 04E7, which advances CF09 to 2.
; Event $0114. The Potos Elder apologizes for being unable to help the boy he raised.
Script0114PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:I took you in and\n I raised you. But there's\n nothing I can do to help."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Please forgive me."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomTestStoryRange, { selector = $09, inclusiveBounds = $11 }
  %SomJumpEvent($04E7)
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Male villager: southeast exit.
; Event $0115. A resident directs the boy to the southeast exit.
Script0115PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "Use the south-east exit.\nGo now before something\nelse happens!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Female villager: please leave.
; Event $0116. A resident blames the boy for Potos being in danger and asks him to leave.
Script0116PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "We're in danger as long as\nyou're here.\nPlease leave!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Elderly villager: foreboding.
; Event $0117. A resident recognizes the source of their earlier foreboding.
Script0117PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "So that's why I felt\nsomething awful was going\nto happen!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Female villager: blame.
; Event $0118. A resident expresses sadness but blames the boy.
Script0118PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "I feel sad, but there's\nnothing I can do.\nIt's YOUR fault!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Basement girl: farewell.
; Event $0119. A resident says goodbye as the boy prepares to leave.
Script0119PotosBanishment:
  emit SomOpenDialogueWindow
  text SomDialogue, "Heading out? See you later!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Exit guard: readiness choice.
; Event $011A. A resident asks whether the boy has everything he needs before leaving.
Script011APotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, "Have everything you need?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($011D)
  %SomJumpEvent($011C)
  %SomJumpEvent($011D)
  emit SomEndEvent

; Exit guard: banishment confirmation.
; Event $011B. The boy is formally banished from Potos.
Script011BPotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, "You are hereby banished fromPotos village.\nNow, get out of here!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $BF }
  %SomJumpEvent($0000)
  emit SomSetStoryVariable, { selector = $10, value = $0B }
  emit SomEndEvent

; Exit guard escorts the boy outside the village entrance
; Event $011C. Sequence movement commands for actors 00 and 04 with waits, then jump to event
; 011B.
Script011CPotosFinalExit:
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $64 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $88 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $78 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $24 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  %SomJumpEvent($011B)
  emit SomEndEvent

; Exit guard: finish business before leaving.
; Event $011D. A resident urges the boy to finish his business in Potos.
Script011DPotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, "Hurry up and finish your\nbusiness here."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $011E. Jump to event $0000 if RAM_WATER_SEED_POST_RECOVERY_STAGE is $00. Otherwise end.
Event011ETestWaterSeedPostRecovery:
  emit SomTestStoryRange, { selector = $50, inclusiveBounds = $00 }
  %SomJumpEvent((EventScriptPointersC9[$000].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomEndEvent

; Goblin rescue trigger $011F. Two story-gated jumps
; Event $011F. After Water Palace stage $0A, trigger the goblin capture if the Girl rescue is
; still incomplete.
; Two story-range tests with conditional jumps, then end; script $011F.
GoblinRescueTrigger011F:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $0A }
  %SomJumpEvent($0000)
  emit SomTestStoryRange, { selector = $2E, inclusiveBounds = $00 }
  %SomJumpEvent($04E8)
  emit SomEndEvent

; The predicate, existing typed jump and following dialogue share one event directory slot.
; Event $0120. Dyluck Departure
Event0120DyluckDeparture:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $00 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$12F].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "SOLDIER:Major Dyluck!\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  text SomDialogue, " All set!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  text SomDialogue, "Dyluck:Right! Let's go!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $01 }
  %SomCallEvent($010D)
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  %SomCallEvent($010D)
  %SomCallEvent($010D)
  %SomCallEvent($010D)
  %SomCallEvent($010D)
  %SomCallEvent($0793)
  emit SomSetStoryVariable, { selector = $11, value = $02 }
  emit SomDecrementStoryNibble, { selector = $01 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0121. Dyluck Mission Dialogue
Event0121DyluckMissionDialogue:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $1F }
  %SomJumpEvent($0120)
  emit SomOpenDialogueWindow
  text SomDialogue, "That's Major Dyluck."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "This mission will be full\nof danger. But we'll do our\nbest!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $11, value = $01 }
  emit SomEndEvent

; Keep the verified jump asset between this predicate and its dialogue suffix.
; Event $0122. Elinee Castle Whip Advice
Event0122ElineeCastleWhipAdvice:
  emit SomTestStoryRange, { selector = $54, inclusiveBounds = $1F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$120].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "We need a whip to go throughthe short cut to the castle\nof Elinee, the witch."
  emit SomSetStoryVariable, { selector = $54, value = $01 }
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0123. Jema Lets Go Dialogue
Event0123JemaLetsGoDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:Let's go, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $00 }
  %SomCallEvent(($0200 | ((EventScriptPointersC9[$209].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomSetStoryVariable, { selector = $54, value = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $10 }
  emit SomWaitForActorActions
  %SomCallEvent($078F)
  emit SomSetStoryVariable, { selector = $11, value = $03 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Palace approach event 0124: sound 07D2, CF11 in 4.15 jumps 06F4. Captured CF11=13 bypasses
; unrecorded movement 32 04 3F, wait 08, increment CF11, refresh NPCs 09 and jump 06F4. Bytes 09
; 16 F4 are two commands, not reverse gathering.
; Event $0124. Call event 07D2, test story byte 11, move actor 04, increment the byte and
; refresh actors.
WaterPalaceEvent124Observed:
  %SomCallEvent($07D2)
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $4F }
  %SomJumpEvent($06F4)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $11 }
  emit SomRefreshRoomActors
  %SomJumpEvent($06F4)
  emit SomEndEvent

; Event $0125. Test story byte 11, sequence actor 00 and 04 movements, increment that byte and
; refresh actors.
Event0125AdvanceStory11AndMoveActors:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $5F }
  %SomJumpEvent((EventScriptPointersC9[$000].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $FF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $FF }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $FF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomIncrementStoryNibble, { selector = $11 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0126. The boy decides he can cut through with the sword.
; Stored event $0126 entry selected by the bank C9 event cursor loader. Stored ROM field
; verified against its original reader or independently bounded layout.
Event0126BoyOffersToCutThrough:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":I can cut through\n with this sword!"
  emit SomIncrementStoryNibble, { selector = $10 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0127. Jema Luka Reunion
Event0127JemaLukaReunion:
  emit SomIncrementStoryNibble, { selector = $A6 }
  %SomCallEvent($0791)
  %SomCallEvent($078C)
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $3C }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomDecrementStoryNibble, { selector = $01 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":So? Now what?\n"
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  text SomDialogue, " Hey, you, where's Luka?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $3C }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $AE }
  text SomDialogue, "JEMA:Hey! How rude!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $00 }
  text SomDialogue, " Luka, it's nice to see you\n again."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $44 }
  text SomDialogue, "LUKA:Ha ha ha...welcome!\n"
  emit SomLoopActorAction, { actorSelector = $00, action = $A4 }
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What? You mean this\n girl is 200 years old?"
  emit SomSetStoryVariable, { selector = $A6, value = $00 }
  emit SomReloadMapPieces
  emit SomSetStoryVariable, { selector = $11, value = $08 }
  emit SomRefreshRoomActors
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0128. Test story byte 11, conditionally jump to event 071D, and set its low nibble to 7
; on the remaining path.
WaterPalaceEvent128Observed:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $7F }
  %SomJumpEvent($071D)
  emit SomSetStoryVariable, { selector = $11, value = $07 }
  emit SomEndEvent

; Event $0129 ends immediately.
Event0129End:
  emit SomEndEvent

; Event $012A ends immediately.
Event012AEnd:
  emit SomEndEvent

; The Girl's Goblin rescue moves actors $08-$0C with the first five-direction set.
; Event $012B. Issue movements to actors 08-0C and return.
; Script $012B: five three-byte movement commands, return and end.
PotSceneMotion012B:
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $50 }
  emit SomMoveOrFaceActor, { actorSelector = $09, directionAndDuration = $50 }
  emit SomMoveOrFaceActor, { actorSelector = $0A, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $0B, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $10 }
  emit SomReturnFromCall
  emit SomEndEvent

; The Girl's Goblin rescue moves actors $08-$0C with the opposite five-direction set.
; Event $012C. Issue alternate movements to actors 08-0C and return.
; Script $012C: inverse directions for the same five scene actors, return and end.
PotSceneMotion012C:
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $09, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $0A, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $0B, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $50 }
  emit SomReturnFromCall
  emit SomEndEvent

; Boy-saving scene helper $012D. Four face-only turns with waits
; Event $012D. Sequence actor 00 movements separated by timed waits, then return.
; Script $012D: four face-only movement/wait pairs, return and end.
BoyFaceWait012D:
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $012E. Jump to event $0588.
Event12EObserved:
  %SomJumpEvent($0588)
  emit SomEndEvent

; Event $012F. Pandoran soldier explains that the troops came to fight Elinee.
Event012FPandoraSoldiersSentToFightElinee:
  emit SomOpenDialogueWindow
  text SomDialogue, "We came from Pandora to\nfight Elinee, the witch in\nthe Haunted Forest!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0130. Luka recognizes the Mana Sword when the boy arrives.
WaterPalaceEvent130LukaHealSaveAndWaterfallAdvice:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $99 }
  %SomJumpEvent($0132)
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $AA }
  %SomJumpEvent($0133)
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $BF }
  %SomJumpEvent($0134)
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:My, my...looks like\n you have the Mana Sword!\n How interesting. Ho ho ho!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $0131. Test story byte 11, sequence actor 00 movements and screen effect 08, then jump
; to event 04E9.
Event0131MoveBoyAndJump04E9:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $9F }
  %SomJumpEvent($0135)
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomScreenEffect, { mode = $08 }
  %SomJumpEvent($04E9)
  emit SomEndEvent

; Event $0132. Initialize movement commands for actors 05-0C and 00, wait, then apply screen
; effect 08 and jump to event 04EA.
Event0132MoveActorsAndJump04EA:
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $09, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $0A, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $0B, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomScreenEffect, { mode = $08 }
  %SomJumpEvent($04EA)
  emit SomEndEvent

; Event $0133. Luka Sword Fortress Choice Dialogue
Event0133LukaSwordFortressChoiceDialogue:
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomScreenEffect, { mode = $08 }
  emit SomPlayActorAction, { actorSelector = $00, action = $8C }
  emit SomSetStoryVariable, { selector = $0A, value = $00 }
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ", what are you\n so scared of?\n("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, "The Sword"
  emit SomAppendChoiceColumn, { column = $0D }
  text SomDialogue, "The Fortress )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($0200)
  %SomJumpEvent($0203)
  emit SomEndEvent

; Event $0134. Luka restores the party and offers to save the game.
WaterPalaceEvent134ObservedPart0:
  emit SomTestStoryRange, { selector = $1B, inclusiveBounds = $13 }
  %SomJumpEvent($013C)
  emit SomSetStoryVariable, { selector = $FD, value = $00 }
  emit SomSetStoryVariable, { selector = $FE, value = $02 }
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $C3, inclusiveBounds = $00 }
  %SomCallEvent($013A)
  text SomDialogue, "LUKA:I'll restore you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"

; C1E8F1 fetches 24 1B to call script 041B, then fetches 2F 84 at the saved return address after
; HP/status recovery completes.
LukaCallHealingAndRestoreMp:
  %SomCallEvent($041B)
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $84 }

WaterPalaceEvent134ObservedPart2E:
  text SomDialogue, "Want to save the game?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0136)

; C1E8F1 fetches 1F 06 here; the native branch passes current map exit 0097 to the save menu.
LukaOpenSaveMenu:
  emit SomRunSystemOperation, { operation = $06 }

WaterPalaceEvent134ObservedPart5A:
  %SomJumpEvent($0136)
  emit SomEndEvent

; Event $0135. Jema Studies Mana Dialogue
Event0135JemaStudiesManaDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:Once I was one of\n Luka's followers."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I studied the power of\n Mana, which sustains\n eveything in this world."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Give directions through Pandora to Gaia's Navel and the Underground Palace.
; Event $0136. Luka directs the party through Pandora to the Underground Palace.
WaterPalaceEvent136Observed:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $CC }
  %SomJumpEvent($0137)
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $DD }
  %SomJumpEvent($0138)
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $EE }
  %SomJumpEvent($013F)
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:First, head for Gaia's\n Navel like Jema said. Look\n for the Underground Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, " To reach Gaia's Navel head\n south through the realm of\n Pandora."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0137. Luka warns that the Underground Palace Seed is growing weak.
Event0137LukaWarnsOfWeakeningPalaceSeed:
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:The power of the seed\n in the Underground Palace\n is growing weak. Hurry!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0138. Luka sends the party to find Undine behind the waterfall.
WaterPalaceEvent138Observed:
  emit SomTestStoryRange, { selector = $A9, inclusiveBounds = $2F }
  %SomJumpEvent($0139)
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:Undine, the Elemental\n of water, lives in a cave\n behind a waterfall."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It's east of the steps\n leading to this palace.\n You've got to find her!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Her seal on this palace\n has failed, and I fear\n she is in great danger!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0139. Luka explains how Undine's power can stop the lava and activate an Orb.
Event0139LukaExplainsUndineAndLava:
  emit SomTestStoryRange, { selector = $18, inclusiveBounds = $8F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$13B].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:Use Undine's power to\n stop the lava in the\n underground palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Crystal Orbs are made to\n respond or react to an\n Elemental's power."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $013A. Luka Spear Award
Event013ALukaSpearAward:
  text SomDialogue, "LUKA:Take this Spear with\n you. Mana Guardians used\n it long ago."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event013ALineBreakBeforeSpearAward:
  text SomDialogue, "\n"

; Luka's event gives the Spear and increments its weapon acquisition and orb progression nibble at
; $7ECFC3.
; C1E8F1 fetches 1E 9B then 29 C3: spear rank/owner FF to 00 and existing spear capacity low nibble
; 0 to 1.
LukaAwardSpearAndAdvanceStory:
  emit SomGiveItem, { itemId = $9B }
  emit SomIncrementStoryNibble, { selector = (RAM_MAXIMUM_WEAPON_ORBS + $03) & $FF }
Event013AReceivedSpearMessage:
  text SomDialogue, "\n  Received Spear!"
  emit SomQueueAudioRequest, { command = $01, id = $2F, parameter2 = $0A, parameter3 = $FF }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomQueueAudioRequest, { command = $01, id = $1D, parameter2 = $1B, parameter3 = $8F }
  emit SomClearDialogueWindow
Event013ASpearGrowthGuidance:
  text SomDialogue, " It will grow and regain\n it's power just like your\n Mana Sword."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
Event013AWeaponSearchGuidance:
  text SomDialogue, " There must be more weapons\n like this spear in the\n world. Find them!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Event $013B. Luka worries that Jema has not returned from Pandora.
Event013BLukaWorriesAboutJema:
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:Jema has not returned\n from Pandora yet. Something must have happened to him!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $013C. Luka reports the Water Seed theft and sends the party toward Gaia's Navel.
Event13CLukaStolenWaterSeedWarning:
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:The Mana Seed of Water\n was stolen! I couldn't do\n anything about it."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n They must have done it\n when Undine was in danger\n and out of power."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n The water tells me they\n took it to Gaia's Navel,\n or...deeper."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I don't think they are\n from the Empire. Please!\n Hurry and bring it back!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $013D. Luka asks the party to restore the Seed's seal with the sword.
Event13DResealWaterSeed:
  emit SomTestStoryRange, { selector = $90, inclusiveBounds = $01 }
  %SomJumpEvent($013E)
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:Now! Use your sword to\n restore the seal put on\n the seed!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $013E. Luka tells the party to find Sage Joch, reactivate the Seeds, and revive the Mana
; Sword.
Event13ELukaManaSeedGuidance:
  emit SomTestStoryRange, { selector = $1E, inclusiveBounds = $7F }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($0134)
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:Pure evil seeks the\n seed now. You must hurry\n and revive the Mana Sword."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Go to the Lofty Mountains\n and see Sage Joch to learn\n about real courage."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Then go to all eight of\n the world's palaces and\n reactivate all the seeds!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n You will be able to receive Mana power from the seeds\n once you reactivate them!"
  emit SomSetStoryVariable, { selector = $1E, value = $07 }
  emit SomSetStoryVariable, { selector = $A4, value = $01 }
  emit SomReloadMapPieces
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $013F. Luka tells the party never to lose hope.
Event013FLukaEncouragesParty:
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA:You must never lose\n hope!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0140. Pandora's guard enforces the ban on admitting outsiders.
Event0140PandoraGuardBarsOutsiders:
  emit SomOpenDialogueWindow
  text SomDialogue, "You're a stranger!\nAn official notice says we\ncan't allow outsiders in!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0141. A resident says the ordeal felt like a dream.
Event0141PandoraOrdealFeltLikeDream:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $08 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "Feels like I just had\na dream..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0142. A resident thanks the party.
Event0142ResidentThanksParty:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $08 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "Thank you very much!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0143. A resident reacts sharply to the party's chatter and refuses to continue the
; conversation.
Event143Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "......\n"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "Don't you ever shut up?"
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $08 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($05FF)
  text SomDialogue, "\nI don't want to talk to you!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0144. A resident thanks the party after everyone returns to normal.
Event144Observed:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $08 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($015E)
  emit SomOpenDialogueWindow
  text SomDialogue, "Everyone's back to normal.\nThank you!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0145. A resident identifies the building as Pandora's castle.
Event145Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is Pandora's castle."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Phanna Disappears.
; Event $0146. The Girl tries to speak to Phanna before the party heads for the ruins.
Event146PhannaDisappears:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Huh? Phanna!\n What's the matter?\nPHANNA:......"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $A8, inclusiveBounds = $00 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($0000)
  emit SomSetStoryVariable, { selector = $12, value = $07 }
  emit SomRefreshRoomActors
  %SomCallEvent($0793)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":She disappeared!"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, "\n Let's check out the ruins\n down there!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0147. Pandora's guard admits the party and directs them to Jema in the castle.
Event0147PandoraGuardDirectsPartyToJema:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is Pandora.\n"
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $8F }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  text SomDialogue, "I was told to let you pass\nthrough if you arrived."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nSir Jema of Tasnica is in\nthe castle with our King."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Oh, and I wouldn't talk to\nthe people in the town."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0148. House attendant directs the party upstairs to Elman and his daughter.
Event0148HouseAttendantDirectsPartyToElman:
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $11 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14D].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $02 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14C].offset - EventScriptPointersC9[$100].offset) / 2)))

; A Pandora household line directs the party upstairs to the master and his daughter.
Event148PandoraHouseUpstairsDirectionsText:
  text SomDialogue, "The master and his daughter\nare upstairs."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0149. Elman remains silent during the house conversation.
Event0149ElmanSilentGreeting:
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $11 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$15A].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow

; Elman speaker prefix immediately before the inserted party name.
Event149ElmanGreetingSpeakerText:
  text SomDialogue, "ELMAN:"
  emit SomInsertPartyName, { partySlot = $01 }

; Ellipsis after the inserted party name in Elman's greeting.
Event149ElmanGreetingPauseText:
  text SomDialogue, "..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $014A. The Girl says her father had Dyluck sent to lead the attack on Elinee.
Event014AGirlExplainsDyluckExpedition:
  emit SomOpenDialogueWindow

; The Girl explains that her father asked the king to have Dyluck lead the expedition.
Event14AGirlDyluckExpeditionNewsText:
  text SomDialogue, "GIRL:Dad asked the king to\n make Dyluck lead the way \n to the witch's forest!"
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $44 }
  emit SomIncrementStoryNibble, { selector = $12 }
  emit SomRefreshRoomActors
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $014B. The Girl resolves to look for Dyluck herself.
Event014BGirlResolvesToFindDyluck:
  emit SomOpenDialogueWindow

; The Girl declares she will leave to find Dyluck herself.
Event14BGirlLeavesToFindDyluckText:
  text SomDialogue, "GIRL:I can't stand this!\n I'm going to find Dyluck\n all by myself!"
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $33 }
  emit SomIncrementStoryNibble, { selector = $12 }
  emit SomRefreshRoomActors
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; A household line says the master and his daughter are at the castle arranging her marriage.
; Event $014C. House attendant says Elman and his daughter are at the castle arranging her
; marriage.
Event14CPandoraHouseMarriageArrangementText:
  text SomDialogue, "The master and his daughter\nare at the castle arranging\nher marriage."
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $13 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $014D. House attendant asks the Girl about her intended husband.
Event014DHouseAttendantAsksAboutMarriage:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $6F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$15C].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow

; The household welcomes the Girl back and asks about her intended husband.
Event14DPandoraHouseMarriageReturnQuestionText:
  text SomDialogue, "Oh, you're back!\nHow did you like your\nhusband to be, miss?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Pandora Silence.
; Event $014E. Silent response from a Pandora resident.
Event14EPandoraSilence:
  emit SomOpenDialogueWindow
  text SomDialogue, " ......"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $014F ends immediately.
Event014FEnd:
  emit SomEndEvent

; Event $0150. A resident says they must protect their family whatever happens.
Event150Observed:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $08 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($014E)
  emit SomOpenDialogueWindow
  text SomDialogue, "No matter what happens,\nI have to protect my family!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0151. A resident says they oppose war for the children's sake.
Event151Observed:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $08 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($014E)
  emit SomOpenDialogueWindow
  text SomDialogue, "For the sake of the\nchildren, I don't want war."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0152. Lost Child Asks For Parents Dialogue
Event0152LostChildAsksForParentsDialogue:
Event152Observed = Event0152LostChildAsksForParentsDialogue
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent($015D)
  emit SomOpenDialogueWindow
  text SomDialogue, "Waaaah! What's happened\nto Mama and Papa?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0153. Lost Child Seeks Parents Dialogue
Event0153LostChildSeeksParentsDialogue:
Event153Observed = Event0153LostChildSeeksParentsDialogue
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent($015D)
  emit SomOpenDialogueWindow
  text SomDialogue, "Help my Mama and Papa!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0154. A resident refuses to discuss what is happening.
Event0154ResidentRefusesToDiscussTrouble:
  emit SomOpenDialogueWindow
  text SomDialogue, "Why are you talking to me?\nI don't know anything!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0155. A resident worries that both Grandma and Phanna have changed.
Event0155GrandmaAndPhannaHaveChanged:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $78 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$158].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$177].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "Grandma has grown senile\nand won't say a thing."
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $05 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomClearDialogueWindow
  text SomDialogue, "Now my granddaughter Phanna\nis acting funny too!\nWhat's wrong with them?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0156. A resident asks the party to help Phanna.
Event0156ResidentAsksPartyToHelpPhanna:
  emit SomOpenDialogueWindow
  text SomDialogue, "Oh, my dear Phanna...\nHelp her, please!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0157. A resident links the strange behavior to gatherings at the southern ruins.
Event0157ResidentBlamesSouthernRuins:
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $11 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$159].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "Some people are gathering\nat the ruins south of this\ntown."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nOdd things have been\nhappening ever since!\nGrandma goes there..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0158. A resident reports Grandma and Phanna missing and suspects the ruins.
Event0158GrandmaAndPhannaMissing:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the pits. Both\nGrandma and Phanna are gone!Could they be at the ruins?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0159. Phanna and the Girl discuss whether Dyluck has returned safely.
Event0159GirlAndPhannaDiscussDyluck:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Hi, Phanna!\nPHANNA:Oh! "
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Is Dyluck back yet?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Oh, I'm sure he's fine.\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Yes, I hope so."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $015A. The Girl tells Elman she will stay away until she finds Dyluck.
Event015AGirlRefusesToReturnWithoutDyluck:
  emit SomOpenDialogueWindow

; Elman speaker prefix before the name insertion in his return greeting.
Event15AElmanReturnSpeakerText:
  text SomDialogue, "ELMAN:"
  emit SomInsertPartyName, { partySlot = $01 }

; Elman welcomes the Girl back after the name insertion.
Event15AElmanWelcomesGirlBackText:
  text SomDialogue, "!\n You're back!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }

; The Girl refuses to return until she finds Dyluck.
Event15AGirlRefusesToReturnWithoutDyluckText:
  text SomDialogue, ":Dad! I'm not coming\n back until I find Dyluck!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $015B ends immediately.
Event015BEnd:
  emit SomEndEvent

; Event $015C. House attendant says Elman has been moping since his daughter left.
Event015CHouseAttendantWorriesAboutElman:
  emit SomOpenDialogueWindow

; The household tells the Girl the master has been moping since she left.
Event15CPandoraHouseElmanWorryText:
  text SomDialogue, "The master has been moping\nabout ever since you took\noff, miss."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $015D. A child says both parents have returned to normal.
Event15DObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Papa and Mama are back to\nnormal!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $015E. A resident says the affected townspeople have lost the will to live.
Event015ETownspeopleLoseWillToLive:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is awful! It's as\nthough they've lost their\nwill to live!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Ruins Entrance.
; Event $015F. Test story byte 1A, call event 07D7 and test the byte again before the event
; jump.
Event15FRuinsEntrance:
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $8F }
  %SomJumpEvent($0714)
  %SomCallEvent($07D7)
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $11 }
  %SomJumpEvent($0168)
  emit SomEndEvent

; Event $0160. Jump to event $014E.
Event0160JumpTo014E:
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Event $0161. Jump to event $014E.
Event0161JumpTo014E:
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Event $0162. Jump to event $014E.
Event0162JumpTo014E:
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Ruins Resident.
; Event $0163. Jump to event $014E.
Event163RuinsResident:
  %SomJumpEvent($014E)
  emit SomEndEvent

; Event $0164. Jump to event $014E.
Event0164JumpTo014E:
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Ruins Resident.
; Event $0165. Jump to event $014E.
Event165RuinsResident:
  %SomJumpEvent($014E)
  emit SomEndEvent

; Event $0166. Jump to event $014E.
Event0166JumpTo014E:
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$14E].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Phanna Leaves Entrance Hall.
; Event $0167. Phanna resists help and disappears into the crowd at the ruins.
Event167PhannaLeavesEntranceHall:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomScreenEffect, { mode = $08 }
  text SomDialogue, "PHANNA:..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ". I'm going\n on a one-way trip!\n Pretty neat, huh?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Come on, Phanna!\n Snap out of it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "PHANNA:Shaddap!"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0787)
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $80 }
  emit SomPlayActorAction, { actorSelector = $02, action = $8C }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "\n Stop bothering me!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $12 }
  emit SomRefreshRoomActors
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Phanna!"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, " Phanna!\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, " Hey, you! Make room!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0787)
  emit SomPlayActorAction, { actorSelector = $02, action = $82 }
  %SomCallEvent($0787)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $3F }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $40 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Unless we hurry,\n Phanna's a goner.\n Dyluck's probably here too!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Ruins Watch Out.
; Event $0168. The party warns of immediate danger.
Event168RuinsWatchOut:
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomHoldPartyControl
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Watch out!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0169. Locked-door message at the ruins.
Event0169RuinsDoorLocked:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  %SomCallEvent((EventScriptPointersC9[$060].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomOpenDialogueWindow
  text SomDialogue, "  The door is locked!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $016A. If RAM_PANDORA_RUINS_STORY_STAGE is within $00-$07, jump to event $0169.
; Otherwise load map exit $031.
Event016AGateRuinsExit031OnStoryStage:
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $07 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$169].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomChangeRoom, { opcode = $18, exitIdLow = $31 }
  emit SomEndEvent

; Event $016B. If RAM_PANDORA_RUINS_STORY_STAGE is within $00-$07, jump to event $0169.
; Otherwise load map exit $033.
Event016BGateRuinsExit033OnStoryStage:
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $07 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$169].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomChangeRoom, { opcode = $18, exitIdLow = $33 }
  emit SomEndEvent

; Ruins Progression Gate.
; Event $016C. Jump to event $0000 if RAM_PANDORA_RUINS_STORY_STAGE is in $03-$0F. Otherwise
; end.
Event16CRuinsProgressionGate:
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $3F }
  %SomJumpEvent($0000)
  emit SomEndEvent

; The original struct map retains command fields; the captured text bus reads all 16 editable
; runs.
; Event $016D. Thanatos Trap And Wall Face Dialogue
Event16DThanatosTrapAndWallFaceDialogue:
  emit SomHoldPartyControl
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Thanatos, I presume?\n"
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $20 }
  emit SomWaitForActorActions
  text SomDialogue, "THANATOS:Indeed.\n"
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $10 }
  emit SomWaitForActorActions
  text SomDialogue, " I know all about you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n You're no ordinary fool if\n you can beat Elinee."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Hand over Phanna and\n Dyluck, and make the people of the town as they were!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $10 }
  emit SomWaitForActorActions
  text SomDialogue, "THANATOS:Ho, ho, ho...\n what a spirited young lass! I suppose THIS is Phanna?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomScreenEffect, { mode = $08 }
  emit SomGatherOtherPartyActors
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  text SomDialogue, "THANATOS:Too bad, huh? I've\n drained her energy, and now she's my faithful servant."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, " I need life energy to\n create a new, peaceful\n world, understand?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Soon the Mana Fortress\n will bring the people\n of the world together!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Surrender, and you can\n serve me. Don't, and\n you'll end up like him!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $20 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Dyluck!!"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $10 }
  emit SomWaitForActorActions
  %SomCallEvent($0480)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "THANATOS:He was a tough\n one. I see Elinee had a\n hard time with him, too."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n He must be receiving some\n kind of special power.\n Great find, huh?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n And you can join him now!"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0798)
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomReloadMapPieces
  emit SomTogglePartyVisibility, { opcode = $04 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $32 }
  emit SomIncrementStoryNibble, { selector = $FF }
  %SomCallEvent($00F7)
  emit SomOpenDialogueWindow
  text SomDialogue, "THANATOS:It will be glad to\n have you there. Your energy will be a feast to it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $FF }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Captured text reads retain original event command fields in the struct map.
; Event $016E. Thanatos Aftermath Dialogue
Event016EThanatosAftermathDialogue:
  emit SomSetStoryVariable, { selector = $1A, value = $06 }
  %SomCallEvent($0505)
  %SomCallEvent($07C3)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $34 }
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $28 }
  emit SomWaitForActorActions
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
Event016EThanatosSeesManaSwordText:
  text SomDialogue, "THANATOS:Oh..!\n So, you are the ones with\n the Mana Sword!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event016EVillagersReleasedText:
  text SomDialogue, "\n The villagers are yours,\n but not these two!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomInsertPartyName, { partySlot = $01 }
Event016EPartyCallsWaitText:
  text SomDialogue, ":Wait!"
  emit SomWaitForActorActions
  text SomDialogue, "\n"
  %SomCallEvent($0794)
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomRefreshRoomActors
Event016EPartyGaspText:
  text SomDialogue, " Ah! "
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
Event016EPartyCallsDyluckPhannaText:
  text SomDialogue, "Dyluck! Phanna!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $F8 }
  emit SomOpenDialogueWindow
Event016EThanatosFarewellText:
  text SomDialogue, "THANATOS:'Till we meet\n again! Mwa, ha, ha!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $F8 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $30 }
  emit SomEndEvent

; Event $016F. Silent response during the ruins aftermath.
Event016FSilentRuinsAftermath:
  emit SomOpenDialogueWindow
  text SomDialogue, " ......"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0170. Freed Villager Castle Advice Dialogue
Event0170FreedVillagerCastleAdviceDialogue:
Event170FreedVillagerCastleAdvice = Event0170FreedVillagerCastleAdviceDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "What have I been doing all\nthis time? Please inform thecastle of this."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0171. Freed Villager Location Dialogue
Event0171FreedVillagerLocationDialogue:
Event171FreedVillagerLocation = Event0171FreedVillagerLocationDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "Where on earth is this?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Room-entity event; static decode only. Darn. I was doing my dishes!
; Event $0172. Freed Woman Dishes Dialogue
Event0172FreedWomanDishesDialogue:
Event172FreedWomanDishes = Event0172FreedWomanDishesDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "Darn. I was doing my dishes!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Captured text reads retain original event command fields in the struct map.
; Event $0173. Jema Aftermath Dialogue
Event0173JemaAftermathDialogue:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
Event0173PartyCallsJemaText:
  text SomDialogue, ":Jema!\nJEMA:Oh, "
  emit SomInsertPartyName, { partySlot = $00 }
Event0173JemaSpacingOutText:
  text SomDialogue, "!\n Sorry, I was spacing out!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event0173ThanatosEmpireWarningText:
  text SomDialogue, "\n Thanatos is one of their\n best men. They must be\n desperate to get Mana."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event0173LifeEnergyQuestionText:
  text SomDialogue, "\n But why was he taking the\n life energy away from\n the people here?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event0173EmpireSeedsPurposeText:
  text SomDialogue, "\n The Empire only needs the\n power from the seeds, not\n from the people..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event0173JemaThanatosSuspicionText:
  text SomDialogue, "\n There's something...curious about Thanatos..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
Event0173JemaDeparturePromptText:
  text SomDialogue, " I've got a bad feeling\n about him. Anyway, let's\n get out of here!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
Event0173JemaUndergroundPalacePlanText:
  text SomDialogue, "\n Return to Luka's place.\n I'm off to the Underground\n Palace!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomSetStoryVariable, { selector = $12, value = $09 }
  emit SomSetStoryVariable, { selector = $13, value = $07 }
  emit SomIncrementStoryNibble, { selector = $1A }
  emit SomIncrementStoryNibble, { selector = $1B }
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomSetStoryVariable, { selector = $90, value = $0F }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $25 }
  %SomJumpEvent($0613)
  emit SomEndEvent

; Event $0174. Freed Grandmother Asks For Phanna Dialogue
Event0174FreedGrandmotherAsksForPhannaDialogue:
Event174FreedGrandmotherAsksForPhanna = Event0174FreedGrandmotherAsksForPhannaDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "Hello, "
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "!\nWhere are we?\nIs Phanna here?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Room-entity event; static decode only. My head feels like a ton of bricks...
; Event $0175. Freed Resident Headache Dialogue
Event0175FreedResidentHeadacheDialogue:
Event175FreedResidentHeadache = Event0175FreedResidentHeadacheDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "My head feels like\na ton of bricks..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0176 ends immediately.
Event0176End:
  emit SomEndEvent

; Event $0177. A resident grieves for Phanna.
Event0177ResidentGrievesForPhanna:
  emit SomOpenDialogueWindow
  text SomDialogue, "Oh, no...\nPhanna, oh, Phanna..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0178 ends immediately.
Event0178End:
  emit SomEndEvent

; Event $0179 ends immediately.
Event0179End:
  emit SomEndEvent

; Event $017A ends immediately.
Event017AEnd:
  emit SomEndEvent

; Event $017B ends immediately.
Event017BEnd:
  emit SomEndEvent

; Event $017C ends immediately.
Event017CEnd:
  emit SomEndEvent

; Event $017D ends immediately.
Event017DEnd:
  emit SomEndEvent

; Event $017E. Clear the low nibble of story byte 0A, test story byte 13, call event 047F, move
; actors 01-04 and invoke screen effect 08.
Event17EObserved:
  emit SomSetStoryVariable, { selector = $0A, value = $00 }
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $5F }
  %SomJumpEvent($0000)
  %SomCallEvent($047F)
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3C }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $3C }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $3C }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  %SomJumpEvent($0180)
  emit SomEndEvent

; Event $017F. The Girl confronts a soldier for helping Elman send Dyluck to the witch's castle.
Event017FGirlConfrontsSoldierAboutDyluck:
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":What? You and dad\n MADE Dyluck go to the\n witch's castle?!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n How DARE you try to drive\n Dyluck and me apart!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "SOLDIER:How rude!\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Be that way!\n Let's go, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0180. Jema tells the party he will investigate the people gathering at the ruins.
Event0180JemaInvestigatesRuinsGathering:
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ", you're here!\n I suppose you've seen what\n happened to the people."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $05 }
  %SomCallEvent((EventScriptPointersC9[$010].offset - EventScriptPointersC9[$000].offset) / 2)
  text SomDialogue, " Those people are going to\n the ruins in the southern\n part of this town."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I'll have a look around.\n"
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $0B }
  %SomCallEvent((EventScriptPointersC9[$011].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $6F }
  %SomCallEvent((EventScriptPointersC9[$012].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomSetStoryVariable, { selector = $13, value = $05 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0181. Pandora's King complains that the people are behaving like zombies.
Event0181PandoraKingDescribesZombies:
  emit SomOpenDialogueWindow
  text SomDialogue, "KING:What a nightmare!\n The people in my country\n are acting like zombies!"
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $05 }
  %SomJumpEvent((EventScriptPointersC9[$013].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $04 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Oh, I have a headache!\n I'm going back to my room\n for a nap."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $60 }
  emit SomWaitForActorActions
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$080].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $60 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $F0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $F0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $F0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $F0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $3F }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $E0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $13, value = $06 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0182. Pandora's Queen advises the banished boy to leave the troubled kingdom.
Event0182PandoraQueenAdvisesBoyToLeave:
  emit SomOpenDialogueWindow
  text SomDialogue, "QUEEN:Expelled from your\n village? Well, this realm\n too, is having problems."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It would probably be best\n if you also left this\n country right away."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0183. Nobleman Peaceful Country Dialogue
Event0183NoblemanPeacefulCountryDialogue:
Event183Observed = Event0183NoblemanPeacefulCountryDialogue
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent($0197)
  emit SomOpenDialogueWindow
  text SomDialogue, "NOBLEMAN:Oh dear.\n Up to now this has been\n such a peaceful country!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0184. A guard denies permission to enter.
Event0184GuardRefusesEntry:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$19C].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "You can't enter!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0185. A resident explains that Tasnica is Pandora's ally.
Event0185PandoraAllianceWithTasnica:
  emit SomOpenDialogueWindow
  text SomDialogue, "The country of Tasnica is\nour ally, and its citizens\nour friends."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0186. The Girl recognizes the boy she rescued and asks him to help save Dyluck.
Event0186GirlAsksBoyToRescueDyluck:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Hey! It's the guy\n I saved! Say what?\n You're a swordsman?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Huh...oh, you mean\n this..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "GIRL:This is GREAT! I need\n your help! I helped YOU\n didn't I? It's your turn."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n We're going to go teach\n that witch a lesson. We're\n going to save Dyluck!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":But...I've got to go\n to the Underground Palace.\nGIRL:Later...LATER!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nGIRL:Right. Let's go, uh...\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":I'm "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ".\nGIRL:Oh. Call me..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $13, value = $02 }
  emit SomReloadMapPieces
  %SomCallEvent((EventScriptPointersC9[$040].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$213].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomEndEvent

; Event $0187. The Girl rejects Elman's plans and insists on making her own decisions.
Event0187GirlRejectsElmanMarriagePlans:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomSetStoryVariable, { selector = $13, value = $01 }
  emit SomRefreshRoomActors
  emit SomScreenEffect, { mode = $08 }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$38F].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $48 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Dad! You're impossible! I'll make my own decisions\n about my life!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $60 }
  emit SomTestStoryRange, { selector = $2E, inclusiveBounds = $11 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$186].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Look out!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $13, value = $02 }
  emit SomReloadMapPieces
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$387].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $70 }
  emit SomWaitForActorActions
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0188. Jump to event $0187 if RAM_PANDORA_DIALOGUE_STAGE is in $00-$01. Otherwise end.
Event0188CheckPandoraMarriageDialogueStage:
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $01 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$187].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Event $0189. A resident says the region has been cursed by a witch.
Event0189ResidentBlamesWitchCurse:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $68 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$196].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "This land has had it.\nIt has been cursed by\na witch!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $018A. A resident says Elman arranged his daughter's marriage and directs the party
; upstairs.
Event018ADirectionsToElmansDaughter:
  emit SomOpenDialogueWindow
  text SomDialogue, "Sir Elman arranged his\ndaughter's marriage.\nI feel sorry for her."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nThey should be upstairs now!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $018B. Pandora Castle identification.
Event018BIdentifyPandoraCastle:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is Pandora's Castle."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $018C. A resident suspects the northern witch is behind the recent changes.
Event018CResidentSuspectsNorthernWitch:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $68 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$196].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "The witch up north must be\nup to no good. People are\nacting strangely recently."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $018D. A resident asks whether the party has seen the Mana Tree.
Event018DResidentAsksAboutManaTree:
  emit SomOpenDialogueWindow
  text SomDialogue, "Have you ever seen an\nenormous tree called the\nMana Tree? Well, I haven't!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $018E. A child is waiting for Dyluck to return and play.
Event018EChildWaitsForDyluck:
  emit SomOpenDialogueWindow
  text SomDialogue, "I wonder if Dyluck is going\nto be back soon? He promisedhe'd play with me then!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $018F. A resident senses evil in the southern ruins.
Event018FResidentSensesEvilInRuins:
  emit SomOpenDialogueWindow
  text SomDialogue, "I sense something evil in\nthe ruins to the south."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0190. A resident recalls the Empire's attack about fifteen years earlier.
Event190Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Empire attacked us\nonce about 15 years ago."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0191. A resident wonders why the people at the ruins wear masks.
Event0191ResidentAsksAboutMasks:
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$19D].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "Why are the people in the\nsouthern ruins wearing\nstrange masks?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0192. Elman explains why he tried to arrange his daughter's marriage.
Event0192ElmanExplainsArrangedMarriage:
  emit SomOpenDialogueWindow
  text SomDialogue, "ELMAN:Oh, dear..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELMAN:I suppose she's so\n selfish because she was\n raised by a man."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It's been tough since she\n hasn't had a mother."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I wanted to make her happy\n on her wedding day."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " That's why I arranged for\n her to marry a young\n nobleman."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " But now she tells me she's\n in love with a soldier!"
  emit SomSetStoryVariable, { selector = $12, value = $03 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0193. The offended nobleman calls off the marriage discussion.
Event0193NoblemanCallsOffMarriage:
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "NOBLEMAN:This is trouble!\n Sir Elman! Just what do you intend to do?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Let's forget we ever had\n this discussion. How\n absolutely impertinent!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $00, action = $8C }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $60 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $E0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $60 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $E0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $78 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $13, value = $03 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0194. The Girl calls out to Elman.
Event0194GirlCallsForElman:
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "Papa!!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0195. Treasury guard explains that the treasure is reserved for the legendary knight.
Event0195GuardExplainsTreasuryRestriction:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the treasure house.\nI must guard it for the\nknight in the legend."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0196. A resident asks whether the party defeated the witch.
Event0196ResidentAsksAboutWitchDefeat:
  emit SomOpenDialogueWindow
  text SomDialogue, "Did you beat the witch?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0197. A nobleman says Jema's prediction that the party would save the country was true.
Event197Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "NOBLEMAN:I didn't believe it when Jema said you were\n going to save our country!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0198. A soldier confesses to feigning illness to avoid fighting the witch.
Event0198SoldierAdmitsFeigningIllness:
  emit SomOpenDialogueWindow
  text SomDialogue, "Actually, I've also been\nassigned to the witch hunt."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "But I didn't want to get\nhurt, so I pretended to be\nsick. Don't tell anyone!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomEndEvent

; Event $0199. A resident says Dyluck's squad has not returned from Elinee's castle.
Event0199DyluckSquadMissing:
  emit SomOpenDialogueWindow
  text SomDialogue, "Dyluck's battle squad went\nup to the witch's castle,\nbut hasn't returned yet."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $019A. A resident reports that townspeople and soldiers have turned into zombies.
Event019AReportPeopleAndSoldiersTurnedToZombies:
  emit SomOpenDialogueWindow
  text SomDialogue, "Most of the townspeople and\nsoldiers have turned into\nzombies."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $019B. A resident plans to leave Pandora because it is dangerous.
Event019BResidentPlansToLeavePandora:
  emit SomOpenDialogueWindow
  text SomDialogue, "My life is precious, and\nthis place is dangerous, so\nI'm moving away!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $019C. An attendant says the King is in his room.
Event019CAttendantDirectsPartyToKing:
  emit SomOpenDialogueWindow
  text SomDialogue, "The King is in his room."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $019D ends immediately.
Event019DEnd:
  emit SomEndEvent

; Event $019E. Jump to event $019F (Elman Family Argument Dialogue) if story byte $CF0D is $01.
; Otherwise end.
Event19EObserved:
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $11 }
  %SomJumpEvent($019F)
  emit SomEndEvent

; Event $019F. Elman Family Argument Dialogue
Event019FElmanFamilyArgumentDialogue:
Event19FObserved = Event019FElmanFamilyArgumentDialogue
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $4F }
  %SomJumpEvent($0000)
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "ELMAN:"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "!!\n"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I hate you, Dad!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $48 }
  emit SomWaitForActorActions
  emit SomChangeRoom, { opcode = $18, exitIdLow = $E8 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $48 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I am not returning\n to this place, EVER!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A0. Empire Invasion Tragedy Dialogue
Event01A0EmpireInvasionTragedyDialogue:
Event1A0Observed = Event01A0EmpireInvasionTragedyDialogue
; Event 1A0 Observed.
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $9F }
  %SomJumpEvent($01A5)
  emit SomOpenDialogueWindow
  text SomDialogue, "This is a tragedy!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "We absolutely CANNOT allow\nthe Empire to invade at a\ntime like this!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A1. Calm Down Advice Dialogue
Event01A1CalmDownAdviceDialogue:
Event1A1Observed = Event01A1CalmDownAdviceDialogue
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $7F }
  %SomJumpEvent($01A6)
  emit SomOpenDialogueWindow
  text SomDialogue, "Oh, dear...why don't you\ntry to calm down a bit?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A2. Pandora King chamber identification.
Event1A2Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the King's room."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A3. King Looks Troubled Dialogue
Event01A3KingLooksTroubledDialogue:
Event1A3Observed = Event01A3KingLooksTroubledDialogue
  emit SomTestStoryRange, { selector = $13, inclusiveBounds = $7F }
  %SomJumpEvent($01A7)
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the first time\nI've seen the King looking\nso troubled."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A4 ends immediately.
Event01A4End:
  emit SomEndEvent

; Event $01A5. Pandora's King recognizes the Mana Sword wielder and offers the treasury.
Event1A5PandoraKingOffersTreasury:
  emit SomOpenDialogueWindow
  text SomDialogue, "You did it, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!\nBrightness is returning \nto normal everywhere!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nWhat Jema said about the\nMana Sword and you was true!"
  emit SomTestStoryRange, { selector = $12, inclusiveBounds = $AF }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($05FF)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "We must now part with our\ntreasure..!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "We've guarded these for\ncenturies for you, wielder\nof the Mana Sword."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $7F }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $12, value = $0A }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $01A6. Pandora's King thanks the party and invites them to return.
Event1A6PandoraKingThanksParty:
  emit SomOpenDialogueWindow
  text SomDialogue, "Thank you. Please come back.We all welcome you here in\nPandora."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A7. Resident reports that the King has recovered from his depression.
Event1A7Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "The King has shaken off\nhis deep depression!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01A8 ends immediately.
Event01A8End:
  emit SomEndEvent

; Event $01A9 ends immediately.
Event01A9End:
  emit SomEndEvent

; Event $01AA ends immediately.
Event01AAEnd:
  emit SomEndEvent

; Event $01AB ends immediately.
Event01ABEnd:
  emit SomEndEvent

; Gaia Navel switch. First-stage sound and progress update
; Event $01AC. Test story byte 60 before calls to events 0791, 01BF, 078C and 079F.
GaiaSwitch01AC:
  emit SomTestStoryRange, { selector = $60, inclusiveBounds = $1F }
  %SomJumpEvent($0000)
  %SomCallEvent($0791)
  %SomCallEvent($01BF)
  %SomCallEvent($078C)
  %SomCallEvent($079F)
  emit SomEndEvent

; Gaia Navel switch. Multi-step progress update
; Event $01AD. Test story byte 60 before a sequence of event calls and set its low nibble to 7.
GaiaSecondSwitch01AD:
  emit SomTestStoryRange, { selector = $60, inclusiveBounds = $4F }
  %SomJumpEvent($0000)
  %SomCallEvent($0791)
  %SomCallEvent($01BF)
  %SomCallEvent($0798)
  %SomCallEvent($01BF)
  %SomCallEvent($0798)
  %SomCallEvent($01BF)
  emit SomSetStoryVariable, { selector = $60, value = $07 }
  emit SomEndEvent

; Event $01AE. Test story bytes 15 and 60 before calling event 01BF three times.
Event01AECheckStory15And60ForTripleCall01BF:
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $55 }
  %SomJumpEvent((EventScriptPointersC9[$000].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomTestStoryRange, { selector = $60, inclusiveBounds = $7F }
  %SomJumpEvent((EventScriptPointersC9[$000].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomCallEvent(($0100 | ((EventScriptPointersC9[$1BF].offset - EventScriptPointersC9[$100].offset) / 2)))
  %SomCallEvent(($0100 | ((EventScriptPointersC9[$1BF].offset - EventScriptPointersC9[$100].offset) / 2)))
  %SomCallEvent(($0100 | ((EventScriptPointersC9[$1BF].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Gaia Navel switch route. Dispatch by switch stage
; Event $01AF. Call event 0007, then test story byte 61 against four values and conditionally
; jump.
GaiaSwitchRoute01AF:
  %SomCallEvent($0007)
  emit SomTestStoryRange, { selector = $61, inclusiveBounds = $11 }
  %SomJumpEvent($01AC)
  emit SomTestStoryRange, { selector = $61, inclusiveBounds = $22 }
  %SomJumpEvent($01AD)
  emit SomTestStoryRange, { selector = $61, inclusiveBounds = $33 }
  %SomJumpEvent($01AE)
  emit SomTestStoryRange, { selector = $61, inclusiveBounds = $44 }
  %SomJumpEvent($023A)
  emit SomEndEvent

; Watts greeting and first-forge offer.
; Event $01B0. Watts offers to reforge the rusty sword for 100 GP.
Script01B0DwarfInnWatts:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $11 }
  %SomJumpEvent($01B3)
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $24 }
  %SomJumpEvent($01B4)
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $56 }
  %SomJumpEvent($01B5)
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $7E }
  %SomJumpEvent($01B7)
  emit SomOpenDialogueWindow
  text SomDialogue, "Say, show me that sword!\nIt's covered with rust!\nIt'll break in no time!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomScreenEffect, { mode = $08 }
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "I am Watts, the blacksmith!\nI'll reforge it for 100 GP!\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Please do!"
  emit SomAppendChoiceColumn, { column = $0E }
  text SomDialogue, "No thanks! )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($01B1)
  %SomJumpEvent($01B2)
  %SomJumpEvent($01B1)
  emit SomEndEvent

; Event $01B1. Watts invites the party to return if they change their minds about reforging.
Event01B1WattsReforgingFarewell:
  emit SomOpenDialogueWindow
  text SomDialogue, "Really? Well, come back if\nyou change your mind."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $14 }
  emit SomEndEvent

; Watts first sword forging and Mana Sword recognition.
; Event $01B2. Watts reforges the Mana Sword and notices that his hammer has begun to glow.
Script01B2DwarfInnWatts:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  emit SomSubtractPartyMoney, { amountGp = $0064 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($0337)
  %SomCallEvent($0797)
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomPlayActorAction, { actorSelector = $00, action = $8C }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $01, action = $B0 }
  emit SomLoopActorAction, { actorSelector = $02, action = $B0 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:Right. Wait a sec!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomQueueAudioRequest, { command = $02, id = $89, parameter2 = $0F, parameter3 = $88 }
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomGiveItem, { itemId = $8A }
  emit SomRunSystemOperation, { operation = $08 }
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $44 }
  emit SomSetStoryVariable, { selector = $B1, value = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:It's done! I've never\n seen a sword as fine as\n this one in my life!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomLoopActorAction, { actorSelector = $01, action = $80 }
  emit SomLoopActorAction, { actorSelector = $02, action = $80 }
  emit SomWaitForActorActions
  text SomDialogue, " I hope someday I can forge\n such a splendid sword!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Huh? What on earth...\n My hammer has started to\n glow..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomScreenEffect, { mode = $07 }
  text SomDialogue, " Wait just a minute!\n That must be the Mana\n Sword!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Astonishing! Perhaps the\n power of the Mana Sword\n has seeped into my hammer!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Great! Think I'll try and\n make an axe with this.\n Come back in a while."
  emit SomSetStoryVariable, { selector = $14, value = $02 }
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01B3. Watts repeats the 100 GP reforging offer.
Event01B3WattsRepeatsHundredGpOffer:
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "WATTS:Change your mind?\n I'll do it for 100 GP.\n ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Please do!"
  emit SomAppendChoiceColumn, { column = $0E }
  text SomDialogue, "No thanks! )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($01B1)
  %SomJumpEvent($01B2)
  %SomJumpEvent($01B1)
  emit SomEndEvent

; Event $01B4. Watts tells the party to come back for the axe.
Event01B4WattsAxePickupReminder:
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:If you want the axe,\n come back again later."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Watts axe offer.
; Event $01B5. Watts discovers that Mana weapons gain power when held and offers his axe.
Script01B5SpriteWatts:
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:Well...I tried making\n an axe, but it's no good.\n Wonder why..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Got a boomerang, huh..?\n ..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "Wait! I know...!\n Try holding this axe!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomScreenEffect, { mode = $07 }
  emit SomOpenDialogueWindow
  text SomDialogue, " That's it! Mana power in\n these weapons doesn't work\n until you hold them!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n This axe is mighty special! You could even smash a\n boulder with it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Take it with you for 100GP!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "\n   ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Sure!"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "No thanks! )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($01B1)
  %SomJumpEvent($01B6)
  %SomJumpEvent($01B1)
  emit SomEndEvent

; Axe purchase and shortcut choreography.
; Event $01B6. Watts explains Orb upgrades and shows the party a shortcut.
Script01B6SpriteWatts:
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  emit SomSubtractPartyMoney, { amountGp = $0064 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($0337)
  %SomCallEvent($0797)
  emit SomGiveItem, { itemId = $92 }
  emit SomRunSystemOperation, { operation = $08 }
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $44 }
  emit SomIncrementStoryNibble, { selector = $C2 }
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:There should be more\n Mana weapons to find.\n Bring them to me!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n They need to be forged to\n release any Mana received\n from the orbs."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n And only I can do it!\n Now, let me show you a\n short cut."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $58 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $60 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $BF }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $30 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $A0 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $BF }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $26 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomSetStoryVariable, { selector = $14, value = $07 }
  %SomCallEvent($078C)
  emit SomReloadMapPieces
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $B8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:This will make it\n a lot easier for you!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event 1B7. Dialogue: "WATTS:Okay!\n Which one's ready?".
; Event $01B7. Watts asks which weapon is ready to upgrade.
Event1B7Observed:
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "WATTS:Okay!\n Which one's ready?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomOpenWeaponUpgradeRing
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Event $01B8. Set the low nibbles of story bytes FD and FE, test bytes 60 and 15, and
; conditionally call or jump to events.
Script01B8GaiaRoomEntry:
  emit SomSetStoryVariable, { selector = $FD, value = $00 }
  emit SomSetStoryVariable, { selector = $FE, value = $05 }
  emit SomTestStoryRange, { selector = $60, inclusiveBounds = $4F }
  %SomCallEvent($07CF)
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $55 }
  %SomJumpEvent($01BE)
  emit SomEndEvent

; Tropicallo orb and post-battle Elder/Sprite dialogue.
; Event $01B9. The Elder thanks the party and explains how the Sprite lost its memory.
Script01B9Tropicallo:
  %SomCallEvent($0503)
  emit SomHoldPartyControl
  emit SomIncrementStoryNibble, { selector = $14 }
  %SomCallEvent($07CF)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $51 }
  emit SomHoldPartyControl
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Thank you very much!\nSPRITE:I didn't need your\n help!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nELDER:Hey!\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  text SomDialogue, " Sorry about that."
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " This child received such a\n shock from drifting here,\n it lost all its memories."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It really is a nice child.\n It plays tricks on people\n sometimes though..."
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nSPRITE:Come on old timer!\n Give me a break.\n"
  emit SomLoopActorAction, { actorSelector = $04, action = $A5 }
  text SomDialogue, " Take it easy!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nELDER:Tropicallo broke out\n of a sealed palace. There\n must be a way into it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  text SomDialogue, " Your memory might return\n if you receive some power\n from the Mana Seed."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, "SPRITE:What? Really?\n"
  emit SomLoopActorAction, { actorSelector = $04, action = $82 }
  text SomDialogue, " I'll go now, right now!!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELDER:Not alone! The palace\n was buried. There must be\n tons of monsters by now."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  text SomDialogue, " Would you be so kind as to\n accompany this sprite to\n the palace?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n\n"
  emit SomSetDialogueSegmentControl, { flags = $05 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $07 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($01D5)
  %SomJumpEvent($01D6)
  emit SomEndEvent

; Event $01BA. Set place-name index $1E, then route the Gaia's Navel detour using Water Palace,
; Sprite, and Girl state.
Event01BARouteGaiasNavelDetour:
  emit SomSetStoryVariable, { selector = $FD, value = $01 }
  emit SomSetStoryVariable, { selector = $FE, value = $0E }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$3CE].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $BB }
  emit SomIncrementStoryNibble, { selector = $11 }
  emit SomTestStoryRange, { selector = $0E, inclusiveBounds = $1F }
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$2F4].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $11 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1BD].offset - EventScriptPointersC9[$100].offset) / 2)))
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$2F4].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomEndEvent

; Event $01BB. Replace the low nibble of RAM_GAIA_NAVEL_SWITCH_ROUTE with $1, then end the
; event.
Event01BBSetGaiasNavelSwitchRouteOne:
  emit SomSetStoryVariable, { selector = $61, value = $01 }
  emit SomEndEvent

; Event $01BC. Set the low nibble of RAM_GAIA_NAVEL_SWITCH_ROUTE to $2, then jump to event
; $070E.
Event01BCSetGaiasNavelSwitchRouteTwo:
  emit SomSetStoryVariable, { selector = $61, value = $02 }
  %SomJumpEvent(($0700 | ((EventScriptPointersCA[$30E].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomEndEvent

; Event $01BD. The Girl challenges the Underground Palace detour and asks where to go.
Event01BDGirlQuestionsUndergroundPalaceDetour:
  emit SomTestStoryRange, { selector = (RAM_GIRL_GAIAS_NAVEL_ROUTE_STAGE & $FF), inclusiveBounds = $2F }
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$2F4].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomIfTalkingPartyMember, { playerSlot = $01 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1FE].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomHoldPartyControl
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Hey! This isn't the\n way to the witch's castle!\n Where are you going?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, "Underground Palace"
  emit SomAppendChoiceColumn, { column = $16 }
  text SomDialogue, "Exit)"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($01C5)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $37 }
  %SomJumpEvent($0705)
  emit SomEndPartySceneHold
  emit SomEndEvent

; Tropicallo entrance choreography.
; Event $01BE. The party senses something approaching from below.
Script01BETropicallo:
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $01 }
  %SomJumpEvent($0000)
  emit SomHoldPartyControl
  %SomCallEvent($0785)
  emit SomScreenEffect, { mode = $02 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What on earth...!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomPlayActorAction, { actorSelector = $00, action = $8B }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $04 }
  emit SomSetStoryVariable, { selector = $60, value = $04 }
  emit SomIncrementStoryNibble, { selector = $FF }
  emit SomIncrementStoryNibble, { selector = $14 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $51 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Something's coming!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($07C4)
  emit SomDecrementStoryNibble, { selector = $FF }
  emit SomEndEvent

; Gaia Navel helper. Increment switch stage and reload map pieces
; Event $01BF. Increment the low nibble of story byte 60, reload map pieces, and return.
GaiaIncrementReload01BF:
  emit SomIncrementStoryNibble, { selector = $60 }
  emit SomReloadMapPieces
  emit SomReturnFromCall
  emit SomEndEvent

; Event $01C0. Dwarf Village introduction.
Event01C0WelcomeToDwarfVillage:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the Village\nof Dwarfs."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01C1. A dwarf mentions the Sprite washed into the village and its magic show.
Event01C1DwarfDescribesSpriteExhibit:
  emit SomOpenDialogueWindow
  text SomDialogue, "My, oh my!\nYou from the surface?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "A while ago a Sprite's childwas washed down here.\nIt's doing magic tricks..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01C2. A dwarf reports underground rumbling that sounds like digging.
; Dwarf village script $01C2. Rumbling underground dialogue
Script01C2Dwarf:
  emit SomOpenDialogueWindow
  text SomDialogue, "You can hear rumblings from\nsomewhere even deeper than\nhere. Sounds like digging..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01C3. A dwarf reacts to another small earthquake.
; Dwarf village script $01C3. Earthquake conversation
Script01C3Dwarf:
  emit SomOpenDialogueWindow
  text SomDialogue, "There are so many small\nearthquakes! "
  %SomCallEvent($0785)
  emit SomScreenEffect, { mode = $02 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomScreenEffect, { mode = $04 }
  %SomCallEvent($0788)
  text SomDialogue, "There...again!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01C4. A dwarf says the Underground Palace was buried long ago.
Event01C4DwarfRecallsBuriedPalace:
  emit SomOpenDialogueWindow
  text SomDialogue, "Underground Palace?\nThat's been buried for ages."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01C5. The Girl refuses to enter and asks whether the boy will go alone.
Event01C5GirlRefusesToEnterPalace:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I'm not going in!\n Are you going by yourself?\n("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, "Yes!"
  emit SomAppendChoiceColumn, { column = $08 }
  text SomDialogue, "Go to the forest. )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($01C6)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $37 }
  %SomJumpEvent($0705)
  emit SomEndPartySceneHold
  emit SomEndEvent

; Event $01C6. The Girl leaves the party to continue alone.
Event01C6GirlLeavesParty:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Geez, you are\n stubborn. Fine!\n I'm on my own!  See you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), value = $00 }
  emit SomSetStoryVariable, { selector = (RAM_GIRL_GAIAS_NAVEL_ROUTE_STAGE & $FF), value = $01 }
  emit SomSetStoryVariable, { selector = (RAM_GIRL_RECRUITMENT_STAGE & $FF), value = $00 }
  emit SomDeactivateActor, { selector = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomOpenDialogueWindow
  text SomDialogue, "\n   Separated from "
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "."
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomCloseDialogueWindow
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1BA].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Event $01C7. The Sprite and Elder discuss their staged performance and expected profits.
; Sprite sideshow script $01C7. Overheard performance dialogue
Script01C7SpriteRefund:
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "SPRITE:Well, how was that?\n What an actor I am! That\n guy was even crying!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nELDER:Well, I wasn't too\n bad myself! Ha! We're\n going to make a fortune!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Sprite sideshow gate $01C8. State-4 jump into script $01C7
; Event $01C8. Jump to event $01C7 if RAM_SPRITE_SHOW_STORY_STAGE is $04. Otherwise end.
Script01C8SpriteRefund:
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $44 }
  %SomJumpEvent($01C7)
  emit SomEndEvent

; Event $01C9. The Elder welcomes the party to Dwarf Village and suggests visiting the exhibit.
Event01C9ElderWelcomesPartyToVillage:
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $6F }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$210].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $44 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1CA].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $5F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1CB].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomSetStoryVariable, { selector = (RAM_DWARF_VILLAGE_EVENT_STAGE & $FF), value = $01 }
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Ha, ha, ha! Welcome to the Dwarf Village. Have you been next door?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n There are many curious\n things in this village.\n Why not take a look?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01CA. The Elder explains the Sprite's flood story and apologizes for the show.
; Sprite sideshow script $01CA. Confrontation and payment scene
Script01CASpriteRefund:
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $5F }
  %SomJumpEvent($01CB)
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomLoopActorAction, { actorSelector = $05, action = $A4 }
  emit SomOpenDialogueWindow
  text SomDialogue, "SPRITE:Aiee! Did you\n overhear what we just said?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELDER:P...please forgive us! This child really IS\n a sprite child."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It used to live in the\n Sprite Forest, but a flood\n brought it here."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I thought I'd help it earn\n the money to return home...SPRITE:Good idea, huh?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  text SomDialogue, "ELDER:Hey! You have to\n apologize, too!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "SPRITE:Harumph! Okay.\n I was wrong!"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "ELDER:I'm ashamed of myself. I'll return your money..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomSetStoryVariable, { selector = $05, value = $00 }
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomTestStoryRange, { selector = $58, inclusiveBounds = $11 }
  %SomCallEvent($01D2)
  %SomJumpEvent($01D1)
  emit SomEndEvent

; Event $01CB. The Elder and Sprite repeat their apology for the show.
; Sprite sideshow script $01CB. Short apology dialogue
Script01CBSpriteRefund:
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Sorry!\nSPRITE:Didn't mean any harm!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01CC. Exhibit attendant offers admission for 50 GP.
; Dwarf village script $01CC. Sideshow admission and show-choice flow
Script01CCDwarf:
  emit SomTestStoryRange, { selector = $15, inclusiveBounds = $4F }
  %SomJumpEvent($0000)
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $30 }
  emit SomWaitForActorActions
  %SomCallEvent($012D)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $E0 }
  emit SomOpenDialogueWindow
  text SomDialogue, "DWARF:Step right on in!\n It's the Dwarf Village's\n world famous exhibit hut!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomTestStoryRange, { selector = $05, inclusiveBounds = $1F }
  %SomCallEvent($0211)
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " It'll be 50 GP!\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $06 }
  text SomDialogue, "Pay"
  emit SomAppendChoiceColumn, { column = $0D }
  text SomDialogue, "Leave )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($01CD)
  %SomJumpEvent($01CE)
  %SomJumpEvent($01CD)
  emit SomEndEvent

; Event $01CD. Exhibit attendant invites the party to return.
Event01CDExhibitAttendantFarewell:
  %SomCallEvent((EventScriptPointersC9[$05F].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomOpenDialogueWindow
  text SomDialogue, " Come again!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomSetStoryVariable, { selector = $15, value = $00 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $56 }
  %SomJumpEvent($071F)
  emit SomEndEvent

; Event $01CE. The dwarf presents the Rabiteman and then the Sprite Child.
; Dwarf village script $01CE. Sideshow show branch
Script01CEDwarf:
  %SomCallEvent($005E)
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($01CD)
  %SomCallEvent($0797)
  emit SomIncrementStoryNibble, { selector = $2F }
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3C }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $34 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $88 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, " The show's just starting!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  %SomCallEvent($0795)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomEraseSuspendedDialogueService
  emit SomCloseDialogueWindow
  %SomCallEvent($07D6)
  emit SomOpenDialogueWindow
  text SomDialogue, " First, cast your eyes on\n this Rabiteman! The only\n one in the world!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  text SomDialogue, " Take one Rabite, and one\n man, and its...Rabiteman!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "\n"
  %SomCallEvent($0795)
  emit SomLoopActorAction, { actorSelector = $01, action = $AA }
  emit SomLoopActorAction, { actorSelector = $02, action = $AA }
  emit SomWaitForActorActions
  text SomDialogue, " Hey, you! Pipe down!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomLoopActorAction, { actorSelector = $01, action = $80 }
  emit SomLoopActorAction, { actorSelector = $02, action = $80 }
  emit SomWaitForActorActions
  text SomDialogue, " And now, presenting an\n actual and very rare,\n Sprite Child!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "SPRITE:Boo, hoo, hoo...Ah!\n Won't you please help me?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $0C, action = $00 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $0C, action = $01 }
  emit SomOpenDialogueWindow
  text SomDialogue, "DWARF:Yes, folks, it's pure\n tragedy! Weep as you hear\n his story."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n This poor child has a\n 50,000 GP debt to pay off!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " It's here, working off the\n debt bit by bit.\n"
  %SomCallEvent($0056)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, " Oh please, gentle people."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " Please help it!\n Even 100 GP will help.\n  ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $04 }
  text SomDialogue, "Okay"
  emit SomAppendChoiceColumn, { column = $0B }
  text SomDialogue, "No )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($020F)
  %SomJumpEvent($01CF)
  %SomJumpEvent($020F)
  emit SomEndEvent

; Event $01CF. The Sprite thanks the party for the donation.
; Dwarf village script $01CF. Sideshow donation flow
Script01CFDwarf:
  %SomCallEvent($005E)
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  emit SomSubtractPartyMoney, { amountGp = $0064 }
  emit SomShowCurrentMoney
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $1F }
  %SomJumpEvent($01D0)
  %SomCallEvent($0797)
  emit SomSetStoryVariable, { selector = $58, value = $01 }
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomRefreshRoomActors
  emit SomOpenDialogueWindow
  text SomDialogue, "SPRITE:Oh, joy! Thank you!\n I'll take that, thank you\n so much..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomChangeRoom, { opcode = $18, exitIdLow = $56 }
  %SomJumpEvent($071F)
  emit SomEndEvent

; Event $01D0. The Sprite complains that local donations are not enough.
Event01D0SpriteComplainsAboutDonations:
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomRefreshRoomActors
  emit SomOpenDialogueWindow
  text SomDialogue, " Geez!  A lot of nothing.\n These poor people just\n aren't going to cut it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomIncrementStoryNibble, { selector = $15 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $56 }
  %SomJumpEvent($071F)
  emit SomEndEvent

; Sprite sideshow refund helper $01D1. Return 50 GP
; Event $01D1. Refund the Sprite exhibit's 50 GP admission, advance the refund counter, and
; suspend the modal window.
Script01D1SpriteRefund:
  emit SomAddPartyMoney, { amountGp = $0032 }
  emit SomShowCurrentMoney
  emit SomDecrementStoryNibble, { selector = $2F }
  emit SomTestStoryRange, { selector = $2F, inclusiveBounds = $1F }
  %SomJumpEvent($01D1)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Sprite sideshow refund helper $01D2. Return 100 GP
; Event $01D2. Refund the Sprite's 100 GP donation and clear the donation flag before returning.
Script01D2SpriteRefund:
  emit SomAddPartyMoney, { amountGp = $0064 }
  emit SomShowCurrentMoney
  emit SomSetStoryVariable, { selector = $58, value = $00 }
  emit SomReturnFromCall
  emit SomEndEvent

; Sprite recruitment conversation.
; Event $01D3. The Sprite calls the boy brother and asks to be named.
Script01D3SpriteWatts:
  emit SomIfTalkingPartyMember, { playerSlot = $01 }
  %SomJumpEvent($01DD)
  emit SomOpenDialogueWindow
  text SomDialogue, "SPRITE:Hey, “brother!”\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":“Brother?”\n My NAME is "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nSPRITE:Okay! Say, why don't\n you name me, too. That'll\n make it easier on you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomCallEvent($0041)
  %SomJumpEvent($071F)
  emit SomEndEvent

; Dwarf Elder bow award and palace directions.
; Event $01D4. The Elder explains how to reach the Underground Palace and why Elinee must remove
; the lava seal.
Script01D4SpriteWatts:
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $45 }
  %SomJumpEvent($01D5)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Good luck! You can get to the palace by way of a\n hole over there."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n But there is a lava field\n which Elinee made to seal\n the palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n First you have to go to\n Elinee's castle to ask her\n to dissolve her seal."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Elinee used to be a good\n witch. But...she's not\n anymore."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Go north to the Haunted\n Forest, find her castle and ask her to open the seal."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Here are a bow and arrows\n we found along with\n the little one. Take them."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Received\n  Chobin's Bow and arrows!"
  %SomCallEvent($07D4)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomGiveItem, { itemId = $AD }
  emit SomRunSystemOperation, { operation = $08 }
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $44 }
  emit SomIncrementStoryNibble, { selector = $C5 }
  text SomDialogue, " That reminds me, Watts the\n blacksmith was looking for\n you. Visit his workshop."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $60, value = $09 }
  emit SomIncrementStoryNibble, { selector = $18 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $52 }
  %SomJumpEvent($071F)
  emit SomEndEvent

; Elder explains the Sprite's memory and Underground Palace.
; Event $01D5. The Elder is pleased and calls the Sprite's attention to the news.
Script01D5Tropicallo:
  %SomCallEvent($005E)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:What luck! Did you\n hear that, little one?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01D6. The Elder pleads with the party and offers a Yes or No choice.
Event01D6ElderAppealsForHelp:
  %SomCallEvent((EventScriptPointersC9[$05F].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Oh, please!!\n  ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $04 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($01D5)
  %SomJumpEvent($01D6)
  emit SomEndEvent

; Event $01D7. Neko offers services after meeting the party in an unusual place.
Event01D7NekoOffersServices:
  emit SomOpenDialogueWindow
  text SomDialogue, "NEKO:Meow? We meet in a\n strange place, purr...\n Need anything?"
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1DF].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomEndEvent

; Observed event 01D8.
; Event $01D8. The Girl screams when startled.
Script01D8Woods:
  emit SomTestStoryRange, { selector = $16, inclusiveBounds = $1F }
  %SomJumpEvent($01E4)
  emit SomTestStoryRange, { selector = $0D, inclusiveBounds = $1F }
  %SomJumpEvent($01E4)
  %SomCallEvent($0793)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $AE }
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Ahhhhhhh!"
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $01D9. The Girl calls for help.
Event01D9GirlCallsForHelp:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Heeelp!!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01DA. The Girl recruits the boy to rescue Dyluck and joins the party.
Event01DAGirlJoinsDyluckRescue:
  emit SomTestActorFieldAtMost, { actorSelector = $05, fieldOffset = $80, literal = $E9 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1D9].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomTestActorFieldAtMost, { actorSelector = $06, fieldOffset = $80, literal = $E9 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1D9].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomIfTalkingPartyMember, { playerSlot = $02 }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1E6].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomTestStoryRange, { selector = (RAM_GIRL_GAIAS_NAVEL_ROUTE_STAGE & $FF), inclusiveBounds = $1F }
  %SomJumpEvent(($0100 | ((EventScriptPointersC9[$1E5].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Hey, that wasn't too\n bad! Okay! Let's go!\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Huh? What?!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nGIRL:Don't be silly. We're\n going to rescue Dyluck\n from the witch's castle!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What's this ”we?”\nGIRL:How dare you let me go\n there alone!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Well... but...\n I don't... but then..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "GIRL:Geez, how irritating!\n You ARE going to help me.\n Okay, we're off! uh..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":My name is "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ".\nGIRL:Okay, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!\n I'm ▼"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = (RAM_GIRL_RECRUITMENT_STAGE & $FF) }
  %SomCallEvent((EventScriptPointersC9[$040].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$393].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomChangeRoom, { opcode = $18, exitIdLow = $50 }
  %SomJumpEvent($0616)
  emit SomEndEvent

; Event $01DB. Test story byte 17, call events 0791 and 078C, set its low nibble to 1, and
; reload map pieces.
CastleEvent01DBEntranceGate:
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $1F }
  %SomJumpEvent($0000)
  %SomCallEvent($0791)
  %SomCallEvent($078C)
  emit SomSetStoryVariable, { selector = $17, value = $01 }
  emit SomReloadMapPieces
  emit SomEndEvent

; RescuedSoldier. Captured text: "SOLDIER:.."; "\n"; ":We've come to help!\nSOLDIER:..Huh?
; Ah.."; "\n"; ":Where's Dyluck?\nSOLDIER:..What? Um..\n Maybe..with the witch?"; "\n"; ":It's
; hopeless.\n These guys seem like\n zombies."; "\n"; ":Just like the people\n in Pandora! You
; can bet the witch is behind this!"; "\nSOLDIER:Are you.goin' to...witch's lair.?"; "..go up
; to..next floor.\n When 3 people step onto..\n platform..uh..bridge.."; ":..? Platform?\n Let's
; go see it!".
; Event $01DC. The party finds the captured soldiers and asks where Dyluck is.
CastleEvent01DCRescuedSoldier:
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $2F }
  %SomJumpEvent($0000)
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  %SomCallEvent($047F)
  emit SomSetStoryVariable, { selector = $17, value = $02 }
  %SomCallEvent($078C)
  emit SomReloadMapPieces
  emit SomOpenDialogueWindow
  text SomDialogue, "SOLDIER:..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":We've come to help!\nSOLDIER:...Huh? Ah..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Where's Dyluck?\nSOLDIER:...What? Um...\n Maybe...with the witch?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":It's hopeless.\n These guys seem like\n zombies."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Just like the people\n in Pandora! You can bet the witch is behind this!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nSOLDIER:Are you..goin' to... ...witch's lair..?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  %SomCallEvent($0052)
  text SomDialogue, " ...go up to...next floor.\n When 3 people step onto...\n platform...uh...bridge..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":...? Platform?\n Let's go see it!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01DD. The Sprite asks the boy to choose a name before joining.
Event01DDSpriteAsksForName:
  emit SomOpenDialogueWindow
  text SomDialogue, "SPRITE:Now don't you get in\n my way, ”Brother!”\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I AM "
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nSPRITE:Okay! Say, why don't\n you name me, too. That'll\n make it easier on you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomCallEvent((EventScriptPointersC9[$041].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomJumpEvent(($0700 | ((EventScriptPointersCA[$31F].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomEndEvent

; CapturedNeko. Captured text: "NEKO:Meow. \n I got caught, purr..\n Need anything now?".
; Event $01DE. The captured Neko explains his predicament and offers help.
CastleEvent01DECapturedNeko:
  emit SomOpenDialogueWindow
  text SomDialogue, "NEKO:Meow. \n I got caught, purr...\n Need anything now?"
  %SomJumpEvent($01DF)
  emit SomEndEvent

; NekoServices. Captured text: "\n"; "NEKO:Meow, busy travelers!\n I'll even save the game!\n";
; "Save"; "Buy"; "Sell ".
; Event $01DF. Neko offers Save, Buy, and Sell in the witch's castle.
CastleEvent01DFNekoServices:
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomCallEvent($0480)
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "NEKO:Meow, busy travelers!\n I'll even save the game!\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Save"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "Buy"
  emit SomAppendChoiceColumn, { column = $12 }
  text SomDialogue, "Sell )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($004F)
  %SomJumpEvent($0301)
  %SomJumpEvent($0313)
  emit SomEndEvent

; Event $01E0. Jump to event $0710 if RAM_ELINEE_CASTLE_PROGRESS is in $00-$05. Otherwise end.
CastleEvent01E0ElineeMusic:
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $05 }
  %SomJumpEvent($0710)
  emit SomEndEvent

; ElineeFirstAudience. Captured text: "ELINEE:Phew! What noisy\n little children!\n See what you
; get!".
; Event $01E1. Elinee threatens the noisy party in her castle.
CastleEvent01E1ElineeFirstAudience:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "ELINEE:Phew! What noisy\n little children!\n See what you get!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $10 }
  emit SomWaitForActorActions
  %SomCallEvent($078F)
  emit SomSetStoryVariable, { selector = $17, value = $03 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $01E2. Call event 0506, increment the low nibble of story byte 53, set byte 17 to 6, and
; issue room/event transfers.
CastleResolutionEvent1E2SpikeyVictoryReturn:
  %SomCallEvent($0506)
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomSetStoryVariable, { selector = $17, value = $06 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $3B }
  %SomJumpEvent($0714)
  emit SomEndEvent

; Event $01E3. Elinee says she has become an ordinary old woman and renounces further harm.
CastleResolutionEvent1E3ElineeAftermathDispatch:
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $66 }
  %SomJumpEvent($01ED)
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $77 }
  %SomJumpEvent($01EE)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELINEE:I've reverted to a\n normal old lady. I won't\n do anymore harm."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Observed event 01E4
; Event $01E4. Call event $0793 with a continuation to load map exit $050.
Script01E4Woods:
  %SomCallEvent($0793)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $50 }
  emit SomEndEvent

; Event $01E5. The Girl rejoins the party and renews her plan to save Dyluck.
Event01E5GirlRejoinsToRescueDyluck:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Oh ho! I knew you'd\n come! Thank you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Okay, let's go.\n We have to save Dyluck!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomIncrementStoryNibble, { selector = (RAM_GIRL_RECRUITMENT_STAGE & $FF) }
  emit SomIncrementStoryNibble, { selector = (RAM_GIRL_GAIAS_NAVEL_ROUTE_STAGE & $FF) }
  emit SomIncrementStoryNibble, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF) }
  emit SomRefreshRoomActors
  emit SomActivateActor, { selector = $01 }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $04 }
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, " joined again!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$393].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomChangeRoom, { opcode = $18, exitIdLow = $50 }
  %SomJumpEvent($0616)
  emit SomEndEvent

; Event $01E6. The Girl reacts to the creature and looks for something she bought from Neko.
Event01E6GirlSearchesForNekoPurchase:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Oh look! How cute!\n Koochy koochy koo!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Hey! Stop that!\n Hey "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! You've got to\n help me! Hey!"
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomTestActorFieldEqual, { actorSelector = $01, fieldOffset = $80, literal = $80 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "GIRL:Oh, boy! Is he okay?\n Wait! Where's that thing\n I just bought from Neko?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$01B].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $84 }
  emit SomEndEvent

; DyluckAndSpikeySummoning. Captured text: "ELINEE:Allow me the pleasure of sending you to
; Thanatos!"; ":Dyluck!!\n Elinee, what have you done\n with him?"; "ELINEE:What have I done?\n
; Well, I just sent him to\n the ruins in Pandora."; "\n My magic doesn't seem to\n work too
; well and I\n couldn't handle him.."; "\n But Thanatos wanted him\n so I sent him there!";
; "\n"; ":Thanatos?"; "ELINEE:The head of a secret\n organization that intends\n to overthrow
; the kingdom."; "\n"; ":How could you!"; "ELINEE:Tee, hee, hee..He's\n already dispatched
; most\n of the people in Pandora."; "\n All that's left is for Sir\n Thanatos to storm the\n
; castle from the ruins."; "\n Now..won't you be so kind\n as to feed yourselves to my cute
; little Spikey!".
; Event $01E7. Elinee sends Dyluck to the Pandora ruins and explains her dealings with Thanatos.
CastleEvent01E7DyluckAndSpikeySummoning:
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $4F }
  %SomJumpEvent($0000)
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $20 }
  emit SomWaitForActorActions
  %SomCallEvent($047F)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELINEE:Allow me the pleasure of sending you to Thanatos!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomDecrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $03 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomDecrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $04 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Dyluck!!\n Elinee, what have you done\n with him?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, "ELINEE:What have I done?\n Well, I just sent him to\n the ruins in Pandora."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n My magic doesn't seem to\n work too well and I\n couldn't handle him..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n But Thanatos wanted him\n so I sent him there!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Thanatos?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELINEE:The head of a secret\n organization that intends\n to overthrow the kingdom."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":How could you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "ELINEE:Tee, hee, hee...He's\n already dispatched most\n of the people in Pandora."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n All that's left is for Sir\n Thanatos to storm the\n castle from the ruins."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Now...won't you be so kind\n as to feed yourselves to my cute little Spikey!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomLoopActorAction, { actorSelector = $04, action = $82 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $20 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomCallEvent($01F0)
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  %SomCallEvent($01F0)
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  %SomCallEvent($01F0)
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $3A }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $01E8. Test story byte 53, call event 0785, increment and reload it six times, then call
; events 0788 and 0783.
CastleEvent01E8MovingWallSequence:
  emit SomTestStoryRange, { selector = $53, inclusiveBounds = $2F }
  %SomJumpEvent($0000)
  %SomCallEvent($0785)
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  %SomCallEvent($0788)
  %SomCallEvent($0783)
  emit SomEndEvent

; Event $01E9. Check Elinee Castle's three-person platform gates, hold and gather the party,
; then call the platform action.
CastleEvent01E9ThreePersonPlatform:
  emit SomTestStoryRange, { selector = $53, inclusiveBounds = $1F }
  %SomJumpEvent($0000)
  emit SomTestStoryRange, { selector = $17, inclusiveBounds = $01 }
  %SomJumpEvent($01F4)
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomQueueAudioRequest, { command = $02, id = $72, parameter2 = $0F, parameter3 = $88 }
  %SomCallEvent($01F0)
  emit SomEndEvent

; Event $01EA. Elinee gives the party permission to take her chest's contents.
CastleResolutionEvent1EAElineeOffersChests:
  text SomDialogue, " You can take what's in\n the treasure chest.\n I don't need it anymore."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $01EB. Open a dialogue window, call event 01EA, then close the window.
Event01EBShowDialogueFromEvent01EA:
  emit SomOpenDialogueWindow
  %SomCallEvent(($0100 | ((EventScriptPointersC9[$1EA].offset - EventScriptPointersC9[$100].offset) / 2)))
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Axe gate: compare talking player weapon type with 02; failed comparison prints the axe hint.
; Event $01EC. The party says the obstruction requires an axe.
Script01ECWoods:
  %SomCallEvent($0007)
  emit SomTestActorFieldEqual, { actorSelector = $00, fieldOffset = $E4, literal = $02 }
  %SomJumpEvent($01EF)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":We won't be able to\n cut this without an axe!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $7F }
  %SomJumpEvent($0000)
  emit SomTestStoryRange, { selector = $0D, inclusiveBounds = $11 }
  %SomJumpEvent($01FD)
  emit SomEndEvent

; Event $01ED. Elinee apologizes and explains why she traded with Thanatos.
; through 0.
CastleResolutionEvent1EDElineeTransformationAndConfession:
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  %SomCallEvent($0060)
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELINEE:SHRIEK!\n Please forgive me!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomQueueAudioRequest, { command = $02, id = $87, parameter2 = $0F, parameter3 = $88 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomDecrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomDecrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomDecrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomIncrementStoryNibble, { selector = $17 }
  emit SomRefreshRoomActors
  emit SomOpenDialogueWindow
  text SomDialogue, "ELINEE:Sorry...the magical\n herbs that grow in this\n forest have withered."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I have been trading the\n villagers for Thanatos's\n herbs."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n From now on, I'll simply be a normal elderly lady, and\n live peacefully."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n If you're looking for that\n other kid, he's at the\n ruins, south of Pandora."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomIncrementStoryNibble, { selector = $D8 }
  emit SomIncrementStoryNibble, { selector = $D9 }
  emit SomRefreshRoomActors
  %SomCallEvent($01EA)
  emit SomTestStoryRange, { selector = $18, inclusiveBounds = $11 }
  %SomJumpEvent($01F5)
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $01EE. Elinee offers to send the party outside.
CastleResolutionEvent1EEElineeTeleportChoice:
  emit SomTestStoryRange, { selector = $D8, inclusiveBounds = $01 }
  %SomJumpEvent($01EB)
  emit SomOpenDialogueWindow
  text SomDialogue, " Allow me to send you\n outside!\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  %SomJumpEvent($01F2)
  %SomJumpEvent($0000)
  emit SomEndEvent

; Event $01EF. Call event 079C, increment the low nibble of story byte 5E, and reload map
; pieces.
Event01EFAdvanceStory5EAndReloadMapPieces:
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$39C].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomIncrementStoryNibble, { selector = $5E }
  emit SomReloadMapPieces
  emit SomEndEvent

; Event $01F0. Queue audio request 02/1D/0F/88, increment the low nibble of story byte 53,
; reload map pieces, and return.
CastleEvent01F0CastleUpperGalleryEntrance:
  emit SomQueueAudioRequest, { command = $02, id = $1D, parameter2 = $0F, parameter3 = $88 }
  emit SomIncrementStoryNibble, { selector = $53 }
  emit SomReloadMapPieces
  emit SomReturnFromCall
  emit SomEndEvent

; Event $01F1 ends immediately.
Event01F1End:
  emit SomEndEvent

; Event $01F2. Increment the low nibble of story byte 17, call event 0794, change room and jump
; to event 0617.
CastleResolutionEvent1F2ElineeTeleportAccepted:
  emit SomIncrementStoryNibble, { selector = $17 }
  %SomCallEvent($0794)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $AF }
  %SomJumpEvent($0617)
  emit SomEndEvent

; Event $01F3 ends immediately.
Event01F3End:
  emit SomEndEvent

; Event $01F4. The speaker responds with a puzzled pause.
Event01F4PuzzledPause:
  emit SomOpenDialogueWindow
  text SomDialogue, "  .....?"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01F5. Elinee explains that the Underground Palace Orb responds to ice magic.
; 0.
CastleResolutionEvent1F5ElineeUndergroundPalaceAdvice:
  emit SomClearDialogueWindow
  text SomDialogue, " The orb in the underground\n Palace? You need to use the magic of ice."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n But I don't have any more\n magical power left."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01F6. Luka summons the party to Water Palace and the Girl agrees to go along.
CastleResolutionEvent1F6LukaCallAndPartyAgreement:
  %SomCallEvent($07DA)
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $60 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $4C }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Dyluck is alive!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $D9 }
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $CC }
  emit SomIncrementStoryNibble, { selector = $11 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $F8 }
  emit SomOpenDialogueWindow
  text SomDialogue, "  "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "...Can you hear me?\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "  Come immediately to the\n  Water Palace!"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $F8 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":It's Luka!\n NOW what's the matter?\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $00 }
  emit SomWaitForActorActions
  text SomDialogue, " I've got to go..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":...I'm going too!\n"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, " I'm worried about Dyluck,\n but I can't save him alone."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, " I'll go with you.\n In return, you can help\n rescue Dyluck."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Yippie!!!\n"
  emit SomLoopActorAction, { actorSelector = $03, action = $A5 }
  emit SomWaitForActorActions
  text SomDialogue, " I'm coming along!\n You can count on me!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $01F7 ends immediately.
Event01F7End:
  emit SomEndEvent

; Event $01F8 ends immediately.
Event01F8End:
  emit SomEndEvent

; Event $01F9 ends immediately.
Event01F9End:
  emit SomEndEvent

; Event $01FA ends immediately.
Event01FAEnd:
  emit SomEndEvent

; Event $01FB ends immediately.
Event01FBEnd:
  emit SomEndEvent

; Event $01FC ends immediately.
Event01FCEnd:
  emit SomEndEvent

; Event $01FD. The Girl recommends visiting the blacksmith in Gaia's Navel first.
Event01FDGirlSuggestsVisitingBlacksmith:
  emit SomLoopActorAction, { actorSelector = $02, action = $80 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I've heard there's a\n Dwarf blacksmith in\n Gaia's Navel."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n There may be some good\n weapons there. We'd better\n go to Gaia's Navel first."
  emit SomSetStoryVariable, { selector = (RAM_GIRL_GAIAS_NAVEL_ROUTE_STAGE & $FF), value = $03 }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $01FE. The Girl asks the party to return to the Haunted Forest route to Elinee's castle.
Event01FEGirlRequestsHauntedForestRoute:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Where are we?\n This place has nothing to\n do with Dyluck, does it?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I want to go to Elinee's\n castle in the Haunted\n Forest, okay?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomChangeRoom, { opcode = $18, exitIdLow = $37 }
  %SomJumpEvent($0705)
  emit SomEndEvent

; Event $01FF. Load map exit $00E with End as the continuation.
Event01FFLoadMapExit00E:
  emit SomChangeRoom, { opcode = $18, exitIdLow = $0E }
  emit SomEndEvent

; Event $0200. Mana Sword Power Dialogue
Event0200ManaSwordPowerDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "LUKA: That is THE Mana\n Sword, but its power is\n gone!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n It used its last ounce\n of power to summon you..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $02 }
  text SomDialogue, "Why me?"
  emit SomAppendChoiceColumn, { column = $0B }
  text SomDialogue, "Power..? )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($0201)
  emit SomIncrementStoryNibble, { selector = $0A }
  %SomJumpEvent($0203)
  emit SomEndEvent

; Event $0201. Reenergize Sword Dialogue
Event0201ReenergizeSwordDialogue:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Why did it choose me?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "LUKA:I don't know, but now\n you must re-energize it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "No problem!"
  emit SomAppendChoiceColumn, { column = $10 }
  text SomDialogue, "No way! )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($0202)
  emit SomIncrementStoryNibble, { selector = $0A }
  %SomJumpEvent($0203)
  emit SomEndEvent

; Event $0202. Become Hero Dialogue
Event0202BecomeHeroDialogue:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What should I do?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "LUKA:You must become a hero\n who is worthy of the sword!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " ("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $03 }
  text SomDialogue, "Who, me?!"
  emit SomAppendChoiceColumn, { column = $0F }
  text SomDialogue, "...Okay! )"
  emit SomDispatchDialogueChoice
  emit SomEndEvent
  emit SomEndEvent
  %SomJumpEvent($0206)
; The second confirmed choice resumes here and jumps to Event 0204.
  %SomJumpEvent($0204)
  emit SomEndEvent

; Event $0203. Luka recounts how the Mana Sword ended the ancients' battle over the Fortress.
Event0203LukaRecallsAncientManaSwordBattle:
  emit SomTestStoryRange, { selector = $0A, inclusiveBounds = $2F }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$205].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomIncrementStoryNibble, { selector = $0A }
  emit SomOpenDialogueWindow
  text SomDialogue, " Eons ago the ancients used\n the Mana Fortress in their\n final battle."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " But even they could not\n control Mana..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " In the end it was your\n sword that saved the world."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Survivors rebuilt the\n world to honor Mana."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent((EventScriptPointersC9[$05E].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomTestStoryRange, { selector = $0A, inclusiveBounds = $2F }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$205].offset - EventScriptPointersC9[$200].offset) / 2)))
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$200].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomEndEvent

; Event $0204. Water Seed Ceremony
Event204WaterSeedCeremony:
  %SomCallEvent($005E)
  emit SomOpenDialogueWindow
Event204RaiseSwordMessage:
  text SomDialogue, " Enough! Hold the sword up\n to the seed!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $50 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $70 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $1C }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomScreenEffect, { mode = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomScreenEffect, { mode = $01 }

; Water Seed ceremony helper. Apply screen tint
; Script $0204 at $C98F4B: 2D 05 69 76. target_rgb_flags names the word at $C98F4D, adding RGB
; (9,19,29) to background colors and backdrop.
WaterSeedCeremonyTint:
  emit SomScreenTint, { mode = $05, targetRgbFlags = $7669 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $30 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomWaitForActorActions
  %SomCallEvent($0782)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0782)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0782)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $70 }
  emit SomWaitForActorActions

; Water Seed ceremony helper. Return tint toward zero
; Script $0204 at $C98F65 requests the return toward normal; it does not wait for the effect to
; finish.
WaterSeedCeremonyReturnTint:
  emit SomScreenEffect, { mode = $07 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }

; Water Seed ceremony helper. Call seed-count award script $0594
; Script $0204 at $C98F6D: 25 94 calls script $0594, the capped seed-count helper.
WaterSeedCeremonyCallSeedAward:
  %SomCallEvent($0594)

; After the Seed award call, Luka's ceremony writes state 1 to the Water Seed interaction nibble.
; The event command preserves the high nibble.
; Script $0204 at $C98F6F: 30 90 01 sets Water Seed state to 1, independently of the party seed
; count.
WaterSeedCeremonySetSeedState:
  emit SomSetStoryVariable, { selector = $90, value = $01 }
  emit SomOpenDialogueWindow
Event204SeedAndSwordJoinMessage:
  text SomDialogue, " For a moment, the seed\n and the sword became one!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
Event204ManaSeedSealedMessage:
  text SomDialogue, " You have sealed the Mana\n seed with your Mana sword."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
Event204ManaPowerTransferMessage:
  text SomDialogue, " Now the Mana power from\n the seed will be sent only\n to you and your sword."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
Event204RemoteSeedPowerMessage:
  text SomDialogue, " You'll be able to gain\n power from the Mana seed\n wherever you are!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
Event204EightPalacesMessage:
  text SomDialogue, " The world has 8 palaces.\n Visit them all and receive\n the power from them all!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $0A, value = $00 }
  emit SomIncrementStoryNibble, { selector = $11 }
  emit SomIncrementStoryNibble, { selector = $12 }
  emit SomIncrementStoryNibble, { selector = $A5 }
  emit SomIncrementStoryNibble, { selector = $A6 }
  emit SomReloadMapPieces
; Continue the same interaction in Event 0134 after advancing CF11 and reloading map pieces.
  %SomJumpEvent($0134)
  emit SomEndEvent

; Event $0205. Luka warns the party to restore the sword before the Empire revives the Fortress.
Event0205LukaWarnsOfFortressRevival:
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $10 }
  emit SomOpenDialogueWindow
  text SomDialogue, " "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ", the Empire must\n not restore the Fortress!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Regain the sword's power\n first, or all is lost!"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $50 }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$202].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomEndEvent

; Event $0206. Reaction of disbelief during the Mana Sword conversation.
Event0206DisbeliefAtManaSwordStory:
  %SomCallEvent((EventScriptPointersC9[$05F].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":That's impossible!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $0A }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$203].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomEndEvent

; Event $0207. The speaker identifies a sign that Mana is fading.
Event0207SignsOfFadingMana:
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $10 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, " Proof that Mana is fading!"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomEndEvent

; Event $0208. The boy wonders whether drawing the sword made everyone angry.
Event0208BoyQuestionsDrawingTheSword:
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Everyone's mad\n 'cause I pulled out that\n sword..!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomEndEvent

; Event $0209. Replace the low nibble of RAM_GIRL_RESCUE_COMPLETION with $2, then return to the
; caller.
Event0209SetGirlRescueStageTwo:
  emit SomSetStoryVariable, { selector = $2E, value = $02 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $020A. Luka describes the Seed theft and sends later visits to her encouragement
; dialogue.
Event020ALukaRecountsSeedTheft:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = (RAM_LUKA_SEED_THEFT_DIALOGUE_STAGE & $FF), inclusiveBounds = $1F }
  %SomJumpEvent(($0400 | ((EventScriptPointersCA[$040].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomIncrementStoryNibble, { selector = (RAM_LUKA_SEED_THEFT_DIALOGUE_STAGE & $FF) }
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Luka! You okay?!\nLUKA:Yes, but what a mess!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Some Imperial thugs came,\n locked me up, and broke\n the seed's seal."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n You can't restore your\n sword if they break the\n seal you put on the seeds!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Nothing else for me to do.\n I'm just hoping for a\n miracle!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $020B. Clear the low nibble of story byte 50, call event 06F6, change room and call
; event 07C3.
Event20BObserved:
  emit SomSetStoryVariable, { selector = $50, value = $00 }
  %SomCallEvent($06F6)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $A1 }
  %SomCallEvent($07C3)
  emit SomEndEvent

; Event $020C. Set the low nibble of story byte 1E to 5 and byte 11 to 0E, call event 0505, then
; jump to event 020B.
Event20CObserved:
  emit SomSetStoryVariable, { selector = (RAM_EARLY_STORY_MILESTONE & $FF), value = $05 }
  emit SomSetStoryVariable, { selector = $11, value = $0E }
  %SomCallEvent($0505)
  %SomJumpEvent($020B)
  emit SomEndEvent

; Event $020D. Jump to event $020B.
Event020DJumpTo020B:
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$20B].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomEndEvent

; Event $020E. Jump to event $020B.
Event020EJumpTo020B:
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$20B].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomEndEvent

; Event $020F. The Elder asks the party to reconsider helping the Sprite.
Event020FElderAsksPartyToReconsider:
  emit SomOpenDialogueWindow
  text SomDialogue, " You don't mean that!\n Please help him!\n"
  emit SomSetDialogueSegmentControl, { flags = $02 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $04 }
  text SomDialogue, "Okay."
  emit SomAppendChoiceColumn, { column = $0B }
  text SomDialogue, "No way! )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$20F].offset - EventScriptPointersC9[$200].offset) / 2)))
  %SomJumpEvent($01CF)
  %SomJumpEvent($020F)
  emit SomEndEvent

; Event $0210. The Elder asks the party to take care of the Sprite.
Event0210ElderEntrustsSpriteToParty:
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Please take care of\n the little guy!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0211. Exhibit operator says he is not the Elder and offers to show his attraction.
Event0211ExhibitOperatorOffersTour:
  text SomDialogue, "DWARF:Elder? Me? Naw, I run\n a show. Wanna see it?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0212. Jema reports the Empire has withdrawn, gives the party an item, and warns that
; time is short.
Event212JemaUpperLandGuidance:
  emit SomTestStoryRange, { selector = $59, inclusiveBounds = $1F }
  %SomJumpEvent($0213)
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:The Imperial forces\n have drawn back."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " We managed to defeat\n their monsters in\n Pandora, too."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I got this from one of\n them. You should have it."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  %SomCallEvent($0504)
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "! We're running\n out of time..!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I'll return home, and stop\n the Empire there."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Only a restored Mana Sword\n can beat the Fortress."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Talk to the Cannon Travel\n man in Potos. He'll send\n you to the Upper Land."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $59 }
  emit SomEndEvent

; Event $0213. Jema says he is leaving to see Sage Luka.
Event213JemaFarewell:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:I have business with\n Sage Luka. Bye for now."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0214 ends immediately.
Event0214End:
  emit SomEndEvent

; Event $0215 ends immediately.
Event0215End:
  emit SomEndEvent

; Event $0216 ends immediately.
Event0216End:
  emit SomEndEvent

; Event $0217 ends immediately.
Event0217End:
  emit SomEndEvent

; Event $0218. Sprite gives the seasonal route clue: walk spring through winter, then spring
; again.
Event218SpriteSeasonPathClue:
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Walk the seasons from\n spring to winter, spring\n again and we can enter... "
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0219. A speaker reacts that a sound came from the right.
Event219Observed:
  emit SomIncrementStoryNibble, { selector = $21 }
  emit SomReloadMapPieces
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $FF }
  emit SomQueueAudioRequest, { command = $02, id = $1D, parameter2 = $0F, parameter3 = $FF }
  emit SomOpenDialogueWindow
  text SomDialogue, "  That was from the right!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $021A ends immediately.
Event021AEnd:
  emit SomEndEvent

; Event $021B ends immediately.
Event021BEnd:
  emit SomEndEvent

; Observed event 021C
; Event $021C. Test story bytes 0D and 0E and conditionally jump to events 021D or 021E;
; otherwise jump to 021F.
Script021CWoods:
  emit SomTestStoryRange, { selector = (RAM_GIRL_AVAILABILITY_STAGE & $FF), inclusiveBounds = $00 }
  %SomJumpEvent($021D)
  emit SomTestStoryRange, { selector = $0E, inclusiveBounds = $00 }
  %SomJumpEvent($021E)
  %SomJumpEvent($021F)
  emit SomEndEvent

; Event $021D. Traveler says a girl entered the Haunted Forest alone.
Event021DTravelerSawGirlEnterHauntedForest:
  emit SomOpenDialogueWindow
  text SomDialogue, "A witch lives up ahead\nin the Haunted Forest."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Some poor girl went in\nthere alone! Oh, dear!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $021E. Traveler recalls seeing a child swept into Gaia's Navel by floodwater.
Event021ETravelerSawChildInFlood:
  emit SomOpenDialogueWindow
  text SomDialogue, "There are many monsters\nin Gaia's Navel."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "I saw the floodwaters\nsweep some kid into it!!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Flower man: You are safe.
; Event $021F. Traveler is relieved that the party is safe.
Script021FWoods:
  emit SomOpenDialogueWindow
  text SomDialogue, "You're safe! Whew!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0220. Kippo Village introduction.
Event0220WelcomeToKippoVillage:
  emit SomOpenDialogueWindow

; Dialogue identifies the current place as Kippo Village.
Event220KippoVillageGreetingText:
  text SomDialogue, "This is Kippo Village."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0221. Resident directs the party north to Gaia's Navel and the dwarves.
Event0221DirectionsToGaiasNavelDwarves:
  emit SomOpenDialogueWindow
  text SomDialogue, "To the north is Gaia's\nNavel. Dwarves live there."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0222. A child identifies the village shop as their father's.
Event0222ChildDescribesFathersShop:
  emit SomOpenDialogueWindow
  text SomDialogue, "Dad owns the store here."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0223. A woman remarks that her husband's brothers look alike.
Event0223WomanDescribesSimilarLookingBrothers:
  emit SomOpenDialogueWindow
  text SomDialogue, "My husband's brothers all\nlook alike!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0224. A cannon operator identifies his own home and says his wife is upstairs.
Event0224CannonOperatorIdentifiesHome:
  emit SomOpenDialogueWindow
  text SomDialogue, "CANNON MAN:Dis's my home.\n Da misses is upstairs."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0225. A resident comments on Kippo's reaction to news of the kingdom.
Event0225KippoReactsToNews:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $8F }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$228].offset - EventScriptPointersC9[$200].offset) / 2)))
  text SomDialogue, "I heard about the kingdom.\nIt's too laid back here!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0226. A parent says Dyluck has been too busy to visit.
Event0226DyluckTooBusyToVisit:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $1A, inclusiveBounds = $8F }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$227].offset - EventScriptPointersC9[$200].offset) / 2)))
  text SomDialogue, "My son Dyluck's too busy\nto visit me!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0227. Dyluck's mother insists he is safe after hearing he is missing.
Event0227DyluckMotherInsistsHeIsSafe:
  text SomDialogue, "DYLUCK'S MOTHER:Dyluck's\n missing? Oh, "
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, "...\n I'm sure he's fine."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Don't worry! He IS fine!\n A mother knows these\n things!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent((EventScriptPointersC9[$059].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomEndEvent

; Event $0228. Dyluck's father reacts to news of his disappearance.
Event0228DyluckFatherLearnsHeIsMissing:
  text SomDialogue, "DYLUCK'S FATHER:!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "..."
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  text SomDialogue, "\n You don't say..."
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  text SomDialogue, "Dyluck's..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event 229.
; Event $0229. Queue audio request 02/72/0F/88, increment the low nibble of story byte 1C,
; reload map pieces, and return.
Event229Observed:
  emit SomQueueAudioRequest, { command = $02, id = $72, parameter2 = $0F, parameter3 = $88 }
  emit SomIncrementStoryNibble, { selector = $1C }
  emit SomReloadMapPieces
  emit SomReturnFromCall
  emit SomEndEvent

; Event 22A.
; Event $022A. Queue audio request 02/72/0F/88, increment the low nibble of story byte 1D,
; reload map pieces, and return.
Event22AObserved:
  emit SomQueueAudioRequest, { command = $02, id = $72, parameter2 = $0F, parameter3 = $88 }
  emit SomIncrementStoryNibble, { selector = $1D }
  emit SomReloadMapPieces
  emit SomReturnFromCall
  emit SomEndEvent

; Event 22B.
; Event $022B. Call event 0791, increment the low nibbles of story bytes 1C and 1D, reload map
; pieces, and call event 078C.
Event22BObserved:
  %SomCallEvent($0791)
  emit SomIncrementStoryNibble, { selector = $1C }
  emit SomIncrementStoryNibble, { selector = $1D }
  emit SomReloadMapPieces
  %SomCallEvent($078C)
  emit SomEndEvent

; Event 22C.
; Event $022C. Test story bytes 1C and 1D and conditionally call event 0229 or jump to 022B.
Event22CObserved:
  emit SomTestStoryRange, { selector = $1C, inclusiveBounds = $00 }
  %SomCallEvent($0229)
  emit SomTestStoryRange, { selector = $1D, inclusiveBounds = $11 }
  %SomJumpEvent($022B)
  emit SomEndEvent

; Event 22D.
; Event $022D. Test story bytes 1D and 1C and conditionally call event 022A or jump to 022B.
Event22DObserved:
  emit SomTestStoryRange, { selector = $1D, inclusiveBounds = $00 }
  %SomCallEvent($022A)
  emit SomTestStoryRange, { selector = $1C, inclusiveBounds = $11 }
  %SomJumpEvent($022B)
  emit SomEndEvent

; Event $022E. Gnome thanks the party, apologizes for using them, and agrees to serve the
; Sprite.
Event22EGnomeMagic:
  %SomCallEvent($047E)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GNOME:Phew! Thanks! That\n oaf was ALWAYS bugging me."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Forgive me. I used you to\n get some relief."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Dolt! Serve ME and\n maybe I'll forgive you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Otherwise, I'll throw you\n to my servant, "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "GNOME:Aieee! No!\n Let me be your servant!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":HEY! Who're YOU\n calling a servant?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "GNOME:Oh dear! Anyway,\n call me anytime, anywhere."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Now, close your eyes..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomScreenTint, { mode = $06, targetRgbFlags = $43FF }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomScreenEffect, { mode = $07 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GNOME:Both you and your\n wife may summon me."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":WHAT?!"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $02, action = $80 }
  emit SomWaitForActorActions
  text SomDialogue, " ME married\n to...THAT?!"
  emit SomLoopActorAction, { actorSelector = $02, action = $A6 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":I like your style,\n Gnome!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "GNOME:Well, that's that!\n Be seeing you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $A8 }
  emit SomRefreshRoomActors
  emit SomIncrementStoryNibble, { selector = $18 }
  %SomJumpEvent($0580)
  emit SomEndEvent

; Event $022F. The party refuses to leave their companion behind.
Event022FPartyRefusesToLeaveCompanion:
  text SomDialogue, "We can't leave "
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, "'s\nlike this."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomChangeRoom, { opcode = $19, exitIdLow = $34 }
  emit SomEndEvent

; Event $0230. Call event $07CE with a continuation to call event $078D.
WaterPalaceEvent230Observed:
  %SomCallEvent($07CE)
  %SomCallEvent($078D)
  emit SomEndEvent

; Event $0231. Test story bytes 11 and A9, conditionally transfer, and call event 07CD.
WaterPalaceEvent231Observed:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $0C }
  %SomJumpEvent($00AE)
  emit SomChangeRoom, { opcode = $19, exitIdLow = $40 }
  emit SomTestStoryRange, { selector = $A9, inclusiveBounds = $1F }
  %SomJumpEvent($070B)
  %SomCallEvent($07CD)
  emit SomEndEvent

; Event $0232. If RAM_ROOM_MECHANISM_STATE_A9 equals $00, jump to event $0235. Otherwise jump to
; event $070B.
WaterPalaceEvent232Observed:
  emit SomTestStoryRange, { selector = $A9, inclusiveBounds = $00 }
  %SomJumpEvent($0235)
  %SomJumpEvent($070B)
  emit SomEndEvent

; Event $0233. Call events 0500 and 0784, set the low nibble of story byte A9 to 1, reload map
; pieces, and jump to event 070B.
WaterPalaceEvent233TonpoleEncounter:
  %SomCallEvent($0500)
  %SomCallEvent($0784)
  emit SomSetStoryVariable, { selector = $A9, value = $01 }
  emit SomReloadMapPieces
  %SomJumpEvent($070B)
  emit SomEndEvent

; Event $0234. Jump to event $070B.
Event0234JumpTo070B:
  %SomJumpEvent(($0700 | ((EventScriptPointersCA[$30B].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomEndEvent

; Event $0235. The party reacts with surprise.
WaterPalaceEvent235WaterfallEncounterChoreography:
  emit SomIncrementStoryNibble, { selector = $FF }
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $30 }
  emit SomWaitForActorActions
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, " What the...!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $FF }
  emit SomEndEvent

; Event $0236. A gnome confronts the party; Sprite insults him and challenges him.
Event236GnomeConfrontation:
  emit SomIncrementStoryNibble, { selector = $18 }
  %SomCallEvent($047E)
  emit SomOpenDialogueWindow
  text SomDialogue, "  You can't barge in here!\n  We gnomes won't allow it!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":What a wind bag!\nGNOME:Little brat!\n"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0787)
  emit SomPlayActorAction, { actorSelector = $03, action = $00 }
  emit SomWaitForActorActions
  %SomCallEvent($0787)
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomPlayActorAction, { actorSelector = $03, action = $01 }
  emit SomWaitForActorActions
  %SomCallEvent($0787)
  emit SomWaitForInputOrTimer, { timerOrInput = $02 }
  emit SomPlayActorAction, { actorSelector = $03, action = $02 }
  emit SomWaitForActorActions
  %SomCallEvent($0787)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Take this!\n"
  emit SomPlayActorAction, { actorSelector = $03, action = $00 }
  emit SomWaitForActorActions
  %SomCallEvent($0787)
  text SomDialogue, "GNOME:This is an outrage!"
  %SomCallEvent($0787)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0785)
  emit SomScreenEffect, { mode = $02 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GNOME:Oh, oh...\n I'm out of here!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $18 }
  emit SomRefreshRoomActors
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Look! Back there!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $18 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $4B }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $0237. Increment the low nibble of story byte 18, call event 0502, change room, call
; event 07D2, and increment the low nibble of story byte A8.
Event237FireGigasVictory:
  emit SomIncrementStoryNibble, { selector = $18 }
  %SomCallEvent($0502)
  emit SomChangeRoom, { opcode = $18, exitIdLow = $DE }
  %SomCallEvent($07D2)
  emit SomIncrementStoryNibble, { selector = $A8 }
  emit SomEndEvent

; Event 238.
; Event $0238. Set the low nibble of story byte 61 to 4, test byte 18, and conditionally jump to
; events 072A or 071D.
Event238Observed:
  emit SomSetStoryVariable, { selector = $61, value = $04 }
  emit SomTestStoryRange, { selector = $18, inclusiveBounds = $05 }
  %SomJumpEvent($072A)
  %SomJumpEvent($071D)
  emit SomEndEvent

; Event 239.
; Event $0239. Call event 0351, test story bytes 18 and 99, and conditionally jump to events.
Event239Observed:
  %SomCallEvent($0351)
  emit SomTestStoryRange, { selector = $18, inclusiveBounds = $2F }
  %SomJumpEvent($0000)
  emit SomTestStoryRange, { selector = $99, inclusiveBounds = $11 }
  %SomJumpEvent($0038)
  emit SomEndEvent

; Event $023A. The party examines the Underground Palace Orb and considers seeking Elinee's
; help.
Event023AUndergroundPalaceOrbAndElinee:
  emit SomTestStoryRange, { selector = $11, inclusiveBounds = $DF }
  %SomJumpEvent((EventScriptPointersC9[$000].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomOpenDialogueWindow
  text SomDialogue, "What's this Crystal Orb do?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Elder said the witch\n used it to seal off\n this place."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n We have to get her help!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $023B. The party identifies the stage room.
Event23BStageRoomWarning:
  emit SomTestStoryRange, { selector = $18, inclusiveBounds = $3F }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($0000)
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the stage room...\n"
  emit SomTestActorFieldAtLeast, { actorSelector = $03, fieldOffset = $91, literal = $80 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($022F)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($0236)
  emit SomEndEvent

; Event $023C. Neko offers Save, Buy, and Sell after greeting the party in fair weather.
Event23CNekoMoogleVillageShop:
  emit SomOpenDialogueWindow
  text SomDialogue, "NEKO:Purrfect weather!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  %SomCallEvent($0480)
  emit SomPresentSuspendedDialogueService
; OpenLiveMoneyWindow in the original bounded event storage.
  emit SomShowCurrentMoney
  text SomDialogue, " What can I do for you?\n"
; SetDialogueSegmentControl in an original bounded event record.
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
; ResetChoiceColumns in an original bounded event record.
  emit SomResetChoiceColumns
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Save"
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "Buy"
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $12 }
  text SomDialogue, "Sell )"
; DispatchDialogueChoice in the original bounded event storage.
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($004F)
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($0306)
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($0313)
; EndEvent in the original bounded event storage.
  emit SomEndEvent

; Event $023D. Watts remarks on the fresh air after leaving the underground village.
Event23DWattsFreshAir:
  emit SomTestStoryRange, { selector = $14, inclusiveBounds = $FF }
  %SomJumpEvent($023E)
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:I decided to get out\n of that hole!\n Just smell this fresh air!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $14, value = $0F }
  %SomJumpEvent($023E)
  emit SomEndEvent

; Event $023E. Call events 0480 and 0060, then jump to event 01B7.
Event23EObserved:
  %SomCallEvent($0480)
  %SomCallEvent($0060)
  %SomJumpEvent($01B7)
  emit SomEndEvent

; Event $023F. The party spots something and decides to leave.
Event023FPartySpotsSomethingAndLeaves:
  emit SomHoldPartyControl
  emit SomChangeRoom, { opcode = $19, exitIdLow = $F1 }
  emit SomOpenDialogueWindow
  text SomDialogue, "There's something here!\nLet's split!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomChangeRoom, { opcode = $19, exitIdLow = $F2 }
  %SomJumpEvent($0619)
  emit SomEndEvent

; Event $0240. Change room, clear the low nibble of story byte 54, and end the event.
Event240Observed:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $DF }
  emit SomSetStoryVariable, { selector = (RAM_WHIP_ADVICE_AND_UPPER_LAND_TRANSITION_STAGE & $FF), value = $00 }
  emit SomEndEvent

; Event $0241. Change room, test story byte 54 and conditionally increment its low nibble.
Event0241ChangeRoomAndAdvanceStory54:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $DE }
  emit SomTestStoryRange, { selector = $54, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $54 }
  emit SomEndEvent

; Event $0242. Change room, clear the low nibble of story byte 54, and end the event.
Event0242ChangeRoomAndClearStory54:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $FC }
  emit SomSetStoryVariable, { selector = $54, value = $00 }
  emit SomEndEvent

; Event $0243. Change room, test story byte 54 and conditionally increment its low nibble.
Event0243ChangeRoomAndAdvanceStory54:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $FB }
  emit SomTestStoryRange, { selector = $54, inclusiveBounds = $11 }
  emit SomIncrementStoryNibble, { selector = $54 }
  emit SomEndEvent

; Event $0244. Load map exit $202 and clear the low nibble of the Upper Land transition stage.
Event0244LoadExit202AndClearUpperLandStage:
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $02 }
  emit SomSetStoryVariable, { selector = $54, value = $00 }
  emit SomEndEvent

; Event $0245. Advance the Upper Land transition stage when it is two and select an exit from
; the story phase.
Event0245AdvanceUpperLandStageAndSelectExit:
  emit SomTestStoryRange, { selector = (RAM_WHIP_ADVICE_AND_UPPER_LAND_TRANSITION_STAGE & $FF), inclusiveBounds = $22 }
  emit SomIncrementStoryNibble, { selector = (RAM_WHIP_ADVICE_AND_UPPER_LAND_TRANSITION_STAGE & $FF) }
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $02 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $01 }
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $3F }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $E1 }
  emit SomEndEvent

; Event $0246. Reset the Upper Land transition stage and select an exit from the story phase.
Event0246ResetUpperLandStageAndSelectExit:
  emit SomSetStoryVariable, { selector = (RAM_WHIP_ADVICE_AND_UPPER_LAND_TRANSITION_STAGE & $FF), value = $00 }
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $02 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $E6 }
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $3F }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $E0 }
  emit SomEndEvent

; Event $0247. Change room, test story byte 54, and conditionally jump to event 024D.
Event247Observed:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $E7 }
  emit SomTestStoryRange, { selector = (RAM_WHIP_ADVICE_AND_UPPER_LAND_TRANSITION_STAGE & $FF), inclusiveBounds = $33 }
  %SomJumpEvent($024D)
  emit SomEndEvent

; Event $0248. Test story byte 20 twice for conditional jumps, then change room and jump to
; event 0711.
Event248Observed:
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $01 }
  %SomJumpEvent($023F)
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $22 }
  %SomJumpEvent($0249)
  emit SomChangeRoom, { opcode = $19, exitIdLow = $F9 }
  %SomJumpEvent($0711)
  emit SomEndEvent

; Event $0249. Load map exit $1F1 with a continuation to jump to event $070E.
Event249Observed:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $F1 }
  %SomJumpEvent($070E)
  emit SomEndEvent

; Event $024A. Moogle greeting.
Event24AMoogleVillageGreeting:
  emit SomOpenDialogueWindow
  text SomDialogue, "MOOGLE:Kupi! Kupoppo!"
  emit SomTestStoryRange, { selector = $21, inclusiveBounds = $00 }
  %SomJumpEvent($0258)
  emit SomTestStoryRange, { selector = $21, inclusiveBounds = $11 }
  %SomJumpEvent($0218)
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $024B. The party realizes the Moogle is crying because Pebblers took over its village.
Event24BMoogleCryingTranslation:
  emit SomOpenDialogueWindow
  text SomDialogue, "MOOGLE:...Puu...\n"
  emit SomTestStoryRange, { selector = $20, inclusiveBounds = $2F }
  %SomJumpEvent($05FF)
  emit SomSetStoryVariable, { selector = $20, value = $02 }
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Listen!\n He's laughing!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":No, crying.\n Pebblers have taken over\n their village."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $024C. The party celebrates that the Moogles can return to their village.
Event24CMoogleVillageRescued:
  emit SomTestActorFieldAtMost, { actorSelector = $04, fieldOffset = $80, literal = $E9 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($024E)
  emit SomTestActorFieldAtMost, { actorSelector = $05, fieldOffset = $80, literal = $E9 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($024E)
  emit SomTestActorFieldAtMost, { actorSelector = $06, fieldOffset = $80, literal = $E9 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($024E)
  emit SomOpenDialogueWindow
  text SomDialogue, "The Moogles can come back\nto the village now!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $20, value = $03 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $F0 }
  %SomJumpEvent($0711)
  emit SomEndEvent

; Event $024D. Jump to event $0219 if RAM_UPPER_LANDS_SPRITE_ROUTE_STATE is $01. Otherwise end.
Event24DObserved:
  emit SomTestStoryRange, { selector = $21, inclusiveBounds = $11 }
  %SomJumpEvent($0219)
  emit SomEndEvent

; Event $024E. Load map exit $1F2 with a continuation to jump to event $0619.
Event024ELoadExit1F2ThenJump0619:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $F2 }
  %SomJumpEvent($0619)
  emit SomEndEvent

; Event $024F. A resident reports that the Empire sent monsters into the palace.
Event024FEmpireMonstersInPalace:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Empire sent monsters\ninto the palace!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0250. Sprite returns to find the village devastated and notices something nearby.
Event250SpriteVillageDevastated:
  emit SomTestStoryRange, { selector = $22, inclusiveBounds = $11 }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($0704)
  emit SomTestStoryRange, { selector = $22, inclusiveBounds = $2F }
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($07CB)
  emit SomIncrementStoryNibble, { selector = $22 }
  %SomCallEvent($047E)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":I'm baaack!\n"
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $20 }
  emit SomWaitForActorActions
  %SomCallEvent($073E)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, " ..? What the...?\n"
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomLoopActorAction, { actorSelector = $01, action = $80 }
  emit SomLoopActorAction, { actorSelector = $02, action = $80 }
  emit SomLoopActorAction, { actorSelector = $03, action = $A7 }
  text SomDialogue, " The village is a shambles!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n What on earth happened?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomCallEvent($079A)
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $00 }
  emit SomWaitForActorActions
  text SomDialogue, " Hey! Something's here!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $0251. Call event 0506, increment the low nibble of story byte 22, set byte 21 to 3,
; refresh actors, reload map pieces and call event 07CB.
Event251Observed:
  %SomCallEvent($0506)
  emit SomIncrementStoryNibble, { selector = $22 }
  emit SomSetStoryVariable, { selector = $21, value = $03 }
  emit SomRefreshRoomActors
  emit SomReloadMapPieces
  %SomCallEvent($07CB)
  emit SomEndEvent

; Event $0252. Jump to event $04E2.
Event252GrandpaConversationDispatch:
  %SomJumpEvent($04E2)
  emit SomEndEvent

; Event $0253. Grandpa offers to heal the party and asks whether to save the game.
Event253GrandpaHealingAndSave:
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "GRANDPA:Let me fix you up!\n"
  %SomCallEvent($041B)
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $84 }
  text SomDialogue, " Shall I save your game?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($0257)
  emit SomRunSystemOperation, { operation = $06 }
  %SomJumpEvent($0257)
  emit SomEndEvent

; Event $0254. Test story byte 21 for two conditional event jumps, then change room.
Event0254RouteRoomChangeByStory21:
  emit SomTestStoryRange, { selector = $21, inclusiveBounds = $DD }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$255].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomTestStoryRange, { selector = $21, inclusiveBounds = $DD }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$256].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomChangeRoom, { opcode = $18, exitIdLow = $30 }
  emit SomEndEvent

; Event $0255. Load map exit $040 with a continuation to jump to event $0704.
Event0255LoadExit040ThenJump0704:
  emit SomChangeRoom, { opcode = $18, exitIdLow = $40 }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $0256. Load map exit $040 with a continuation to jump to event $0704.
Event0256LoadExit040ThenJump0704:
  emit SomChangeRoom, { opcode = $18, exitIdLow = $40 }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $0257. Grandpa sends the party off with a farewell before the Wind Palace.
Event257WindPalaceEntry:
  emit SomOpenDialogueWindow
  text SomDialogue, "GRANDPA:Take care!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0258. The Sprite recovers lost memories.
Event258SpriteMemoryReturns:
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomIncrementStoryNibble, { selector = $21 }
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Ohh...my head.\n ...unh..."
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, "\n"
  %SomCallEvent($0410)
  emit SomPlayActorAction, { actorSelector = $03, action = $8D }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What's wrong?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Yippie! I can\n remember everything!"
  %SomJumpEvent($0218)
  emit SomEndEvent

; Event $0259. After landing, the party asks the Sprite to lead them through the forest.
Event259SpriteForgotForestRoute:
  emit SomIncrementStoryNibble, { selector = $20 }
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ", your home's\n here in the Great Forest,\n right? Lead on!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Um..."
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "Huh?\n I...hit my head again when\n we landed..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Lovely...this might\n take a while."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $025A. Call, story predicate, and jump
; Event $025A. Call event 0352, test story byte 9A, conditionally jump to 025B and call event
; 0799.
Event25AObserved:
  %SomCallEvent($0352)
  emit SomTestStoryRange, { selector = $9A, inclusiveBounds = $11 }
  %SomJumpEvent($025B)
  %SomCallEvent($0799)
  emit SomEndEvent

; Event $025B. Call, ordinary commands, and stored End
; Event $025B. Call event 0794, set the low nibble of story byte 20 to 4, refresh actors and
; reload map pieces.
Event25BObserved:
  %SomCallEvent($0794)
  emit SomSetStoryVariable, { selector = $20, value = $04 }
  emit SomRefreshRoomActors
  emit SomReloadMapPieces
  emit SomEndEvent

; Event $025C ends immediately.
Event25CObserved:
  emit SomEndEvent

; Event $025D. Castle guards require the King's permission before allowing entry.
; OpenDialogueWindow in an original bounded event record.
Event025DCastleGuardRequiresKingsPermission:
  emit SomOpenDialogueWindow
  text SomDialogue, "Get the king's permission\nfirst!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $025E. The guard allows the party to pass.
; OpenDialogueWindow in an original bounded event record.
Event025ECastleGuardGrantsPassage:
  emit SomOpenDialogueWindow
  text SomDialogue, "You may pass!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; The king is inside Fung Castle.
; Event $025F. A resident confirms the King is inside.
Event25FKingInside:
  emit SomOpenDialogueWindow
  text SomDialogue, "The king's inside."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0260. Jump command with trailing stored byte
; Event $0260. Jump to event $061C.
Event260Observed:
  %SomJumpEvent($061C)
  emit SomEndEvent

; Event $0261. Jump command with trailing stored byte
; Event $0261. Jump to event $04E3 (Truffle Legend Dialogue).
Event261Observed:
  %SomJumpEvent($04E3)
  emit SomEndEvent

; The nobleman praises Truffle and calls him reckless.
; Event $0262. Nobleman King Truffle Dialogue
Event0262NoblemanKingTruffleDialogue:
Event262NoblemanDescribesTruffle = Event0262NoblemanKingTruffleDialogue
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $8F }
  %SomJumpEvent($026A)
  text SomDialogue, "NOBLEMAN:King Truffle\n is a splendid ruler!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n However, he's reckless!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Describe ancestral dragon riders and the white-dragon rumor.
; Event $0263. White Dragon Rumor Dialogue
Event0263WhiteDragonRumorDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, " Our ancestors once rode\n flying animals.\n White dragons, I believe!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $8F }
  %SomJumpEvent($03C0)
  text SomDialogue, " Amazingly, a white dragon\n was spotted yesterday in\n a cave to the north!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Describe the Mana Beast legend and related animals.
; Event $0264. Mana Beast Legend Dialogue
Event0264ManaBeastLegendDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "Legend has it that a Mana\nBeast took on the Fortress."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Animals similar to Mana\nbeasts live in our world!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Sometimes you see them\nflying through the woods."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Report a white-dragon sighting.
; Event $0265. White Dragon Sighting Dialogue
Event0265WhiteDragonSightingDialogue:
Event265WhiteDragonSighted = Event0265WhiteDragonSightingDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "I saw a white dragon!\nThey're supposed to be\nextinct!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $8F }
  %SomJumpEvent($03C1)
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $0266. Call followed by stored End
; Event $0266. Call event $079B with End as the continuation.
Event266Observed:
  %SomCallEvent($079B)
  emit SomEndEvent

; Watts greets the returning party.
; Event $0267. Watts is relieved the party has not left yet.
Event267Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:Whew! I thought you'd\n already left!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomWaitForActorActions
  %SomJumpEvent($023E)
  emit SomEndEvent

; Greeting after hearing about the party.
; Event $0268. A resident says someone has told them about the party.
Event268Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "This man's told me allabout you."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0269. King Truffle encourages the party.
Event0269KingTruffleEncouragesParty:
  text SomDialogue, "TRUFFLE:I'm rooting for you!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $026A. A nobleman recognizes the party as the legendary knight and recalls the serpent
; that killed the last king.
Event026ANoblemanRecallsKnightAndSerpent:
  text SomDialogue, "NOBLEMAN:You ARE the knight!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, " A vile serpent took our\n last king."
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomWaitForActorActions
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $026B. Clear the low nibble of story byte 0A, queue audio request F1/00/00/00, and
; return.
Event26BScript:
  emit SomSetStoryVariable, { selector = $0A, value = $00 }
  emit SomQueueAudioRequest, { command = $F1, id = $00, parameter2 = $00, parameter3 = $00 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $026C. Call the shared phase and audio reset when the event phase is in $01-$0F, then
; jump to $061C.
Event26CObserved:
  emit SomTestStoryRange, { selector = $0A, inclusiveBounds = $1F }
  %SomCallEvent($026B)
  %SomJumpEvent($061C)
  emit SomEndEvent

; Welcome the party to Matango.
; Event $026D. Welcome To Matango Dialogue
Event026DWelcomeToMatangoDialogue:
Event26DWelcomeToMatango = Event026DWelcomeToMatangoDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "Welcome to Matango!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Describe the peaceful Matango inhabitants.
; Event $026E. Peaceful Matango Dialogue
Event026EPeacefulMatangoDialogue:
Event26EObserved = Event026EPeacefulMatangoDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "Unlike others of our kind,\nwe're peaceful!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Identify Fung Castle as King Truffle's home.
; Event $026F. A resident identifies Fung Castle as King Truffle's home.
Event26FFungCastle:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is Fung Castle, home\nof King Truffle."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Warn about the dangerous forest.
; Event $0270. Forest Danger Warning Dialogue
Event0270ForestDangerWarningDialogue:
Event270Observed = Event0270ForestDangerWarningDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "The forest has become a\ndangerous place..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Explain the Matango greeting.
; Event $0271. Matango Greeting Dialogue
Event0271MatangoGreetingDialogue:
Event271MatangoGreeting = Event0271MatangoGreetingDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "We say “MATANGO” to greet\neach other!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Explain the Gontma farewell.
; Event $0272. Gontma Farewell Dialogue
Event0272GontmaFarewellDialogue:
Event272GontmaFarewell = Event0272GontmaFarewellDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "“GONTMA” means goodbye!\n"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Ask the party to stay.
; Event $0273. Not Leaving Yet Dialogue
Event0273NotLeavingYetDialogue:
Event273Observed = Event0273NotLeavingYetDialogue
  emit SomOpenDialogueWindow
  text SomDialogue, "Not leaving yet, I hope!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Explain that the inhabitants cannot fight monsters.
; Event $0274. A resident says they are not equipped to fight monsters.
Event274Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "We aren't equipped to fight\nmonsters."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Suggest asking King Truffle for help.
; Event $0275. A resident recommends seeking help from King Truffle.
Event275Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm sure King Truffle can\nhelp you!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0276. King Truffle says he is counting on the party.
Event0276KingTruffleCountsOnParty:
  emit SomOpenDialogueWindow
  text SomDialogue, "TRUFFLE:I'm counting on you!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Truffle reports that Flammie is doing fine.
; Event $0277. Truffle Flammie Status Dialogue
Event0277TruffleFlammieStatusDialogue:
Event277FlammieDoingFine = Event0277TruffleFlammieStatusDialogue
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "TRUFFLE:Hellooo!!\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, " Flammie is doing fine!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0278. King Truffle explains Flammie's flight controls and points to the Lofty
; Mountains.
Event278Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "TRUFFLE:How do you like\n riding Flammie?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " When you get lost up there, use his special powers."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Press START to see the map."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, " L/R buttons change modes."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " You'll find the Lofty\n Mountains to the southwest. What you seek is there."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Visit me again, okay!?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $08 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $24, value = $0A }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0279. King Truffle praises the party for caring for Flammie.
Event0279KingTruffleThanksFlammiesCaretakers:
  emit SomOpenDialogueWindow
  text SomDialogue, "TRUFFLE:You're taking fine\n care of Flammie!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $027A ends immediately.
Event027AEnd:
  emit SomEndEvent

; Event $027B ends immediately.
Event027BEnd:
  emit SomEndEvent

; Announce falling rock after opening the cave route.
; Event $027C. Falling Rock Heard Dialogue
Event027CFallingRockHeardDialogue:
Event27CFallingRockHeard = Event027CFallingRockHeardDialogue
  emit SomIncrementStoryNibble, { selector = $24 }
  emit SomRefreshRoomActors
  %SomCallEvent($0798)
  emit SomOpenDialogueWindow
  text SomDialogue, "\n  Heard the sound of\n  falling rock somewhere..."
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $027D. Exit, call, story predicate, and End
; Event $027D. Change room, call event 07CD, test story byte 24 and conditionally increment it.
Event27DObserved:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $6E }
  %SomCallEvent($07CD)
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $55 }
  emit SomIncrementStoryNibble, { selector = $24 }
  emit SomEndEvent

; Event $027E. Two story predicates and a jump
; Event $027E. Call event 0350, test story bytes 24 and 98, conditionally jump and call event
; 0799.
Event27EObserved:
  %SomCallEvent($0350)
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $4F }
  %SomJumpEvent($0000)
  emit SomTestStoryRange, { selector = $98, inclusiveBounds = $11 }
  %SomJumpEvent($027C)
  %SomCallEvent($0799)
  emit SomEndEvent

; Event $027F. Cannon Travel posts a temporary fuse shortage.
Event027FCannonTravelFuseShortage:
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $8F }
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$206].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, " “Temporarily out of fuses.\n Cannon Travel”"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0280. Story predicate, jump, ordinary command, End
; Event $0280. End if the shared event phase is $01. Otherwise submit song request $16 with
; parameters $18/$48.
Event280Observed:
  emit SomTestStoryRange, { selector = $0A, inclusiveBounds = $11 }
  %SomJumpEvent($0000)
  emit SomQueueAudioRequest, { command = $01, id = $16, parameter2 = $18, parameter3 = $48 }
  emit SomEndEvent

; Event $0281. Story predicate and jump
; Event $0281. Jump to event $0704 if RAM_MATANGO_ROUTE_STAGE is in $00-$04. Otherwise end.
Event281Observed:
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $04 }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event $0282. Three calls, ordinary command, and End
; Event $0282. Call the setup and Sword acquisition events, set Matango route stage to 5, and
; refresh the actors.
Event282Observed:
  %SomCallEvent($041B)
  %SomCallEvent($0501)
  %SomCallEvent($07CD)
  emit SomSetStoryVariable, { selector = $24, value = $05 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0283 ends immediately.
Event0283End:
  emit SomEndEvent

; Event $0284. Jump with trailing stored zero
; Event $0284. Jump to event $04E4 (Flammie Rescue Dialogue).
Event284Observed:
  %SomJumpEvent($04E4)
  emit SomEndEvent

; Event $0285. Story predicate and jump
; Event $0285. Jump to event $027D if RAM_MATANGO_ROUTE_STAGE is in $05-$0F. Otherwise end.
Event285Observed:
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $5F }
  %SomJumpEvent($027D)
  emit SomEndEvent

; Event $0286. Test story byte 24 around a room change and optional call to event 07CD.
Event0286ChangeRoomAndTestStory24:
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $5F }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $6F }
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $5F }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$3CD].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomEndEvent

; Event $0287. Story predicate, state commands, call, and End
; Event $0287. Test story byte 24, conditionally jump, set bytes 24 and 0A, and call event 07CD.
Event287Observed:
  emit SomTestStoryRange, { selector = $24, inclusiveBounds = $4F }
  %SomJumpEvent($070E)
  emit SomSetStoryVariable, { selector = $24, value = $03 }
  emit SomSetStoryVariable, { selector = $0A, value = $01 }
  %SomCallEvent($07CD)
  emit SomEndEvent

; Event $0288. Test story byte 28, conditionally jump, call event 07C2, and change room.
DesertEvent288Observed:
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $0D }
  %SomJumpEvent($0289)
  %SomCallEvent($07C2)
  emit SomChangeRoom, { opcode = $19, exitIdLow = $94 }
  emit SomEndEvent

; Event $0289. The exhausted party struggles through the desert and decides to find a town.
DesertEvent289DesertLanding:
  %SomCallEvent($07C2)
  %SomCallEvent($047E)
  emit SomTestStoryRange, { selector = $36, inclusiveBounds = $1F }
  %SomJumpEvent($0000)
  %SomCallEvent($005D)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Pfepp...pfepp!\n Ick...covered with sand..!\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":What a barren place."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  %SomCallEvent($0058)
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Let's find a town\n before we shrivel up!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $36 }
  emit SomEndEvent

; Event $028A. The party, parched in the desert, spots help in the distance.
DesertEvent28ADesertExhaustion:
  emit SomHoldPartyControl
  emit SomLoopActorAction, { actorSelector = $01, action = $89 }
  emit SomLoopActorAction, { actorSelector = $02, action = $89 }
  emit SomLoopActorAction, { actorSelector = $03, action = $89 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomLoopActorAction, { actorSelector = $03, action = $A7 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Throat's...so dry...\n can't go on!\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":We're finished..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":LOOK! Over there!\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $20 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $10 }
  emit SomWaitForActorActions
  text SomDialogue, " Hurry!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $36, inclusiveBounds = $11 }
  emit SomIncrementStoryNibble, { selector = $36 }
  emit SomEndEvent

; Event $028B. Desert travelers mistake the rescued party for Imperial spies before the
; commander intervenes.
DesertEvent28BSandshipPickupAndEnslavement:
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $A3 }
  %SomCallEvent($07CA)
  %SomCallEvent($047F)
  emit SomOpenDialogueWindow
  text SomDialogue, "What a life saver!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "YOU! What are you doing\nout here? Only Imperial\nspies could be so stupid!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomLoopActorAction, { actorSelector = $03, action = $A6 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Give us a break!\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":How rude!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $60 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $FF }
  text SomDialogue, "What are you doing?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $80 }
  emit SomWaitForActorActions
  text SomDialogue, "Sir! Picked up some spies!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, "COMMANDER:Hold on. Maybe\n they just got lost..."
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  %SomCallEvent($0052)
  %SomCallEvent($0056)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":We'd almost given\n up!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "COMMANDER:I like you so I'm\n going to help you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " You'll work the engines,\n the shrimp'll make meals,\n and she comes with me..!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "You heard him! Move!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0748)
  emit SomScreenTint, { mode = $06, targetRgbFlags = $FFFF }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomCallEvent($041E)
  emit SomSetStoryVariable, { selector = $0D, value = $08 }
  emit SomDeactivateActor, { selector = $01 }
  emit SomSetStoryVariable, { selector = $0E, value = $08 }

; Deactivate Sprite's party slot while preserving the learned-family mask and saved menu cursor.
DesertEvent28BDeactivateSprite:
  emit SomDeactivateActor, { selector = $02 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $AA }
  %SomCallEvent($0749)
  %SomJumpEvent($028D)
  emit SomEndEvent

; Event $028C. The party spots a ship and decides to approach it.
DesertEvent28CShipSighted:
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $1A }
  %SomJumpEvent($02AB)
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $BF }
  %SomJumpEvent($029D)
  emit SomOpenDialogueWindow
  text SomDialogue, "A ship! Let's go!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($028B)
  emit SomEndEvent

; The original struct map retains the observed predicate and jump fields; this owner keeps its
; text editable.
; Event $028D. Wheres The Fire Dialogue
DesertEvent28DWheresTheFireDialogue:
; Event 28D Observed.
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $02 }
  %SomJumpEvent($02AC)
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $33 }
  %SomJumpEvent($0293)
  emit SomOpenDialogueWindow
  text SomDialogue, "Where's the fire?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $028E. A resident identifies the vessel as the Republic's secret sandship.
DesertEvent28ESecretSandship:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the Republic's\nsecret sandship."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $028F. A resident explains that Admiral Meria commands the ship while his grandson Morie
; controls it.
DesertEvent28FMeriaAndMorie:
  emit SomOpenDialogueWindow
  text SomDialogue, "Admiral Meria's in command\nbut his grandson, Morie,\ncalls the shots!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMorie would just as soon\ndump him in the desert."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0290. A resident warns that people rescued from the desert are enslaved.
DesertEvent290DesertSlaves:
  emit SomOpenDialogueWindow
  text SomDialogue, "People picked up in the\ndesert are slaves!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0291. Pirate Sergo recounts his past and explains why he stowed away on the sandship.
DesertEvent291SergoIntroducesHimself:
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $23 }
  %SomJumpEvent($0292)
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $4F }
  %SomJumpEvent($0294)
  emit SomOpenDialogueWindow
  text SomDialogue, "SERGO:Thar she blows! Eh?\n You're new, huh?!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I'm Sergo, pirate and\n scourge of the 8 seas!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n At least I used to be..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n The oceans have grown too\n stormy..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I stowed away 'cause I\n missed my ship so much."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Wonder if the oceans will\n ever be safe again!?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomEndEvent

; Event $0292. Sergo offers to help the party escape and sends them to the guards by the stairs.
DesertEvent292SergoEscapePlan:
  emit SomOpenDialogueWindow
  text SomDialogue, "SERGO:Huh?! You wanna\n escape with your friends?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Leave it to me! Go talk to\n those guards by the stairs."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $28, value = $03 }
  emit SomEndEvent

; Event $0293. Sergo's distraction lets the party pass the guard.
DesertEvent293FireDiversion:
  emit SomOpenDialogueWindow
  text SomDialogue, "Guard:YOU! Get back to your\n post!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "SERGO:Fire! Fire!\nGuard:What!? Out of my way!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomPlayActorAction, { actorSelector = $00, action = $8D }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0294. Sergo says he enjoyed the encounter.
Event0294SergoEnjoyedEncounter:
  emit SomOpenDialogueWindow
  text SomDialogue, "SERGO:That was fun!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0295. A guard orders the party back to work while a worker jokes about life aboard
; ship.
DesertEvent295EngineRoomGuard:
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $5F }
  %SomJumpEvent($0000)
  emit SomLoopActorAction, { actorSelector = $04, action = $A8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $18 }
  emit SomWaitForActorActions
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GUARD:Stop lollygagging!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Pant, pant...whew!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomLoopActorAction, { actorSelector = $04, action = $AA }
  emit SomWaitForActorActions
  text SomDialogue, " Just like paradise in here, eh, buddy?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent($0299)
  emit SomIncrementStoryNibble, { selector = $28 }
  %SomJumpEvent($0297)
  emit SomEndEvent

; Event $0296. The speaker complains of being too full after the meal.
DesertEvent296SpriteHasEaten:
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Couldn't...burp...\n eat another thing!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $0E, value = $01 }
  emit SomRefreshRoomActors

; Restore Sprite's active party slot after the sandship reunion.
DesertEvent296ReactivateSprite:
  emit SomActivateActor, { selector = $02 }
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomEndEvent

; Event $0297. A guard orders the party to show someone out.
DesertEvent297EscortSpriteOut:
  emit SomOpenDialogueWindow
  text SomDialogue, "'Zat your friend? Show him\noutta here!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0298. Call event $0299 with End as the continuation.
DesertEvent298Observed:
  %SomCallEvent($0299)
  emit SomEndEvent

; Event $0299. A worker complains that a passenger ate all the ship's food.
DesertEvent299FoodConsumed:
  emit SomOpenDialogueWindow
  text SomDialogue, "He ate up ALL the ship's\nfood!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; The original struct map retains the observed predicate and jump fields; this owner keeps its
; text editable.
; Event $029A. Commander Morie Orders Dialogue
DesertEvent29ACommanderMorieOrdersDialogue:
; Event 29A Observed.
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $66 }
  %SomJumpEvent($029B)
  emit SomOpenDialogueWindow
  text SomDialogue, "Commander Morie's orders:\nNo one may enter!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $029B. The guards panic because rats have eaten the ship's food; the party offers help.
DesertEvent29BRatsFoodAlarm:
  %SomCallEvent($047F)
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Heeelp! Rats have\n eaten all the food!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nGUARDS:We're finished!"
  emit SomPlayActorAction, { actorSelector = $01, action = $8C }
  emit SomPlayActorAction, { actorSelector = $03, action = $8C }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $BF }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $BF }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $90 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $7F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Rats? Hmm..."
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomLoopActorAction, { actorSelector = $03, action = $A5 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $029C. Morie demands a massage, prompting an argument with Admiral Meria and a servant.
DesertEvent29CMorieConfrontationAndEmpireAlarm:
  emit SomTestStoryRange, { selector = $28, inclusiveBounds = $8F }
  %SomJumpEvent($0000)
  emit SomHoldPartyControl
  emit SomIncrementStoryNibble, { selector = $01 }
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $1C }
  emit SomWaitForActorActions
  %SomCallEvent($047D)
  emit SomOpenDialogueWindow
  text SomDialogue, "MORIE:Massage my back!\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I'd rather have my\n gums scraped!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "MORIE:Spoiled BRAT!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $04, action = $83 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":I oughtta..!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "MERIA:Morie! How dare you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, "MORIE:But Grandpa, she's\n being a..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Harumph!!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMERIA:You're pathetic!\n"
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $80 }
  emit SomWaitForActorActions
  text SomDialogue, " Woman! Get out of here!\n"
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Jerks..."
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $04, action = $A6 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomLoopActorAction, { actorSelector = $04, action = $8A }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Am I glad to see\n you!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "MORIE:They've escaped!\n This is your fault,\n Gramps!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMERIA:I...um...\n"
  emit SomMoveOrFaceActor, { actorSelector = $0C, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, " Escapees! Grab 'em!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomSetStoryVariable, { selector = $0D, value = $01 }
  emit SomRefreshRoomActors
  emit SomActivateActor, { selector = $01 }
  %SomCallEvent($047F)
  %SomCallEvent($0053)
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $09, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $20 }
  emit SomMoveOrFaceActor, { actorSelector = $09, directionAndDuration = $20 }
  emit SomWaitForActorActions
  %SomCallEvent($0051)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0785)
  emit SomScreenEffect, { mode = $03 }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  text SomDialogue, "What the..?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomIncrementStoryNibble, { selector = $28 }
  emit SomRefreshRoomActors
  text SomDialogue, "GUARD:The Empire!\nMORIE:Aiee! Let's\n surrender!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMERIA:You IDIOT! You're no\n soldier! To arms!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "SOLDIER:No way!\n We're with Morie!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $01 }
  emit SomScreenTint, { mode = $06, targetRgbFlags = $FFFF }
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $AB }
  emit SomIncrementStoryNibble, { selector = $28 }
  %SomJumpEvent($029D)
  emit SomEndEvent

; Event $029D. Call event $07CE with End as the continuation.
DesertEvent29DObserved:
  %SomCallEvent($07CE)
  emit SomEndEvent

; Event $029E. Geshtar reveals he expected the party and challenges them to a game.
DesertEvent29EGeshtarChallenge:
  emit SomHoldPartyControl
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  text SomDialogue, "GESHTAR:Hm...didn't think\n I'd see YOU here!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " You must be the ones\n Thanatos warned me about."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n How 'bout a little game?!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomChangeRoom, { opcode = $19, exitIdLow = $93 }
  %SomCallEvent($07C4)
  emit SomIncrementStoryNibble, { selector = $FF }
  emit SomOpenDialogueWindow
  text SomDialogue, "GESHTAR:So long, chumps!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $FF }
  emit SomEndEvent

; Event $029F. A combatant orders the party to surrender.
DesertEvent29FSurrender:
  emit SomOpenDialogueWindow
  text SomDialogue, "Surrender!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02A0. The party rejects the demand with a defiant reply.
DesertEvent2A0Resistance:
  emit SomOpenDialogueWindow
  text SomDialogue, "Nuts!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02A1. Call events 0504 and 07CA, set the low nibble of story byte 28 to 0C, and change
; room.
DesertEvent2A1Observed:
  %SomCallEvent($0504)
  %SomCallEvent($07CA)
  emit SomSetStoryVariable, { selector = $28, value = $0C }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $FF }
  emit SomEndEvent

; Event $02A2. Morie mourns his damaged ship and Meria rebukes him.
DesertEvent2A2MorieLamentsShip:
  emit SomOpenDialogueWindow
  text SomDialogue, "MORIE:Oh! My beautiful ship!MERIA:Shameful!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02A3. Meria apologizes for Morie's conduct and praises the party's courage.
DesertEvent2A3MeriaApologizes:
  emit SomOpenDialogueWindow
  text SomDialogue, "MERIA:What a mess...\n Everyone's run away!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " WHAT! You're Jema's\n friends? Then you're..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I must apologize for my\n grandson's actions."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I had almost forgotten how\n true soldiers act!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02A4. Sergo offers to help if work comes up.
DesertEvent2A4SergoOffersWork:
  emit SomOpenDialogueWindow
  text SomDialogue, "SERGO:Let me know if you\n need jobs!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02A5. Call event $02A9 with End as the continuation.
DesertEvent2A5Observed:
  %SomCallEvent($02A9)
  emit SomEndEvent

; Event $02A6. A crew member hopes the Admiral can become the knight he once was.
DesertEvent2A6AdmiralRenewed:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Admiral will become\nthe knight he used to be!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02A7. A rescue worker asks whether the party is leaving and offers a choice.
DesertEvent2A7RescueDepartureChoice:
  emit SomOpenDialogueWindow
  text SomDialogue, " A rescue team's coming.\n Are you leaving?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  %SomJumpEvent($02A8)
  %SomJumpEvent($0000)
  emit SomEndEvent

; Event $02A8. Set the low nibble of story byte 28 to 0E, call event 02A9, and change room.
DesertEvent2A8Observed:
  emit SomSetStoryVariable, { selector = $28, value = $0E }
  %SomCallEvent($02A9)
  emit SomChangeRoom, { opcode = $19, exitIdLow = $94 }
  emit SomEndEvent

; Event $02A9. A traveler gives directions from Kakkara to the Fire Palace.
DesertEvent2A9KakkaraDirections:
  emit SomOpenDialogueWindow
  text SomDialogue, "Go north to the kingdom of\nKakkara, then west to the\nFire Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Event $02AA. Shipboard prompt asking whether to make a log entry.
DesertEvent2AARescueSaveChoice:
  emit SomOpenDialogueWindow
  text SomDialogue, "All's clear!\nMake a log entry?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  emit SomRunSystemOperation, { operation = $06 }
  %SomJumpEvent($0000)
  emit SomEndEvent

; Event $02AB. Call event $07CA with End as the continuation.
DesertEvent2ABObserved:
  %SomCallEvent($07CA)
  emit SomEndEvent

; Event $02AC. A shipboard authority orders the party to work.
DesertEvent2ACWorkOrder:
  emit SomOpenDialogueWindow
  text SomDialogue, "Get to work!"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $02AD. A resident thanks the party for returning the Mana Seed.
Event2ADKakkaraSeedThanks:
  text SomDialogue, "Ah! Thanks for bringing the\nMana seed back!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02AE. Amar mistakes a Faerie Walnut request, then recognizes the party wants the Mana
; Seed returned and warns about monsters.
Event2AEAmarFaerieWalnut:
  emit SomOpenDialogueWindow
  text SomDialogue, "AMAR:Faerie Walnut?! Oh,\n please! Huh!"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, "You mean..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Oh, you were talking about\n the Mana seed. Sorry!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Watch out for monsters when you return the seed."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02AF. A traveler says Cannon Travel now has a route to the Empire.
Event2AFScript:
  text SomDialogue, "Empire!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nNow even Cannon Travel has\na route there!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B0. King Amar explains the water shortage and that the Fire Palace's Mana Seed was
; stolen.
DesertEvent2B0KingAmarWaterAndSeed:
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $11 }
  %SomJumpEvent($02B2)
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $2F }
  %SomJumpEvent($02B3)
  emit SomTestStoryRange, { selector = $93, inclusiveBounds = $12 }
  %SomJumpEvent($02B1)
  emit SomTestStoryRange, { selector = $26, inclusiveBounds = $66 }
  %SomJumpEvent($02AE)
  emit SomOpenDialogueWindow
  text SomDialogue, "AMAR:Candy?! Listen, you,\n I'm King Amar!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " But I've worse problems.\n Our water's gone. And some\n guy named Jema said..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " ...that the Mana seed's\n been stolen from the palace to the west..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B1. King Amar thanks the party for the Fire Seed but says the water has not returned.
; OpenDialogueWindow in an original bounded event record.
Event02B1KingAmarReportsWaterStillMissing:
  emit SomOpenDialogueWindow
  text SomDialogue, "AMAR:You've brought back\n the Fire seed! Thanks!"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " But our water still hasn't\n returned..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B2. King Amar celebrates the returned water and rewards the party with the Moogle
; Belt.
Event2B2Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "AMAR:It's a Sea Hare's\n tail! Hurrah!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomScreenTint, { mode = $06, targetRgbFlags = $7669 }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomIncrementStoryNibble, { selector = $29 }
  emit SomReloadMapPieces
  emit SomScreenEffect, { mode = $07 }
  %SomCallEvent($07DE)
  emit SomOpenDialogueWindow
  text SomDialogue, "AMAR:Water...WATER!\n We're saved!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " In return let me give you\n this belt!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  %SomCallEvent($072F)
  text SomDialogue, "  Got Moogle Belt!"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomGiveItem, { itemId = $48 }
  %SomJumpEvent($061F)
  emit SomEndEvent

; Event $02B3. King Amar explains that Mana from the seed supplies the town's water.
Event2B3Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "AMAR:Mana brings the water\n here. Otherwise our wells\n would be dry."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B4. A resident reports that Salamando and the Fire Seed are missing.
DesertEvent2B4SalamandoAndSeedMissing:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $11 }
  %SomJumpEvent($02BF)
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $2F }
  %SomJumpEvent($02BA)
  emit SomTestStoryRange, { selector = $93, inclusiveBounds = $12 }
  %SomJumpEvent($02BE)
  emit SomTestStoryRange, { selector = $26, inclusiveBounds = $66 }
  %SomJumpEvent($02AD)
  text SomDialogue, "Someone's nabbed Salamando,\nkeeper of the Fire Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "What's more, the Fire seed\nis gone!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B5. Kakkara welcome dialogue.
DesertEvent2B5KakkaraWelcome:
  emit SomOpenDialogueWindow
  text SomDialogue, "Welcome to Kakkara."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B6. A Kakkara resident reports that the wells have run dry.
DesertEvent2B6DryWells:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $2F }
  %SomJumpEvent($02BA)
  text SomDialogue, "Our wells have run dry!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B7. A resident plans to leave Kakkara for a warmer town in the Ice Country.
DesertEvent2B7IceCountryRumor:
  emit SomOpenDialogueWindow
  text SomDialogue, "Everyone's moving away...\nI think I'll move to the\n"
  emit SomTestStoryRange, { selector = $93, inclusiveBounds = $12 }
  %SomJumpEvent($02AF)
  text SomDialogue, "Ice Country..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nI heard there's a town as\nwarm as this one there!\n"
  emit SomTestStoryRange, { selector = $27, inclusiveBounds = $4F }
  %SomJumpEvent($00C4)
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B8. A thirsty resident asks for water.
DesertEvent2B8Thirst:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $2F }
  %SomJumpEvent($02BB)
  text SomDialogue, "Water...I need water!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02B9. A resident reports that Salamando has disappeared from the Fire Palace.
DesertEvent2B9SalamandoMissing:
  emit SomOpenDialogueWindow
  text SomDialogue, "Salamando is "
  emit SomTestStoryRange, { selector = $27, inclusiveBounds = $2F }
  %SomJumpEvent($02BD)
  text SomDialogue, "gone! He lived\nin the Fire Palace."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02BA. A resident recognizes that the water has returned.
Event2BAScript:
  text SomDialogue, "It's waaaaaater!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02BB. A resident says they cannot drink another drop.
Event2BBScript:
  text SomDialogue, "Can't drink another drop!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02BC. Watts complains about the Kakkara heat.
DesertEvent2BCWattsDesertHeat:
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:I'm 'bout to pass out\n from this heat!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($023E)
  emit SomEndEvent

; Event $02BD. A resident welcomes a friend through their friendship with the party.
Event2BDScript:
  text SomDialogue, "my friend, and\nyou're his friend. That\nmakes us friends, too!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02BE. A resident says the Mana Seed has not restored the water and Kakkara needs a Sea
; Hare's tail.
Event2BEScript:
  text SomDialogue, "The seed hasn't brought the\nwater back. Mana's growing\nweaker."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nIf only we had a Sea Hare's\ntail..! Without one this\nrealm is finished."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02BF. A resident calls for King Amar on seeing the change.
Event2BFScript:
  text SomDialogue, "W...what's this?!\nKing Amar!"
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  %SomJumpEvent($02B2)
  emit SomEndEvent

; Event $02C0. Karon's Ferry presents its sign and a closed-for-lunch notice.
Event02C0KaronFerryLunchNotice:
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $06 }
  text SomDialogue, "“Karon's Ferry”\n"
  emit SomSetDialogueSegmentControl, { flags = $07 }
  text SomDialogue, "Out to lunch."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $02C1. Karon warns that the ferry is unsteady and says he will wait.
Event2C1Observed:
  emit SomTestStoryRange, { selector = $94, inclusiveBounds = $00 }
  %SomJumpEvent($02C0)
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $40 }
  %SomCallEvent($0480)
  %SomCallEvent($078D)
  %SomCallEvent($07A0)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $3B, inclusiveBounds = $00 }
  %SomCallEvent($02C3)
  text SomDialogue, "The boat's a bit unsteady."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $80 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $78 }
  %SomCallEvent($0788)
  emit SomOpenDialogueWindow
  text SomDialogue, "KARON:I'll...wait here!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02C2. Karon says goodbye and invites the party to return.
Event2C2Observed:
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $41 }
  %SomCallEvent($0480)
  %SomCallEvent($078D)
  %SomCallEvent($07A0)
  emit SomOpenDialogueWindow
  text SomDialogue, "KARON:Leaving so soon?"
  emit SomTestStoryRange, { selector = $3B, inclusiveBounds = $01 }
  %SomCallEvent($02FE)
  %SomCallEvent($0053)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $80 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $79 }
  %SomCallEvent($0788)
  emit SomOpenDialogueWindow
  text SomDialogue, "KARON:Come again!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02C3. Karon welcomes passengers and warns them not to get lost in the Moon Palace.
Event2C3KaronFerryFirstTrip:
  emit SomIncrementStoryNibble, { selector = $3B }
  text SomDialogue, "Welcome to Karon's ferry.\nNext stop: Moon Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "There's a lot of nothing\nin the palace. Don't get\nlost!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomReturnFromCall
  emit SomEndEvent

; Event $02C4. Call event 0354, test story byte 9C, and conditionally jump to event 02C5.
Event02C4CheckStory9CAfterOrbTest:
  %SomCallEvent(($0300 | ((EventScriptPointersC9[$354].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomTestStoryRange, { selector = $9C, inclusiveBounds = $11 }
  %SomJumpEvent(($0200 | ((EventScriptPointersC9[$2C5].offset - EventScriptPointersC9[$200].offset) / 2)))
  emit SomEndEvent

; Event $02C5. Increment the low nibble of story byte 3B, change room, and jump to event 063A.
Event02C5AdvanceStory3BAndChangeRoom:
  emit SomIncrementStoryNibble, { selector = $3B }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $6A }
  %SomJumpEvent($063A)
  emit SomEndEvent

; Event $02C6. Test story byte 3B for two conditional room changes, then jump to event 063A.
Event02C6SelectRoomChangesByStory3B:
  emit SomTestStoryRange, { selector = $3B, inclusiveBounds = $01 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $36 }
  emit SomTestStoryRange, { selector = $3B, inclusiveBounds = $2F }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $39 }
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$23A].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomEndEvent

; Event $02C7. Test story byte 3B for two alternate conditional room changes, then jump to event
; 063A.
Event02C7SelectAlternateRoomChangesByStory3B:
  emit SomTestStoryRange, { selector = $3B, inclusiveBounds = $01 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $37 }
  emit SomTestStoryRange, { selector = $3B, inclusiveBounds = $2F }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $3A }
  %SomJumpEvent(($0600 | ((EventScriptPointersCA[$23A].offset - EventScriptPointersCA[$200].offset) / 2)))
  emit SomEndEvent

; Event $02C8. Call event 0353, test story byte 9B, call event 0351, and test byte 99 for
; conditional jumps.
Event2C8FirePalaceFlameOrb:
  %SomCallEvent($0353)
  emit SomTestStoryRange, { selector = $9B, inclusiveBounds = $22 }
  %SomJumpEvent($02C9)
  %SomCallEvent($0351)
  emit SomTestStoryRange, { selector = $99, inclusiveBounds = $11 }
  %SomJumpEvent($02CC)
  emit SomEndEvent

; Event $02C9. The party reports putting out the fire.
Event2C9Script:
  emit SomIncrementStoryNibble, { selector = $2C }
  emit SomRefreshRoomActors
  emit SomReloadMapPieces
  emit SomScreenEffect, { mode = $07 }
  emit SomOpenDialogueWindow
  text SomDialogue, "We blew the fire out!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02CA. Call event 0507, set the low nibble of story byte 2C to 3, reload map pieces and
; test byte 26 before the event jump.
Event2CAMinotaurVictory:
  %SomCallEvent($0507)
  emit SomSetStoryVariable, { selector = $2C, value = $03 }
  emit SomReloadMapPieces
  emit SomTestStoryRange, { selector = $26, inclusiveBounds = $05 }
  %SomJumpEvent($071D)
  %SomJumpEvent($071D)
  emit SomEndEvent

; Event $02CB ends immediately.
Event02CBEnd:
  emit SomEndEvent

; Event $02CC. A resident says Freeze magic cannot extinguish the flames.
Event02CCFreezeCannotExtinguishFlames:
  emit SomOpenDialogueWindow
  text SomDialogue, "Whew! Even “Freeze” won't\naffect the flames!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $02CD. The party spots the seed on the stage and raises the sword to restore it.
Event2CDFireSeedSwordPrompt:
  emit SomTestStoryRange, { selector = $26, inclusiveBounds = $05 }
  %SomJumpEvent($02CE)
  emit SomTestStoryRange, { selector = $93, inclusiveBounds = $02 }
  %SomJumpEvent($0000)
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $3F }
  emit SomWaitForActorActions
  %SomCallEvent($0480)
  emit SomSetStoryVariable, { selector = $93, value = $00 }
  emit SomRefreshRoomActors
  emit SomOpenDialogueWindow
  text SomDialogue, "The seed's on the stage!\nHold up the sword!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02CE. A character reports that the Mana Seed has been stolen.
Event02CEReportStolenManaSeed:
  emit SomTestStoryRange, { selector = $93, inclusiveBounds = $0E }
  %SomJumpEvent((EventScriptPointersC9[$000].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomSetStoryVariable, { selector = $93, value = $0E }
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $3F }
  emit SomWaitForActorActions
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$080].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomOpenDialogueWindow
  text SomDialogue, "The seed's been stolen!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $02CF. A character reports that the King is unconscious.
Event02CFReportUnconsciousKing:
  emit SomOpenDialogueWindow
  text SomDialogue, "The king's unconscious."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $02D0. Call event $07C4 with a continuation to load map exit $366.
Event02D0Call07C4ThenLoadExit366:
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$3C4].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $66 }
  emit SomEndEvent

; Event $02D1. The King awakens confused after a servant urges him to come around.
Event2D1TasnicaSpyDefeated:
  emit SomTestActorFieldAtMost, { actorSelector = $04, fieldOffset = $80, literal = $E9 }
  %SomJumpEvent($02CF)
  %SomCallEvent($0748)
  emit SomOpenDialogueWindow
  text SomDialogue, "Sir...Snap out of it!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "KING:...oooh...where am I?\n What happened?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $3C }
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $67 }
  %SomJumpEvent($0725)
  emit SomEndEvent

; Event $02D2. Jema warns that an Imperial spy is after the King.
Event2D2TasnicaSpyWarning:
  %SomCallEvent($047F)
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!\n I hardly recognized you!\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What's up?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nJEMA:There's an Imperial spy in the castle. He's after\n the King! Beware!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $3C }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $02D3. A guard says he is watching the King.
Event02D3GuardWatchesKing:
  emit SomOpenDialogueWindow
  text SomDialogue, "GUARD:I'm watching the King."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $02D4. The spy impersonates the King, orders the party arrested, and reveals the
; deception.
Event2D4TasnicaConfrontSpy:
  %SomCallEvent($047F)
  emit SomOpenDialogueWindow
  text SomDialogue, "KING:Who are you?\n You must be spies!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  %SomCallEvent($0060)
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Wait a minute..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nGUARD:Silence, spy.\nKING:Take them away!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $3C, value = $02 }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $38 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "GUARD:WAIT!\n He's not the king..!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $02 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "KING(?):Ha! Using the king,\n I could have ruined this\n realm..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n But...I've failed."
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomDialogue, "\n Take THIS!"
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $3C }
  emit SomRefreshRoomActors
  emit SomOpenDialogueWindow
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What've you done?\nKING(?):They're probably at\n the castle entrance!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Think I'll have YOU\n destroy the king!\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Think again!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($02D0)
  emit SomEndEvent

; Event $02D5. The King says he doubted the young sword wielder but now believes in them.
Event2D5Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $6F }
  %SomJumpEvent($02D7)
  emit SomOpenDialogueWindow
  text SomDialogue, "KING:I can't believe such\n a thing could happen."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "KING:I was worried when I\n heard some kid had the\n sword, but now I'm not."
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $44 }
  %SomJumpEvent($050A)
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02D6. Jema says the party must learn courage and leaves to fight the Empire.
Event2D6TasnicaJochLead:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $44 }
  %SomJumpEvent($02FD)
  %SomCallEvent($047F)
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomWaitForActorActions
  %SomCallEvent($0060)
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:You have learned much,\n but you can't rest yet."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " You still have to learn\n what true courage is."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  %SomCallEvent($0056)
  text SomDialogue, " If the Empire is being this aggressive, it means they\n almost have the Fortress."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I'm off to fight the Empire wherever I can."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " You must now find the Sage\n Joch. From him you'll learn true courage."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $40 }
  emit SomWaitForActorActions
  %SomCallEvent($0053)
  emit SomLoopActorAction, { actorSelector = $80, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomIncrementStoryNibble, { selector = $3C }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $02D7. A resident says Jema is studying Mana's power.
Event02D7JemaStudiesManaPower:
  emit SomOpenDialogueWindow
  text SomDialogue, "KING:Jema's studying the\n power of Mana."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $02D8. A resident senses something evil about the Dark Stalker.
Event2D8Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "Something evil about that\nDark Stalker..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02D9. A resident says the Republic and Pandora are allies.
Event2D9Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Republic and Pandora\nare allies."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02DA. A resident says the kingdom's navy has dwindled to one sandship.
Event2DAObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, " We used to have a strong\n navy. But now only our\n sandship is in service."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02DB. A resident praises Meria's growing reputation.
Event2DBObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Meria's really making a\nname for himself."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02DC. A resident recounts Jema and Serin's friendship and Jema's retirement after Serin
; died.
Event2DCObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Jema was the commander of\nthe King's troops. His best\nfriend was the hero, Serin."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nWhen Serin fell in battle,\nJema stepped down and never\nfought again..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02DD. A guard vows to keep Imperial spies out.
Event2DDObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "No more Imperial spies'll\nget in here!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; The medicine message precedes the resource restore and event $0050 continuation.
; Event $02DE. Medicine Dialogue
Event02DEMedicineDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "Drink this medicine!\nIt'll fix ya right up!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$01B].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomRestoreCharacterResources, { resourceAndScopeFlags = $84 }
  %SomJumpEvent((EventScriptPointersC9[$050].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomEndEvent

; Event $02DF. A guard asks where the spy went.
Event2DFObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Where's the spy?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E0. Tasnica Castle identification.
Event2E0Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is the castle of\nTasnica."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E1. A resident declares that Tasnica will defeat the Empire.
Event2E1Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "We'll smash the Empire!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E2. A resident says Serin taught the people to live in the castle after they moved
; there fifteen years ago.
Event2E2Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "Serin, our hero taught us tolive in the castle. We all\nmoved in 15 years ago."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E3. A resident says Mana is growing weak.
Event2E3Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "Mana's power is waning..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E4. A resident praises Jema as the realm's finest warrior and recalls Serin as his
; equal.
Event2E4Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "Jema's still the realm's\nfinest warrior."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "His only equal was the\nlegendary warrior, Serin."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E5. A resident wonders what the Emperor is planning.
Event2E5Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "What's the Emperor up to?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E6. A resident warns that the Emperor is targeting the King.
Event2E6Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "The Emperor's after our\nKing!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E7. A resident says war is imminent.
Event2E7Observed:
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $03 }
  %SomJumpEvent($02DF)
  emit SomOpenDialogueWindow
  text SomDialogue, "We're on the brink of war."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E8. A resident explains that Mana Seeds seal the sunken continent the Empire wants to
; raise.
Event2E8Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "A sunken continent rests\nunder the coral.The Empire'strying to raise it."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Only the world's Mana seeds,which seal the continent,\nstand in their way."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02E9. A resident vows that the Empire will not take the castle.
Event2E9Observed:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Empire'll never take\nthis castle!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02EA. A resident compares the castle to a large town.
Event2EAObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "This castle's like a big\ntown."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02EB. A resident thinks they recognize the party.
Event2EBObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Hey, haven't I seen you\nsomewhere?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02EC. A resident greets the party as the King's rescuer.
Event2ECObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Hey big boy! Heard you\nsaved the King..!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02ED. A resident hails the party as the Mana Knight.
Event2EDObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "Hey everybody, it's the\nMana Knight! Hey!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02EE. A girl and the sprite tease each other about who is tiny.
Event2EEObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:A tiny little sprite!\n"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":YOU'RE the tiny one."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02EF. A resident explains that the party is in the castle's heart.
Event2EFObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "You're in the heart of thecastle."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F0. A resident asks how the party got there.
Event2F0Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "How'd you get here?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F1. A resident greets the party.
Event2F1Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Hello!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F2. A resident screams in surprise.
Event2F2Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Aieeee!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F3. A resident says the island is a turtle shell.
Event2F3Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "This here island's really\na turtle shell!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F4. A resident complains that nothing ever happens.
Event2F4Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "NOTHING ever happens here!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F5. An escapee explains that they fled the Empire because the Emperor has gone mad.
Event2F5Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm from the Empire. The\nEmperor's gone nuts! I\nescaped here with my family."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F6. A resident says they would rather be poor than die.
Event2F6Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'd rather be poor and\nalive than..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F7. A young couple announces that they are married.
Event2F7Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "We're married!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F8. A resident says love matters more than age and adults do not understand.
Event2F8Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Age means nothing, as long\nas there's love!\nAdults just don't get it!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $02F9. A resident gives the party a Sea Hare's tail and says they will keep one for
; themselves.
Event2F9Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm not making it here..."
  emit SomTestStoryRange, { selector = $29, inclusiveBounds = $1F }
  %SomJumpEvent($05FF)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "There's nothing on this\nblasted isle 'cept these\nSea Hare tails!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nEh? You actually WANT one?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomIncrementStoryNibble, { selector = $29 }
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "Got Sea Hare's tail!"
  %SomCallEvent($07C0)
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "I'll keep it in my pocket."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($0711)
  emit SomEndEvent

; Event $02FA. If story byte $7ECF6F is within $00-$02, jump to event $0711. Otherwise jump to
; event $070E.
Event2FAScript:
  emit SomTestStoryRange, { selector = $6F, inclusiveBounds = $02 }
  %SomJumpEvent($0711)
  %SomJumpEvent($070E)
  emit SomEndEvent

; Event $02FB. Load map exit $276 and open the unfinished diary if story byte $7ECF6F equals
; $02.
Event2FBScript:
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $76 }
  emit SomTestStoryRange, { selector = $6F, inclusiveBounds = $22 }
  %SomJumpEvent($02FC)
  emit SomEndEvent

; Event $02FC. Unfinished Diary Dialogue
; CallEvent in an original bounded event record.
Event02FCUnfinishedDiaryDialogue:
  %SomCallEvent($073D)
; OpenDialogueWindow in an original bounded event record.
  emit SomOpenDialogueWindow
  text SomDialogue, "\n(Unfinished diary entry)"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " ...My cover's been blown... Some monster's using\n the Emperor's body to"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n\n(Text suddenly stops)"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":What does this mean?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; CloseDialogueWindow in an original bounded event record.
  emit SomCloseDialogueWindow
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($0711)
; EndEvent in an original bounded event record.
  emit SomEndEvent

; Event $02FD. Jema congratulates the King and party after the spy is defeated.
Event2FDObserved:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:Well done!"
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $00 }
  emit SomWaitForActorActions
  text SomDialogue, " Your\n Highness! The Mana Knight\n has beaten the spy!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomPlayActorAction, { actorSelector = $03, action = $AA }
  emit SomWaitForActorActions
  %SomJumpEvent($02D5)
  emit SomEndEvent

; Event $02FE. A visitor discusses the ancient planetarium and hints that a crystal orb is
; hidden there.
Event02FEAncientPlanetariumOrbRumor:
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " You don't look too happy."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " This is just an ancient\n “Planetarium.”"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Look carefully, and you'll\n find a crystal orb..."
  emit SomReturnFromCall
  emit SomEndEvent

; Event $02FF ends immediately.
Event02FFEnd:
  emit SomEndEvent

; Event 0300
; Event $0300. Test story byte 10 around calls to events 00D2 and 00D4, clear byte FA, and jump
; to event 0310.
Script0300PotosFinalExit:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $03 }
  %SomCallEvent($00D2)
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $49 }
  %SomJumpEvent($00D3)
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AA }
  %SomCallEvent($00D4)
  emit SomSetStoryVariable, { selector = $FA, value = $00 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $0301. Set the low nibble of RAM_SHOP_ID to $1, then jump to event $0312.
CastleEvent0301Observed:
  emit SomSetStoryVariable, { selector = $FA, value = $01 }
  %SomJumpEvent($0312)
  emit SomEndEvent

; Event $0302. Set the low nibble of RAM_SHOP_ID to $2, then jump to event $0310.
ShopEvent0302_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $02 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $0303. Set the low nibble of RAM_SHOP_ID to $3, then jump to event $0310.
ShopEvent0303_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $03 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $0304. Set the low nibble of RAM_SHOP_ID to $4, then jump to event $0310.
ShopEvent0304_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $04 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $0305. Set the low nibble of RAM_SHOP_ID to $5, then jump to event $0310.
Event305Observed:
  emit SomSetStoryVariable, { selector = $FA, value = $05 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $0306. Set the low nibble of RAM_SHOP_ID to $6, then jump to event $0312.
ShopEvent0306_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $06 }
  %SomJumpEvent($0312)
  emit SomEndEvent

; Event $0307. Ordinary command and jump
; Event $0307. Set the low nibble of RAM_SHOP_ID to $7, then jump to event $0310.
Event307Observed:
  emit SomSetStoryVariable, { selector = $FA, value = $07 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event script $0308.
; Event $0308. Set the low nibble of RAM_SHOP_ID to $8, then jump to event $0310.
Script0308Event:
  emit SomSetStoryVariable, { selector = $FA, value = $08 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $0309. Set the low nibble of RAM_SHOP_ID to $9, then jump to event $0310.
DesertEvent309Observed:
  emit SomSetStoryVariable, { selector = $FA, value = $09 }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $030A. Set the low nibble of RAM_SHOP_ID to $A, then jump to event $0310.
ShopEvent030A_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $0A }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $030B. Set the low nibble of RAM_SHOP_ID to $B, then jump to event $0310.
Event30BScript:
  emit SomSetStoryVariable, { selector = $FA, value = $0B }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $030C. Set the low nibble of RAM_SHOP_ID to $C, then jump to event $0310.
Event30CScript:
  emit SomSetStoryVariable, { selector = $FA, value = $0C }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $030D. Set the low nibble of RAM_SHOP_ID to $D, then jump to event $0310.
ShopEvent030D_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $0D }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $030E. Set the low nibble of RAM_SHOP_ID to $E, then jump to event $0310.
ShopEvent030E_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $0E }
  %SomJumpEvent($0310)
  emit SomEndEvent

; Event $030F. Set the low nibble of RAM_SHOP_ID to $F, then jump to event $0312.
ShopEvent030F_SetVariant:
  emit SomSetStoryVariable, { selector = $FA, value = $0F }
  %SomJumpEvent($0312)
  emit SomEndEvent

; Event 0310.
; Event $0310. A shopkeeper asks what the party would like to buy or sell.
Script0310PotosFinalExit:
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " What'll it be?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Buy"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "Sell )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0311)
  %SomJumpEvent($0312)
  %SomJumpEvent($0313)
  emit SomEndEvent

; Event 0311 Captured text: " Be seeing you.".
; Event $0311. Farewell dialogue after the shop interaction.
Script0311PotosFinalExit:
  emit SomTestStoryRange, { selector = $10, inclusiveBounds = $AA }
  %SomCallEvent($00D5)
  emit SomOpenDialogueWindow
  text SomDialogue, " Be seeing you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomEraseSuspendedDialogueService
  emit SomCloseDialogueWindow
  emit SomEndEvent

; Event $0312. Select the Buy inventory using shop ID $00-$0F, then return to the Buy or Sell
; prompt.
Script0312PotosFinalExit:
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $00 }
  emit SomOpenShopWithSelector, { selector = $00 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $11 }
  emit SomOpenShopWithSelector, { selector = $01 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $22 }
  emit SomOpenShopWithSelector, { selector = $02 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $33 }
  emit SomOpenShopWithSelector, { selector = $03 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $44 }
  emit SomOpenShopWithSelector, { selector = $04 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $55 }
  emit SomOpenShopWithSelector, { selector = $05 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $66 }
  emit SomOpenShopWithSelector, { selector = $06 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $77 }
  emit SomOpenShopWithSelector, { selector = $07 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $88 }
  emit SomOpenShopWithSelector, { selector = $08 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $99 }
  emit SomOpenShopWithSelector, { selector = $09 }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $AA }
  emit SomOpenShopWithSelector, { selector = $0A }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $BB }
  emit SomOpenShopWithSelector, { selector = $0B }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $CC }
  emit SomOpenShopWithSelector, { selector = $0C }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $DD }
  emit SomOpenShopWithSelector, { selector = $0D }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $EE }
  emit SomOpenShopWithSelector, { selector = $0E }
  emit SomTestStoryRange, { selector = $FA, inclusiveBounds = $FF }
  emit SomOpenShopWithSelector, { selector = $0F }
  %SomJumpEvent($0314)
  emit SomEndEvent

; Event $0313. Open the Sell ring and then return to the Buy or Sell prompt.
Event313Observed:
  emit SomOpenShopRing
  %SomJumpEvent($0314)
  emit SomEndEvent

; Event 0314 Captured text: " Anything else?\n"; "Buy"; "Sell ".
; Event $0314. Merchant follow-up Buy or Sell prompt.
Script0314PotosFinalExit:
  emit SomOpenDialogueWindow
  text SomDialogue, " Anything else?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Buy"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "Sell )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0311)
  %SomJumpEvent($0312)
  %SomJumpEvent($0313)
  emit SomEndEvent

; Event $0315. Prepare the modal and live money windows, open the Sell ring, then return to the
; Buy or Sell prompt.
Event0315OpenSellRingThenBuyOrSellPrompt:
  %SomCallEvent(($0400 | ((EventScriptPointersCA[$080].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  emit SomOpenShopRing
  %SomJumpEvent($0314)
  emit SomEndEvent

; Event $0316 ends immediately.
Event0316End:
  emit SomEndEvent

; Event $0317 ends immediately.
Event0317End:
  emit SomEndEvent

; Event $0318. Neko offers mountain-climbing supplies and a save service.
Event318Script:
  emit SomSetStoryVariable, { selector = $FA, value = $0C }
  emit SomOpenDialogueWindow
  text SomDialogue, "NEKO:I love meow-ntain\n climbing! Need anything?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " I'll even save your game!\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Save"
  emit SomAppendChoiceColumn, { column = $0C }
  text SomDialogue, "Buy"
  emit SomAppendChoiceColumn, { column = $12 }
  text SomDialogue, "Sell )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($00FF)
  %SomJumpEvent($004F)
  %SomJumpEvent($0312)
  %SomJumpEvent($0313)
  emit SomEndEvent

; Event $0319. Neko greets the party, wishes them luck, and offers shop services.
; Editable dialogue text in event $319, at offset 0 from its directory start.
Event319NekoFarewellShopDialogue:
  emit SomOpenDialogueWindow
  text SomDialogue, "NEKO:Finally on your way?\n Good luck!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  %SomCallEvent($0480)
  emit SomPresentSuspendedDialogueService
; OpenLiveMoneyWindow in the original bounded event storage.
  emit SomShowCurrentMoney
  text SomDialogue, " Have everything you need?\n"
; SetDialogueSegmentControl in an original bounded event record.
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
; ResetChoiceColumns in an original bounded event record.
  emit SomResetChoiceColumns
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Buy"
; AppendChoiceColumn in an original bounded event record.
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "Sell )"
; DispatchDialogueChoice in the original bounded event storage.
  emit SomDispatchDialogueChoice
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($00FF)
  %SomJumpEvent($030F)
; JumpToEvent in the original bounded event storage.
  %SomJumpEvent($0313)
; EndEvent in the original bounded event storage.
  emit SomEndEvent

; Event $031A ends immediately.
Event031AEnd:
  emit SomEndEvent

; Event $031B ends immediately.
Event031BEnd:
  emit SomEndEvent

; Event $031C ends immediately.
Event031CEnd:
  emit SomEndEvent

; Event $031D ends immediately.
Event031DEnd:
  emit SomEndEvent

; Event $031E ends immediately.
Event031EEnd:
  emit SomEndEvent

; Event $031F ends immediately.
Event031FEnd:
  emit SomEndEvent

; Potos inn fee tier zero and 5 GP text.
; Event $0320. 5 GP inn price text.
Script0320PotosBanishment:
  emit SomSetStoryVariable, { selector = $F9, value = $00 }
  %SomCallEvent($0330)
  text SomDialogue, "5"
  %SomJumpEvent($0331)
  emit SomEndEvent

; Event $0321. 10 GP inn price text.
Event0321InnPriceTenGp:
  emit SomSetStoryVariable, { selector = $F9, value = $01 }
  %SomCallEvent(($0300 | ((EventScriptPointersC9[$330].offset - EventScriptPointersC9[$300].offset) / 2)))
  text SomDialogue, "10"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$331].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Dwarf inn fee tier 2.
; Event $0322. 15 GP inn price text.
Script0322DwarfInnWatts:
  emit SomSetStoryVariable, { selector = $F9, value = $02 }
  %SomCallEvent($0330)
  text SomDialogue, "15"
  %SomJumpEvent($0331)
  emit SomEndEvent

; Event $0323. 30 GP inn price text.
Event0323InnPriceThirtyGp:
  emit SomSetStoryVariable, { selector = $F9, value = $03 }
  %SomCallEvent(($0300 | ((EventScriptPointersC9[$330].offset - EventScriptPointersC9[$300].offset) / 2)))
  text SomDialogue, "30"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$331].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Event script $0324.
; Event $0324. 50 GP inn price text.
Script0324Event:
  emit SomSetStoryVariable, { selector = $F9, value = $04 }
  %SomCallEvent($0330)
  text SomDialogue, "50"
  %SomJumpEvent($0331)
  emit SomEndEvent

; Event $0325. 100 GP inn price text.
Event325Script:
  emit SomSetStoryVariable, { selector = $F9, value = $05 }
  %SomCallEvent($0330)
  text SomDialogue, "100"
  %SomJumpEvent($0331)
  emit SomEndEvent

; Event $0326. 120 GP inn price text.
Event326Script:
  emit SomSetStoryVariable, { selector = $F9, value = $06 }
  %SomCallEvent($0330)
  text SomDialogue, "120"
  %SomJumpEvent($0331)
  emit SomEndEvent

; Event $0327. 150 GP inn price text.
; SetStoryVariable in an original bounded event record.
Event0327InnPriceHundredFiftyGp:
  emit SomSetStoryVariable, { selector = $F9, value = $07 }
; CallEvent in an original bounded event record.
  %SomCallEvent($0330)
  text SomDialogue, "150"
; JumpToEvent in an original bounded event record.
  %SomJumpEvent($0331)
; EndEvent in an original bounded event record.
  emit SomEndEvent

; Event $0328. 200 GP inn price text.
Event328Observed:
  emit SomSetStoryVariable, { selector = $F9, value = $08 }
  %SomCallEvent($0330)
  text SomDialogue, "200"
  %SomJumpEvent($0331)
  emit SomEndEvent

; Event $0329 ends immediately.
Event0329End:
  emit SomEndEvent

; Event $032A ends immediately.
Event032AEnd:
  emit SomEndEvent

; Event $032B ends immediately.
Event032BEnd:
  emit SomEndEvent

; Event $032C ends immediately.
Event032CEnd:
  emit SomEndEvent

; Event $032D ends immediately.
Event032DEnd:
  emit SomEndEvent

; Event $032E ends immediately.
Event032EEnd:
  emit SomEndEvent

; Event $032F ends immediately.
Event032FEnd:
  emit SomEndEvent

; Shared inn greeting and displayed fee.
; Event $0330. Inn prompt opening before the room price.
Script0330DwarfInnWatts:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomScreenEffect, { mode = $08 }
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, " One night is "
  emit SomReturnFromCall
  emit SomEndEvent

; Shared inn stay choice.
; Event $0331. Inn prompt price suffix and confirmation choices.
Script0331DwarfInnWatts:
  text SomDialogue, "  GP.\n Want to stay?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($004F)
  %SomJumpEvent($0332)
  %SomJumpEvent($004F)
  emit SomEndEvent

; Event $0332. Snapshot party death states, select an inn payment tier, and branch on the
; payment result.
; Snapshot death states, select one of nine fee helpers, then branch on the payment result. Helper
; calls for absent party members are skipped.
InnDispatch0332:
  emit SomSetStoryVariable, { selector = $70, value = $00 }
  emit SomSetStoryVariable, { selector = $71, value = $00 }
  emit SomSetStoryVariable, { selector = $72, value = $00 }
  emit SomTestStoryRange, { selector = $0C, inclusiveBounds = $11 }
  %SomCallEvent($0334)
  emit SomTestStoryRange, { selector = $0D, inclusiveBounds = $11 }
  %SomCallEvent($0335)
  emit SomTestStoryRange, { selector = $0E, inclusiveBounds = $11 }
  %SomCallEvent($0336)
  emit SomSetStoryVariable, { selector = $0F, value = $00 }
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $00 }
  %SomCallEvent($0340)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $11 }
  %SomCallEvent($0341)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $22 }
  %SomCallEvent($0342)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $33 }
  %SomCallEvent($0343)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $44 }
  %SomCallEvent($0344)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $55 }
  %SomCallEvent($0345)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $66 }
  %SomCallEvent($0346)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $77 }
  %SomCallEvent($0347)
  emit SomTestStoryRange, { selector = $F9, inclusiveBounds = $8F }
  %SomCallEvent($0348)
  emit SomTestStoryRange, { selector = $0F, inclusiveBounds = $00 }
  %SomJumpEvent($0485)
  %SomJumpEvent($0337)
  emit SomEndEvent

; Event $0333. Set the sprite moving east for 12 ticks, then return.
; Five-byte sprite-targeted helper 0333. Its script executes even with the boy-only party; a script
; call does not establish a present actor or visible movement.
InnSpriteWakeHelper0333:
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $8C }
  emit SomReturnFromCall
  emit SomEndEvent

; Test selector 1's status byte +0191 with mask 80 before conditionally incrementing inn-death
; snapshot CF70; return afterward.
; Event $0334. Snapshot the boy's death status for the inn sequence.
; Scripts 0334..0336, eight bytes each; only boy helper is called in this capture.
InnDeathSnapshotHelpers0334:
  emit SomTestActorFieldAtLeast, { actorSelector = $01, fieldOffset = $91, literal = $80 }
  emit SomIncrementStoryNibble, { selector = $70 }
  emit SomReturnFromCall
  emit SomEndEvent

; Test selector 2's status byte +0191 with mask 80 before conditionally incrementing inn-death
; snapshot CF71; return afterward.
; Event $0335. Snapshot the Girl's death status for the inn sequence.
Event0335SnapshotGirlDeathForInn:
  emit SomTestActorFieldAtLeast, { actorSelector = $02, fieldOffset = $91, literal = $80 }
  emit SomIncrementStoryNibble, { selector = $71 }
  emit SomReturnFromCall
  emit SomEndEvent

; Test selector 3's status byte +0191 with mask 80 before conditionally incrementing inn-death
; snapshot CF72; return afterward.
; Event $0336. Snapshot the Sprite's death status for the inn sequence.
Event0336SnapshotSpriteDeathForInn:
  emit SomTestActorFieldAtLeast, { actorSelector = $03, fieldOffset = $91, literal = $80 }
  emit SomIncrementStoryNibble, { selector = $72 }
  emit SomReturnFromCall
  emit SomEndEvent

; Insufficient money dialogue.
; Event $0337. A shopkeeper says the party does not have enough money.
Script0337SpriteWatts:
  emit SomOpenDialogueWindow
  text SomDialogue, " Not enough money."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Event $0338. Set the boy moving west for 12 ticks, then return.
; Scripts 0338..033F: eight five-byte action/facing helpers, each bounded by the next pointer and 02
; 00. All helper scripts execute; girl/sprite-targeted calls do not prove those actors are present.
InnBedActorHelpers0338:
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $CC }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0339. Set the girl moving west for 12 ticks, then return.
Event0339MoveGirlWest:
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $CC }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $033A. Set the sprite moving west for 12 ticks, then return.
Event033AMoveSpriteWest:
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $CC }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $033B. Assign action $A3 to the boy and return.
Event033BBoyActionA3:
  emit SomPlayActorAction, { actorSelector = $01, action = $A3 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $033C. Assign action $A3 to the girl and return.
Event033CGirlActionA3:
  emit SomPlayActorAction, { actorSelector = $02, action = $A3 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $033D. Assign action $A3 to the sprite and return.
Event033DSpriteActionA3:
  emit SomPlayActorAction, { actorSelector = $03, action = $A3 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $033E. Set the boy moving east for 12 ticks, then return.
Event033EMoveBoyEast:
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $8C }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $033F. Set the girl moving east for 12 ticks, then return.
Event033FMoveGirlEast:
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $8C }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0340. Request a 5 GP debit, then return.
; Nine helpers 0340..0348, five bytes each. Tier 1 calls the 10-GP record; tier range 8..15 uses the
; final 200-GP record.
InnPaymentHelpers0340:
  emit SomSubtractPartyMoney, { amountGp = $0005 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0341. Request a 10 GP debit, then return.
Event0341Debit10Gp:
  emit SomSubtractPartyMoney, { amountGp = $000A }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0342. Request a 15 GP debit, then return.
Event0342Debit15Gp:
  emit SomSubtractPartyMoney, { amountGp = $000F }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0343. Request a 30 GP debit, then return.
Event0343Debit30Gp:
  emit SomSubtractPartyMoney, { amountGp = $001E }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0344. Request a 50 GP debit, then return.
Event0344Debit50Gp:
  emit SomSubtractPartyMoney, { amountGp = $0032 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0345. Request a 100 GP debit, then return.
Event0345Debit100Gp:
  emit SomSubtractPartyMoney, { amountGp = $0064 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0346. Request a 120 GP debit, then return.
Event0346Debit120Gp:
  emit SomSubtractPartyMoney, { amountGp = $0078 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0347. Request a 150 GP debit, then return.
Event0347Debit150Gp:
  emit SomSubtractPartyMoney, { amountGp = $0096 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0348. Request a 200 GP debit, then return.
Event0348Debit200Gp:
  emit SomSubtractPartyMoney, { amountGp = $00C8 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0349 ends immediately.
Event0349End:
  emit SomEndEvent

; Event $034A ends immediately.
Event034AEnd:
  emit SomEndEvent

; Event $034B ends immediately.
Event034BEnd:
  emit SomEndEvent

; Event $034C ends immediately.
Event034CEnd:
  emit SomEndEvent

; Event $034D ends immediately.
Event034DEnd:
  emit SomEndEvent

; Event $034E ends immediately.
Event034EEnd:
  emit SomEndEvent

; Event $034F ends immediately.
Event034FEnd:
  emit SomEndEvent

; Event $0350. Actor predicates and state updates, then return
; Event $0350. Crystal Orb helper for Gnome. Test stored spell IDs, update the result stage, or
; route to the elemental hint.
Event350Observed:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $98, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent($0358)
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $03 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $98, value = $03 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $02 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $98 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $01 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $98 }
  emit SomReturnFromCall
  emit SomEndEvent

; Event 351.
; Event $0351. Crystal Orb helper for Undine. Test stored spell IDs, update the result stage, or
; route to the elemental hint.
Event351Observed:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $99, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent($0359)
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $09 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $99, value = $03 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $08 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $99 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $07 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $99 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $06 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $99 }
  emit SomReturnFromCall
  emit SomEndEvent

; Classify Sylphid spells on the Crystal Orb; Analyzer reveals its element.
; Event $0352. Crystal Orb helper for Sylphid. Test stored spell IDs, update the result stage,
; or route to the elemental hint.
Event352CrystalOrbSylphidSpell:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $9A, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent($035A)
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $15 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $9A, value = $03 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $14 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9A }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $13 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9A }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $12 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9A }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0353. Crystal Orb helper for Salamando. Test stored spell IDs, update the result stage,
; or route to the elemental hint.
Event353Script:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $9B, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent($035B)
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $0F }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $9B, value = $03 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $0E }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9B }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $0D }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9B }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $0C }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9B }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0354. Crystal Orb helper for Lumina. Test stored spell IDs, update the result stage, or
; route to the elemental hint.
Event0354TestLuminaCrystalOrbSpell:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $9C, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$35C].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $29 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $9C, value = $01 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $28 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9C }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0355. Crystal Orb helper for Shade. Test stored spell IDs, update the result stage, or
; route to the elemental hint.
Event0355TestShadeCrystalOrbSpell:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $9D, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$35D].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $27 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $9D, value = $03 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $26 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9D }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $25 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9D }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $24 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9D }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0356. Crystal Orb helper for Luna. Test stored spell IDs, update the result stage, or
; route to the elemental hint.
Event0356TestLunaCrystalOrbSpell:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $9E, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$35E].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $1B }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $9E, value = $03 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $1A }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9E }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $19 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9E }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $18 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9E }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0357. Crystal Orb helper for Dryad. Test stored spell IDs, update the result stage, or
; route to the elemental hint.
Event0357TestDryadCrystalOrbSpell:
  emit SomLoopActorAction, { actorSelector = $04, action = $80 }
  emit SomWaitForActorActions
  emit SomSetStoryVariable, { selector = $9F, value = $00 }
  emit SomTestActorFieldEqual, { actorSelector = $04, fieldOffset = $81, literal = $17 }
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$35F].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $20 }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomSetStoryVariable, { selector = $9F, value = $02 }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $1F }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9F }
  emit SomTestActorFieldAtLeast, { actorSelector = $04, fieldOffset = $81, literal = $1E }
  emit SomReturnFromCall
  emit SomYieldEvent
  emit SomDecrementStoryNibble, { selector = $9F }
  emit SomReturnFromCall
  emit SomEndEvent

; Event $0358. Insert Gnome's name into the elemental hint.
Event0358InsertGnomeNameInHint:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $06 }

; Editable dialogue text in event $358, at offset 11 from its directory start.
Event358GnomeNameText:
  text SomDialogue, "Gnome"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$360].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Event $0359. Insert Undine's name into the elemental hint.
Event359Script:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $82 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $06 }
  text SomDialogue, "Undine"
  %SomJumpEvent($0360)
  emit SomEndEvent

; Event 035A reveals Sylphid as the effective element.
; Event $035A. Insert Sylphid's name into the elemental hint.
; Name Sylphid as the effective magic element.
Event35ARevealSylphidWeakness:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $84 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $05 }
  text SomDialogue, "Sylphid"
  %SomJumpEvent($0360)
  emit SomEndEvent

; Event $035B. Insert Salamando's name into the elemental hint.
Event35BScript:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $83 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $04 }
  text SomDialogue, "Salamando"
  %SomJumpEvent($0360)
  emit SomEndEvent

; Event $035C. Insert Lumina's name into the elemental hint.
Event35CObserved:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $85 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $06 }
  text SomDialogue, "Lumina"
  %SomJumpEvent($0360)
  emit SomEndEvent

; Event $035D. Insert Shade's name into the elemental hint.
Event035DInsertShadeNameInHint:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $86 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $06 }

; Editable dialogue text in event $35D, at offset 11 from its directory start.
Event35DShadeNameText:
  text SomDialogue, "Shade"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$360].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Event $035E. Insert Luna's name into the elemental hint.
Event035EInsertLunaNameInHint:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $87 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $07 }

; Editable dialogue text in event $35E, at offset 11 from its directory start.
Event35ELunaNameText:
  text SomDialogue, "Luna"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$360].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Event $035F. Insert Dryad's name into the elemental hint.
Event035FInsertDryadNameInHint:
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $0F, parameter3 = $88 }
  emit SomLoopActorAction, { actorSelector = $04, action = $88 }
  emit SomOpenDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $06 }
  text SomDialogue, "Dryad"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$360].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Append magic-effectiveness text to the element name.
; Event $0360. Elemental hint suffix confirming that the named magic will work.
Event360Observed:
  text SomDialogue, "'s magic\n"
  emit SomSetDialogueSegmentControl, { flags = $07 }
  text SomDialogue, "will work!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0361 ends immediately.
Event0361End:
  emit SomEndEvent

; Event $0362 ends immediately.
Event0362End:
  emit SomEndEvent

; Event $0363. The Elder warns the party that leaving now means they cannot return and directs
; them to find the Magic Rope.
Event0363ElderWarnsPartyToFindMagicRope:
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:Leave now and you'll\n never return."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " First find the Magic Rope\n hidden up above..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0364. The Elder reports that Jema left with Pandoran soldiers.
Event364ElderReportsJemaDeparture:
  emit SomClearDialogueWindow
  text SomDialogue, "ELDER:Jema took off with\n some Pandoran soldiers."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0365. Jema reports that thieves are below and sends the party to investigate while he
; handles the palace.
Event0365JemaSendsPartyAfterThieves:
  emit SomOpenDialogueWindow
  text SomDialogue, "JEMA:The thieves are below.\n Next they'll hit the\n Underground Palace."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n I'll handle the Palace.\n You check this out!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Keep alert! We don't know\n what lies below!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0366. The Elder wonders what could have made the enormous hole.
Event366ElderInspectsHole:
  emit SomTestStoryRange, { selector = $1B, inclusiveBounds = $4F }
  %SomJumpEvent($0367)
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:What could make a\n hole THIS big?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0367. The Elder welcomes the party back and remarks that they seem older.
Event367ElderWelcomesPartyBack:
  emit SomOpenDialogueWindow
  text SomDialogue, "ELDER:You're safe! Somehow\n you seem older..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomTestStoryRange, { selector = $1E, inclusiveBounds = $11 }
  %SomJumpEvent($0364)
  emit SomTestStoryRange, { selector = $5C, inclusiveBounds = $00 }
  %SomJumpEvent($04D0)
; CloseDialogueWindow in the original bounded event storage.
  emit SomCloseDialogueWindow
; EndEvent in the original bounded event storage.
  emit SomEndEvent

; Event $0368. Test story bytes D7 and 1B around a room change and conditional event jumps.
Event368Observed:
  emit SomTestStoryRange, { selector = $D7, inclusiveBounds = $00 }
  %SomJumpEvent($0363)
  emit SomChangeRoom, { opcode = $19, exitIdLow = $C2 }
  %SomJumpEvent($0720)
  emit SomEndEvent

; Event $0369. Jump to event $036F if RAM_WATER_SEED_RECOVERY_STAGE is $01. Otherwise end.
Event369Observed:
  emit SomTestStoryRange, { selector = $1B, inclusiveBounds = $11 }
  %SomJumpEvent($036F)
  emit SomEndEvent

; Event $036A. The defeated boss drops the Mana Seed; the party plans to return it to the Water
; Palace.
Event36ARecoverWaterSeedAndReturn:
  emit SomHoldPartyControl
  %SomCallEvent($0507)
  %SomCallEvent($07C3)
  emit SomIncrementStoryNibble, { selector = $1B }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $A2 }
  emit SomOpenDialogueWindow
  text SomDialogue, "BOSS:NUTS! Oh, well...\n See ya, bye!"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $7F }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $1B }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  emit SomSetDialogueSegmentControl, { flags = $04 }
  text SomDialogue, "Recoverd Mana seed!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomChangeRoom, { opcode = $19, exitIdLow = $C3 }
  %SomCallEvent($07CF)
  emit SomOpenDialogueWindow
  text SomDialogue, "Let's bring it back\nto the Water Palace!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $11, value = $0E }
  emit SomSetStoryVariable, { selector = $1E, value = $01 }
  emit SomSetStoryVariable, { selector = $50, value = $01 }
  emit SomEndEvent

; Event $036B. Change room, test story byte 1B and conditionally jump to event 036D.
Event36BObserved:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $9F }
  emit SomTestStoryRange, { selector = $1B, inclusiveBounds = $03 }
  %SomJumpEvent($036D)
  emit SomEndEvent

; Event $036C. Change to an alternate room, test story byte 1B and conditionally jump to event
; 036D.
Event036CChangeRoomAndTestStory1B:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $A0 }
  emit SomTestStoryRange, { selector = $1B, inclusiveBounds = $03 }
  %SomJumpEvent($036D)
  emit SomEndEvent

; Event $036D. The boss urges the boys to collect the party, then loses control as their energy
; surges.
Event36DScorpionArmyKilroyMalfunction:
  %SomCallEvent($0480)
  emit SomIncrementStoryNibble, { selector = $FF }
  %SomCallEvent($07C4)
  emit SomOpenDialogueWindow
  text SomDialogue, "BOSS:Go get them now!\n See ya, farewell,\n good bye children!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomScreenEffect, { mode = $00 }
  emit SomWaitForInputOrTimer, { timerOrInput = $03 }
  emit SomScreenEffect, { mode = $01 }
  %SomCallEvent($0784)
  emit SomOpenDialogueWindow
  text SomDialogue, "BOSS:Aiee! What's wrong?\nBOYS: Too much energy...\n it's out of control!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nBOSS:Nooo! Remove the seed!\n Use the auxillary power!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $FF }
  emit SomEndEvent

; Event $036E. Test story byte 1B and conditionally change room.
Event036EChooseRoomChangeByStory1B:
  emit SomTestStoryRange, { selector = $1B, inclusiveBounds = $4F }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $A2 }
  emit SomEndEvent

; Event $036F. The Scorpion army admits stealing the Water Seed and threatens to keep the party
; from leaving.
Event36FScorpionArmyIntroducesKilroy:
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $08 }
  emit SomWaitForActorActions
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
  text SomDialogue, " Aha! The Water seed!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $58 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $44 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $44 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $44 }
  emit SomWaitForActorActions
  %SomCallEvent($0052)
  text SomDialogue, " How'd you get in here?\n"
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $58 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $44 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $44 }
  emit SomMoveOrFaceActor, { actorSelector = $03, directionAndDuration = $44 }
  emit SomWaitForActorActions
  %SomCallEvent($0052)
  text SomDialogue, " You realize we can't\n let you leave..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $50 }
  emit SomWaitForActorActions
  text SomDialogue, "BOSS:Welcome! We, the\n Scorpion army, will rule\n the world!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "BOYS:Check it out!"
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomWaitForActorActions
  text SomDialogue, "BOSS:Shuddap!"
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  text SomDialogue, "\n WE took the Water seed..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n ...to complete our Super\n Deluxe Robot!\n We call it “Kilroy...”"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nBOYS:Hubba, hubba!\nBOSS:Do it!!\nBOYS:Aye aye, Sir."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $1B }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $05, action = $81 }
  emit SomLoopActorAction, { actorSelector = $06, action = $81 }
  emit SomLoopActorAction, { actorSelector = $07, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $40 }
  emit SomIncrementStoryNibble, { selector = $1B }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event script $0370.
; Event $0370. Todo Village introduction.
Script0370Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is Todo Village."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0371.
; Event $0371. A resident says a paradise is hidden in the Crystal Forest.
Script0371Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "A paradise is hidden in\nthe Crystal Forest."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0372.
; Event $0372. A resident complains of being hungry.
Script0372Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm starved!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0373.
; Event $0373. A resident mentions a strange old man in the Ice Forest.
Script0373Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "There's a strange old man\nin the Ice Forest..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0374.
; Event $0374. A resident notices the weather becoming unbearably warm.
Script0374Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "It's growing unbearably\nwarm..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0375.
; Event $0375. Watts complains about the cold and asks about weapon upgrades.
Script0375Event:
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "WATTS:Burr! What kept ya?\n Weapons powered up?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomOpenWeaponUpgradeRing
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Event script $0376.
; Event $0376. The blacksmith asks about an unfamiliar person.
Script0376Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "I'm the town's blacksmith!\nWho's this creep?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0377 ends immediately.
Event0377End:
  emit SomEndEvent

; Event $0378. Watts says the town smells like war and asks whether the party found weapon orbs.
Event378Script:
  %SomCallEvent($0480)
  emit SomOpenDialogueWindow
  emit SomPresentSuspendedDialogueService
  emit SomShowCurrentMoney
  text SomDialogue, "Watts:This town smells\n like war...\n Found any new weapon orbs?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomOpenWeaponUpgradeRing
  emit SomEraseSuspendedDialogueService
  emit SomEndEvent

; Event $0379 ends immediately.
Event0379End:
  emit SomEndEvent

; Event $037A ends immediately.
Event037AEnd:
  emit SomEndEvent

; Event $037B ends immediately.
Event037BEnd:
  emit SomEndEvent

; Event script $037C.
; Event $037C. Rudolph reports that his master has been taken by a monster in the Ice Palace.
Script037CEvent:
  emit SomOpenDialogueWindow
  text SomDialogue, "RUDOLPH:Heeelp!\n My master's gone!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " No one's in the Ice Palace\n except a monster!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " The monster's got Master!\n Heeelp!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $26, inclusiveBounds = $00 }
  emit SomIncrementStoryNibble, { selector = $26 }
  emit SomEndEvent

; Event $037D. Rudolph thanks the party for rescuing his master.
Event37DRudolphAfterSantaRescue:
  emit SomOpenDialogueWindow
  text SomDialogue, "RUDOLPH:Oh, thank you!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $037E. Santa promises to make children happy again.
Event37ESantaAfterRescue:
  emit SomOpenDialogueWindow
  text SomDialogue, "SANTA:I'll work to make\n kids happy again!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $037F.
; Event $037F. Load map exit $14D with a continuation to jump to event $0704.
Script037FEvent:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $4D }
  %SomJumpEvent($0704)
  emit SomEndEvent

; Event script $0380.
; Event $0380. Test story bytes 26 and 27 for conditional event jumps, then issue room and event
; transfers.
Script0380Event:
  emit SomTestStoryRange, { selector = $26, inclusiveBounds = $01 }
  %SomJumpEvent($037F)
  emit SomTestStoryRange, { selector = $27, inclusiveBounds = $3F }
  %SomJumpEvent($0383)
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $14 }
  %SomJumpEvent($0720)
  emit SomEndEvent

; Event script $0381.
; Event $0381. Call event 0505, set the low nibble of story byte 26 to 2, then issue room and
; event transfers.
Script0381Event:
  %SomCallEvent($0505)
  emit SomSetStoryVariable, { selector = $26, value = $02 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $14 }
  %SomJumpEvent($0720)
  emit SomEndEvent

; Event $0382. Test story byte 27, conditionally jump, then issue room and event transfers.
Event0382RouteRoomAndEventByStory27:
  emit SomTestStoryRange, { selector = $27, inclusiveBounds = $3F }
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$38B].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $11 }
  %SomJumpEvent($0720)
  emit SomEndEvent

; Event $0383. Load map exit $145 with a continuation to jump to event $0724.
Event0383LoadExit145ThenJump0724:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $45 }
  %SomJumpEvent($0724)
  emit SomEndEvent

; Event script $0384.
; Event $0384. A resident explains how to use the stove and asks the party to relight it when it
; cools.
Script0384Event:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomOpenDialogueWindow
  text SomDialogue, "Hey, who're you?\nHaven't we met? Oh, well.\nWatch this stove."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nJust whack it if it cools\ndown. Okay?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $BF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $7F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $7F }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $27 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event script $0385.
; Event $0385. Resort greeting that compares the climate to the tropics.
Script0385Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "Welcome to the tropics!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0386.
; Event $0386. A resident says the resort is going to be beautiful.
Script0386Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "This place is gonna be\ngorgeous!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0387.
; Event $0387. A resident says the resort attracts wealth and impresses kings.
Script0387Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "Everyone here has deep\npockets. Even Kings are\ndazzled by this place!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0388.
; Event $0388. A resident declares that money is better than Mana.
Script0388Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "Money's better than Mana!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0389.
; Event $0389. A resident marvels that the resort stays hot while it snows outside.
Script0389Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "It's hot here even when\nit's snowing outside!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $038A ends immediately.
Event038AEnd:
  emit SomEndEvent

; Event $038B. Load map exit $15F with a continuation to jump to event $0724.
Event038BLoadExit15FThenJump0724:
  emit SomChangeRoom, { opcode = $19, exitIdLow = $5F }
  %SomJumpEvent($0724)
  emit SomEndEvent

; Event script $038C.
; Event $038C. A resident hears something and asks whether to open it.
Script038CEvent:
  %SomCallEvent($0480)
  %SomCallEvent($0789)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0789)
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  %SomCallEvent($0789)
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  emit SomOpenDialogueWindow
  text SomDialogue, " ...?"
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent($0789)
  emit SomWaitForInputOrTimer, { timerOrInput = $04 }
  %SomCallEvent($0789)
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  emit SomOpenDialogueWindow
  text SomDialogue, " I hear something...\n Shall I open it?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  %SomJumpEvent($038D)
  %SomJumpEvent($0000)
  emit SomEndEvent

; Event script $038D.
; Event $038D. The boss blames the party for ruining the scheme; boys report a strange old man
; took Salamando.
Script038DEvent:
  emit SomIncrementStoryNibble, { selector = $27 }
  emit SomRefreshRoomActors
  emit SomScreenTint, { mode = $06, targetRgbFlags = $0010 }
  %SomCallEvent($0060)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomScreenEffect, { mode = $07 }
  %SomCallEvent($079D)
  emit SomIncrementStoryNibble, { selector = $27 }
  emit SomRefreshRoomActors
  %SomCallEvent($07DE)
  %SomCallEvent($0582)
  emit SomIncrementStoryNibble, { selector = $27 }
  emit SomRefreshRoomActors
  emit SomQueueAudioRequest, { command = $01, id = $20, parameter2 = $1A, parameter3 = $8F }
  emit SomChangeRoom, { opcode = $19, exitIdLow = $42 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $14 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $0C }
  emit SomWaitForActorActions
  %SomCallEvent($0054)
  emit SomOpenDialogueWindow
  text SomDialogue, "BOSS:YOU again!?"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, " Didn't\n you recognize them?\nBOYS:Uh, sorry..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "BOSS:Everyone's gone!\n I was about to become rich!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $82 }
  emit SomWaitForActorActions
  text SomDialogue, " Huh?\n Fire Palace seed?\n I haven't a clue."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $C4 }
  emit SomWaitForActorActions
  text SomDialogue, "BOYS:I saw an odd old guy\n when we nabbed Salamando!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomDialogue, "BOSS:Don't HELP them!"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $84 }
  emit SomWaitForActorActions
  text SomDialogue, " See ya, bye!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $7F }
  emit SomWaitForActorActions
  %SomCallEvent($0053)
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $7F }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $27 }
  emit SomRefreshRoomActors
  %SomJumpEvent($0724)
  emit SomEndEvent

; Event script $038E.
; Event $038E. A worker says the residents are treated like slaves and warns the party to watch
; the stove.
Script038EEvent:
  emit SomOpenDialogueWindow
  text SomDialogue, "We're like slaves here!\n"
  emit SomTestStoryRange, { selector = $27, inclusiveBounds = $00 }
  %SomJumpEvent($05FF)
  text SomDialogue, "Watch that stove!\n"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $038F.
; Event $038F. A resident boasts that the resort is popular.
Script038FEvent:
  emit SomOpenDialogueWindow
  text SomDialogue, "Our resort's a hit!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0390.
; Event $0390. A resident says they moved from Gold City.
Script0390Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "I moved from Gold City."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0391.
; Event $0391. A resident says it is fashionable to own a second house at the resort.
Script0391Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "It's “in” to own a 2nd\nhouse here."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0392.
; Event $0392. A resident praises the resort.
Script0392Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "You can't beat this place!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event script $0393.
; Event $0393. A resident credits his wife with finding the resort.
Script0393Event:
  emit SomOpenDialogueWindow
  text SomDialogue, "So glad my wife found this\nplace!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $0394 ends immediately.
Event0394End:
  emit SomEndEvent

; Event $0395 ends immediately.
Event0395End:
  emit SomEndEvent

; Event $0396. Mara wishes the party luck.
Event0396MaraWishesPartyLuck:
  emit SomOpenDialogueWindow
  text SomDialogue, "MARA:Good luck!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $0397. Mara reveals her husband was caught with the Gold Tower Key, gives it to the
; party, and vows revenge.
Event397MaraGivesGoldTowerKey:
  emit SomIncrementStoryNibble, { selector = $30 }
  emit SomSetStoryVariable, { selector = $37, value = $01 }
  emit SomOpenDialogueWindow
  text SomDialogue, "MARA:My husband was caught\n stealing a secret key on\n the Gold Isle."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Look! Here it is! Found it\n hidden in his things."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " I'd gladly exchange it to\n have him back..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Here, it's yours.\n I'll get my revenge!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "\n"
  %SomCallEvent($0721)
  text SomDialogue, "  Got Gold Tower Key!"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($070D)
  emit SomEndEvent

; Event $0398. Hold party control, move actor 80, wait, increment the low nibble of story byte
; 30, and refresh room actors.
Event398MaraFirstEncounter:
  emit SomHoldPartyControl
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $20 }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $30 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $0399. Mara reveals she is a Tasnican spy, gives the sewer route and password 634, and
; continues her husband's work.
Event399MaraPassword634:
  emit SomTestStoryRange, { selector = $30, inclusiveBounds = $33 }
  %SomJumpEvent($0397)
  emit SomTestStoryRange, { selector = $30, inclusiveBounds = $4F }
  %SomJumpEvent($0396)
  emit SomOpenDialogueWindow
  text SomDialogue, "MARA:Ha!\n I know who you are!\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":!?.."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nMARA:Jema's friends, right?\n See, I'm really a\n Tasnican spy!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n So was my husband 'till he\n got...caught.\n I'm continuing his work."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Enter Northtown from the\n Resistance's sewer-way,\n east of here."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Give the guard this\n secret number: “634”."
  emit SomTestStoryRange, { selector = $30, inclusiveBounds = $11 }
  emit SomIncrementStoryNibble, { selector = $30 }
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $039A. Southtown introduction.
Event39ASouthtownWelcome:
  emit SomOpenDialogueWindow
  text SomDialogue, "This is Empire Southtown.\n"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $039B. A resident compares the sizes of Southtown and Northtown.
Event39BScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "Southtown's not as big as\nNorthtown."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $039C. A resident comments on Mara, who lives nearby.
Event39CScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "A woman named Mara lives\nhere. She's a nut case!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $039D ends immediately.
Event039DEnd:
  emit SomEndEvent

; Event $039E. A resident mentions the small box Mara always carries.
Event39EScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "Mara always carries around\na little box..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $039F. A resident says the Emperor prepares for peace by building a monster force for
; war.
Event39FScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "These days the Emperor has\nsuch bizarre thoughts..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Seeking peace, he prepares\nfor war. He even has a forceof monsters in the castle!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03A0 ends immediately.
Event03A0End:
  emit SomEndEvent

; Event $03A1. A guard forbids loitering.
Event3A1Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "No loitering!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03A2. Move actor 80, wait, loop action 81, wait for timer 20, increment the low nibble
; of story byte 31, and refresh actors.
Event3A2SewerGuardFirstMeeting:
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $80, action = $81 }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomIncrementStoryNibble, { selector = $31 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $03A3. If RAM_SOUTHTOWN_MARA_STAGE is within $02-$0F, jump to event $03A4. Otherwise
; jump to event $05B1.
Event3A3SewerGuardPasswordAdmission:
  emit SomTestStoryRange, { selector = $30, inclusiveBounds = $2F }
  %SomJumpEvent($03A4)
  %SomJumpEvent($05B1)
  emit SomEndEvent

; Event $03A4. A guard prompts the party to enter the secret number.
Event3A4SewerPasswordPrompt:
  emit SomHoldPartyControl
  emit SomTestStoryRange, { selector = $0A, inclusiveBounds = $1F }
  %SomJumpEvent($03A5)
  %SomCallEvent($0480)
  emit SomTestStoryRange, { selector = $5A, inclusiveBounds = $3F }
  %SomJumpEvent($03A6)
  emit SomOpenDialogueWindow
  text SomDialogue, "Try the secret number!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomSetDialogueSegmentControl, { flags = $08 }
  text SomDialogue, "“ ? ? ? ”"
  %SomJumpEvent($05B0)
  emit SomEndEvent

; Event $03A5. A resident warns the party to keep password 634 quiet.
Event03A5KeepSewerPasswordSecret:
  emit SomOpenDialogueWindow
  text SomDialogue, "“634! 634!”\nShh! Not so loud!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $03A6. Sewer password response giving all three digits.
Event03A6RevealSewerPassword:
  emit SomOpenDialogueWindow
  text SomDialogue, "“634!”\n"
  %SomJumpEvent(($0300 | ((EventScriptPointersC9[$3A7].offset - EventScriptPointersC9[$300].offset) / 2)))
  emit SomEndEvent

; Event $03A7. A guard recognizes the password and lets the party in.
Event3A7SewerGuardOpensPassage:
  text SomDialogue, "..!"
  %SomCallEvent($0052)
  %SomCallEvent($0060)
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $80, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, " Enter!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $0A, value = $01 }
  emit SomEndEvent

; Event $03A8. Clear the low nibble of story byte 0A and call events 07CE and 078D.
Event3A8SewerEntry:
  emit SomSetStoryVariable, { selector = $0A, value = $00 }
  %SomCallEvent($07CE)
  %SomCallEvent($078D)
  emit SomEndEvent

; Event $03A9. Call event 07C3, test story byte 32 and conditionally jump to event 03AA.
Event3A9Script:
  %SomCallEvent($07C3)
  emit SomTestStoryRange, { selector = $32, inclusiveBounds = $00 }
  %SomJumpEvent($03AA)
  emit SomEndEvent

; Event $03AA. Krissie questions the party, then welcomes them to the Resistance after learning
; Jema sent them.
Event3AAScript:
  %SomCallEvent($047F)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomDialogue, "KRISSIE:Who're you?\n Imperial spies?\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Hardly!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $50 }
  emit SomWaitForActorActions
  text SomDialogue, "KRISSIE:Jema told us about\n you! Welcome to the\n Resistance!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $04 }
  emit SomWaitForActorActions
  %SomCallEvent($0058)
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":I'm "
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, "!\n How do you do?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomLoopActorAction, { actorSelector = $02, action = $A6 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Wow!\n You're...a WOMAN!!!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $02 }
  text SomDialogue, ":Jealous?\n"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $80 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Knock it off!\n I'm Dyluck's girl!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  text SomDialogue, "KRISSIE:You KNOW Dyluck?\n"
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Of course...why?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "KRISSIE:A “Dyluck's” been\n draining people's energy\n at the ruins to the east."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  emit SomInsertPartyName, { partySlot = $01 }
  text SomDialogue, ":Like in Pandora!\n But why's Dyluck..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "KRISSIE:Something must be\n controlling him.\n We'll check on that."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomIncrementStoryNibble, { selector = $32 }
  emit SomRefreshRoomActors
  emit SomEndEvent

; Event $03AB ends immediately.
Event03ABEnd:
  emit SomEndEvent

; Event $03AC. A resident recalls the Empire's past war with the Republic.
Event3ACScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "We once fought the\nRepublic."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03AD. A resident lists the Empire's main territories.
Event3ADScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Empire consists of this\ntown, Southtown and the\nGold Isle."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03AE. Northtown introduction identifying it as the Empire's capital.
Event3AEScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "This's Northtown, capitol\nof the Empire."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03AF. A child says Phanna gave them candy and they can get more at the ruins.
Event3AFScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "Phanna gave me some candy.\nI can get MORE if I go see\nher at the ruins!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B0. A frightened child calls for their mother.
Event3B0Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Heeelp! Mama!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B1. A man asks where his wife is and says she has been acting strangely.
Event3B1Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Seen my wife? She's acting\nstrangely all of a sudden."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B2. Silent dialogue response.
Event3B2Script:
  emit SomOpenDialogueWindow
  text SomDialogue, " ......"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B3. A guard admits anyone who has business at the castle.
Event3B3Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Pass if you have business\nat the castle."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B4. A soldier says the Empire will find the Resistance base.
Event3B4Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "We'll find the resistance's\nbase soon!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B5. A resident says something is hidden under the coral to the south.
Event3B5Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Something's hidden under\nthe coral to the south!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B6. A resident urges the party to keep hoping.
Event3B6Script:
  emit SomOpenDialogueWindow
  emit SomTestStoryRange, { selector = $3A, inclusiveBounds = $22 }
  %SomJumpEvent($03BD)
  text SomDialogue, "Do not lose hope!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B7. A resident welcomes the party to make themselves at home.
Event3B7Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Make yourself at home!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B8. A woman says she must dress for the castle party.
Event3B8Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Oh dear, I must dress for\nthe castle party!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03B9. A resident says their sister is imagining the castle parties.
Event3B9Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "There AREN'T any parties!\nMy sister's going nuts!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03BA. A resident fears for their family as the Emperor expands his war.
Event3BAScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "Why's the Emperor taking\non the world..?\nI fear for my family!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03BB. A resident mentions their large family.
Event3BBScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "We have a big family here!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03BC. A child asks whether dinner is ready.
Event3BCScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "Is dinner ready yet, Mom?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03BD. A doctor says Phanna's vital signs are abnormal but reassures the party she will
; recover.
Event03BDDoctorAssessesPhanna:
  text SomDialogue, "DOCTOR:I examined Phanna!\n her vital signs are\n WAY off."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Don't worry, though.\n She'll be okay."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $03BE ends immediately.
Event03BEEnd:
  emit SomEndEvent

; Event $03BF ends immediately.
Event03BFEnd:
  emit SomEndEvent

; Confirm that the white-dragon rumor was true.
; Event $03C0. White Dragon Rumor Confirmed Dialogue
Event03C0WhiteDragonRumorConfirmedDialogue:
Event3C0DragonRumorConfirmed = Event03C0WhiteDragonRumorConfirmedDialogue
  text SomDialogue, " There really WAS one!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C1. A resident compares the creature with larger ones.
Event03C1ResidentComparesCreatureSizes:
  text SomDialogue, " But I've seen 'em bigger.\n This one might be a runt!"
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $03C2. Krissie wishes the party luck.
Event3C2Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "KRISSIE:Good luck!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C3. A girl says Krissie leads the Resistance.
Event3C3Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Krissie is our leader."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C4. A member explains that Krissie kept the Resistance together after her father was
; caught.
Event3C4Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "MAN:Krissie's dad founded\n the Resistance..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " When he was caught, she\n kept us together."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " She's only 18, but she's\n brilliant!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C5. A resident dates the start of the trouble to fifteen years ago.
Event3C5Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "All the trouble started\nabout 15 years ago."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C6. A resident says Krissie had to grow up too quickly.
Event3C6Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Krissie had to grow up too\nfast."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C7. Dialogue urging the party to get moving.
Event3C7Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Let's get moving!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C8. A member names the Emperor's four bodyguards.
Event3C8Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Emperor has some\npowerful bodyguards."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "Sheex, Geshtar, Fanha,\nand Thanatos. They're\ncapable of anything!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03C9. A resident comments on the activity at the nearby ruins.
Event3C9Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "People are sure busy in\nthe ruins over there."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03CA. A child talks about playing war.
Event3CAScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "It's fun playing war."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03CB. A member warns that Imperial troops are searching for the Resistance.
Event3CBScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Emperor's using his\ntroops to find us."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03CC. A member says the Resistance base is well disguised.
Event3CCScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Resistance's base is\nwell disguised!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03CD. A member says they have heard Krissie crying at night.
Event3CDScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "I've heard Krissie crying\nat night..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03CE. Krissie says the Resistance will keep fighting until the Emperor makes peace and
; reassures the party about Phanna.
Event03CEKrissieExplainsResistanceAndPhanna:
  emit SomOpenDialogueWindow
  text SomDialogue, "KRISSIE:You had me worried!\n We'll keep going 'til the\n Emperor talks peace!"
  emit SomTestStoryRange, { selector = (RAM_PHANNA_RECOVERY_STAGE & $FF), inclusiveBounds = $3F }
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n And don't worry. Time will\n cure Phanna."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $03CF. Phanna's silent recovery dialogue.
Event03CFPhannaSilentRecovery:
  emit SomOpenDialogueWindow
  text SomDialogue, "PHANNA:..."
  %SomJumpEvent(($0500 | ((EventScriptPointersCA[$1FF].offset - EventScriptPointersCA[$100].offset) / 2)))
  emit SomEndEvent

; Event $03D0. A resident points toward a cave and warns that monsters guard the Palace of
; Darkness.
Event3D0Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Go down the mountain a bit,\nand you'll see a cave.\nMonsters are dwelling."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\nBut it's the Palace of\nDarkness!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D1. A resident warns that monsters patrol the peak and hopes Sage Joch is safe.
Event3D1Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Monsters patrol the path to\nthe peak.\nHope Sage Joch's okay!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D2. A resident welcomes the party to Mandala in the Lofty Mountains.
Event3D2Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Welcome to the Lofty\nMountains! This is Mandala."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D3. A resident says the ancient temple draws visitors from far away.
Event3D3Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "People from all over visit\nour ancient temple."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D4. A resident explains that Mana sustains the cosmos but is fading as people stop
; cherishing life.
Event3D4Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Mana sustains the cosmos..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "...but is not infinite..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "People no longer cherish\nlife..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "So Mana is fading away."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D5. A resident says the Mana Tree watches over the Pure Land.
Event3D5Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "The Mana Tree grows in\nthe Pure Land...\nIt is watching over us!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D6. A resident is less impressed when the party says they flew there.
; OpenDialogueWindow in an original bounded event record.
Event03D6ResidentReactsToFlyingParty:
  emit SomOpenDialogueWindow
  text SomDialogue, "I was impressed 'till you\nsaid you FLEW here."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D7. A resident welcomes the party to the town.
Event3D7Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Enjoy our lovely town!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D8. A resident says Joch and his disciple Jehk live on the peak.
Event3D8Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Joch and his desciple Jehk\nlive on the peak."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03D9. Watts comments on the long climb.
Event3D9Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "WATTS:Whew! That's some\n climb, huh!?"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  %SomJumpEvent($023E)
  emit SomEndEvent

; Event $03DA. Farewell dialogue wishing the party luck.
Event3DAScript:
  emit SomOpenDialogueWindow
  text SomDialogue, " Right. Good luck..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomTestStoryRange, { selector = $3F, inclusiveBounds = $44 }
  %SomJumpEvent($0000)
  %SomCallEvent($079C)
  emit SomIncrementStoryNibble, { selector = $3F }
  emit SomReloadMapPieces
  %SomCallEvent($079C)
  emit SomIncrementStoryNibble, { selector = $3F }
  emit SomReloadMapPieces
  %SomCallEvent($079C)
  emit SomIncrementStoryNibble, { selector = $3F }
  emit SomReloadMapPieces
  emit SomEndEvent

; Event $03DB. Jehk says the test has begun and the party must win to pass.
Event3DBObserved:
  emit SomTestStoryRange, { selector = $3F, inclusiveBounds = $6F }
  %SomJumpEvent($0000)
  %SomCallEvent($0480)
  emit SomQueueAudioRequest, { command = $02, id = $87, parameter2 = $0F, parameter3 = $88 }
  emit SomIncrementStoryNibble, { selector = $F8 }
  emit SomOpenDialogueWindow
  text SomDialogue, "JEHK:It begins. Win, and\n you pass the test..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $F8 }
  emit SomEndEvent

; Event $03DC. Joch and Jehk explain the courage trial and ask whether the party will attempt
; it.
Event3DCScript:
  emit SomOpenDialogueWindow
  text SomDialogue, "JOCH:ZXYNDRA, QU..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "JEHK:Master speaks in the\n old tongue!\n Allow me!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n You must undergo a test.\n Conquer the ones within,\n and you'll find...courage."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " Will you try?\n"
  emit SomSetDialogueSegmentControl, { flags = $03 }
  text SomDialogue, "("
  emit SomResetChoiceColumns
  emit SomAppendChoiceColumn, { column = $05 }
  text SomDialogue, "Yes"
  emit SomAppendChoiceColumn, { column = $0A }
  text SomDialogue, "No  )"
  emit SomDispatchDialogueChoice
  %SomJumpEvent($0000)
  %SomJumpEvent($03DA)
  %SomJumpEvent($0000)
  emit SomEndEvent

; Event $03DD. Jehk tells the party to leave, then changes his answer when they say Joch is in.
Event3DDJehkSageAdvice:
  emit SomHoldPartyControl
  emit SomGatherOtherPartyActors
  emit SomTestStoryRange, { selector = $95, inclusiveBounds = $00 }
  %SomJumpEvent($0021)
  emit SomTestStoryRange, { selector = $94, inclusiveBounds = $00 }
  %SomJumpEvent($0022)
  emit SomTestStoryRange, { selector = $96, inclusiveBounds = $00 }
  %SomJumpEvent($0023)
  emit SomTestStoryRange, { selector = $3C, inclusiveBounds = $05 }
  %SomJumpEvent($0020)
  emit SomTestStoryRange, { selector = $3F, inclusiveBounds = $14 }
  %SomJumpEvent($0024)
  emit SomTestStoryRange, { selector = $3F, inclusiveBounds = $6F }
  %SomJumpEvent($0026)
  emit SomOpenDialogueWindow
  text SomDialogue, "JEHK:Hey! Get out of here!\n"
  emit SomInsertPartyName, { partySlot = $00 }
  text SomDialogue, ":Not in, AGAIN?!"
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, "JEHK:His Sageness will\n see you."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomCloseDialogueWindow
  emit SomSetStoryVariable, { selector = $3F, value = $01 }
  emit SomRefreshRoomActors
  emit SomScreenEffect, { mode = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomJumpEvent($0024)
  emit SomEndEvent

; Event $03DE. Jehk warns that the party cannot escape its fears.
Event03DEJehkWarnsOfInescapableFears:
  emit SomMoveOrFaceActor, { actorSelector = $00, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $F8 }
  emit SomOpenDialogueWindow
  text SomDialogue, "JEHK:You can't escape your\n fears!"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  emit SomDecrementStoryNibble, { selector = $F8 }
  emit SomPlayActorAction, { actorSelector = $00, action = $8C }
  emit SomWaitForActorActions
  emit SomEndEvent

; Event $03DF. Jump to event $04E5.
Event03DFJumpTo04E5:
  %SomJumpEvent(($0400 | ((EventScriptPointersCA[$0E5].offset - EventScriptPointersCA[$000].offset) / 2)))
  emit SomEndEvent

; Event $03E0. Jump to event $0705.
Event3E0Script:
  %SomJumpEvent($0705)
  emit SomEndEvent

; Event $03E1. Jump to event $0705.
Event3E1Script:
  %SomJumpEvent($0705)
  emit SomEndEvent

; Event $03E2. A girl asks whether the party came to meditate.
Event3E2Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "GIRL:Hi! Have you come to\n meditate?"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E3. Meditation chant.
Event3E3Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Oouum...oouum..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E4. A resident explains that the temple's orbs preserve data from the Mana Fortress
; war.
Event3E4Script:
  emit SomOpenDialogueWindow
  text SomDialogue, " This temple dates from the\n Mana Fortress war..."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " The orbs inside store\n data from that period."
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  emit SomClearDialogueWindow
  text SomDialogue, " The ancients called them,\n um, “Veedios,” I think."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E5. A resident says Sage Joch lives high on the mountain.
Event3E5Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "The sage Joch lives high\natop the mountain."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E6. A resident describes the test Sage Joch requires before meeting visitors.
Event3E6Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Sage Joch will not see you\nunless you show him your\nwill to overcome yourself."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E7. A resident asks to be left alone while thinking.
Event3E7Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "Don't bug me while I'm\nthinking!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E8. A resident mentions the girl who brings flowers.
Event3E8Script:
  emit SomOpenDialogueWindow
  text SomDialogue, "That girl always brings\nflowers!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03E9. A damaged broadcast reports Lorima's missile attack on the Empire.
; CallEvent in an original bounded event record.
Event03E9LorimaMissileAttackBroadcast:
  %SomCallEvent($03F0)
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " ...evening news. At dawn\n Lorima launched missiles\n at the Empire..."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n ...which had threatened to\n take Lorima's capital by\n nightfall."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
; CallEvent in an original bounded event record.
  %SomCallEvent($079F)
  text SomDialogue, " ...Gzzz..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03EA. Recorded song fragment and static.
; CallEvent in an original bounded event record.
Event03EARecordedSongAndStatic:
  %SomCallEvent($03F0)
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
; CallEvent in an original bounded event record.
  %SomCallEvent($0795)
  text SomDialogue, " Oh, my heart brea-ks when\n she's not a-round,\n"
; CallEvent in an original bounded event record.
  %SomCallEvent($0795)
  text SomDialogue, " And I mi-ss her..."
; CallEvent in an original bounded event record.
  %SomCallEvent($0795)
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
; CallEvent in an original bounded event record.
  %SomCallEvent($079F)
  text SomDialogue, " ...Gzzz..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03EB. Recorded static followed by a report that the device is broken.
; CallEvent in an original bounded event record.
Event03EBBrokenDeviceStatic:
  %SomCallEvent($03F0)
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
; QueueAudioRequest in an original bounded event record.
  emit SomQueueAudioRequest, { command = $02, id = $A4, parameter2 = $00, parameter3 = $88 }
  text SomDialogue, " Gzz...zegazega..."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " This one's broken!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03EC. The party reacts to the device exploding.
; CallEvent in an original bounded event record.
Event03ECPartyReactsToDeviceExplosion:
  %SomCallEvent($03F0)
; CloseDialogueWindow in an original bounded event record.
  emit SomCloseDialogueWindow
; ScreenEffect in an original bounded event record.
  emit SomScreenEffect, { mode = $00 }
; CallEvent in an original bounded event record.
  %SomCallEvent($0784)
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $01 }
; ScreenEffect in an original bounded event record.
  emit SomScreenEffect, { mode = $01 }
; OpenDialogueWindow in an original bounded event record.
  emit SomOpenDialogueWindow
  text SomDialogue, " Whoa! Exploded!"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03ED. A damaged broadcast carries an argument over whether Mana can be exhausted.
; CallEvent in an original bounded event record.
Event03EDBroadcastDebatesManaExhaustion:
  %SomCallEvent($03F0)
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " We must restrict the use\n of Mana energy!\n What utter nonsense!"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n We're using it up!\n Ha! You can't USE up Mana!\n Argh! You don't understand!"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; CallEvent in an original bounded event record.
  %SomCallEvent($079F)
  text SomDialogue, " ...Gzzz..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03EE. A damaged quiz show answers a question about Abraham Lincoln and names a new
; champion.
; CallEvent in an original bounded event record.
Event03EELincolnQuizShowBroadcast:
  %SomCallEvent($03F0)
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " ...Who was Abe Lincoln?\n Correct! That makes you our new champion..!"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n"
; CallEvent in an original bounded event record.
  %SomCallEvent($079F)
  text SomDialogue, " Gzzz...zzz"
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03EF. A broadcast reports that the Mana Beast struck the Fortress, then cuts off as it
; approaches.
; CallEvent in an original bounded event record.
Event03EFManaBeastAttacksFortressBroadcast:
  %SomCallEvent($03F0)
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
  text SomDialogue, " THERE! You can see the Mana Beast! Just moments ago it\n hit the Fortress..."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
  text SomDialogue, "\n Oh! It's coming this way!\n We're going off the..."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; ClearDialogueWindow in an original bounded event record.
  emit SomClearDialogueWindow
; CallEvent in an original bounded event record.
  %SomCallEvent($079F)
  text SomDialogue, " Zazaza...Gzzz..."
  %SomJumpEvent($05FF)
  emit SomEndEvent

; Event $03F0. Recorded static and beep message.
; OpenDialogueWindow in an original bounded event record.
Event03F0RecordedStaticAndBeeps:
  emit SomOpenDialogueWindow
  text SomDialogue, "\n"
; QueueAudioRequest in an original bounded event record.
  emit SomQueueAudioRequest, { command = $02, id = $D5, parameter2 = $00, parameter3 = $88 }
  text SomDialogue, "...Gzzzaza..."
; QueueAudioRequest in an original bounded event record.
  emit SomQueueAudioRequest, { command = $02, id = $B3, parameter2 = $0F, parameter3 = $88 }
  text SomDialogue, "zzzz..."
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
; QueueAudioRequest in an original bounded event record.
  emit SomQueueAudioRequest, { command = $02, id = $17, parameter2 = $00, parameter3 = $88 }
  text SomDialogue, " Beeeep!"
; WaitForInputOrTimer in an original bounded event record.
  emit SomWaitForInputOrTimer, { timerOrInput = $00 }
; ReturnFromCall in an original bounded event record.
  emit SomReturnFromCall
; EndEvent in an original bounded event record.
  emit SomEndEvent

; Event $03F1 ends immediately.
Event03F1End:
  emit SomEndEvent

; Event $03F2 ends immediately.
Event03F2End:
  emit SomEndEvent

; Event $03F3 ends immediately.
Event03F3End:
  emit SomEndEvent

; Event $03F4 ends immediately.
Event03F4End:
  emit SomEndEvent

; Event $03F5 ends immediately.
Event03F5End:
  emit SomEndEvent

; Event $03F6 ends immediately.
Event03F6End:
  emit SomEndEvent

; Event $03F7 ends immediately.
Event03F7End:
  emit SomEndEvent

; Event $03F8 ends immediately.
Event03F8End:
  emit SomEndEvent

; Event $03F9 ends immediately.
Event03F9End:
  emit SomEndEvent

; Event $03FA ends immediately.
Event03FAEnd:
  emit SomEndEvent

; Event $03FB ends immediately.
Event03FBEnd:
  emit SomEndEvent

; Event $03FC ends immediately.
Event03FCEnd:
  emit SomEndEvent

; Event $03FD ends immediately.
Event03FDEnd:
  emit SomEndEvent

; Event $03FE ends immediately.
Event03FEEnd:
  emit SomEndEvent

; Event $03FF. Transfer to the original finale credits event $04FD.
Event03FFTransferToFinaleCredits:
  %SomJumpEvent(($0400 | ((EventScriptPointersCA[$0FD].offset - EventScriptPointersCA[$000].offset) / 2)))
; Archived Japanese ending. The farewell here uses the Japanese glyph pages. Event $04FD owns
; the active English finale and credits.
  emit SomEndEvent
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $48 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C4 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $84 }
  emit SomWaitForActorActions
  emit SomOpenDialogueWindow
  text SomJapanese, "『！"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomInsertPartyName, { partySlot = $02 }
  text SomJapanese, "！"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  text SomJapanese, "\n"
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $88 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  text SomJapanese, " ‥‥もう、消えてしまったのか！"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomJapanese, " まだ、さよならもいってないよ‥"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $04 }
  emit SomWaitForActorActions
  emit SomInsertPartyName, { partySlot = $01 }
  text SomJapanese, "『‥‥チビちゃん‥"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomCloseDialogueWindow
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  emit SomEndCreditsScroll
  emit SomOpenDialogueWindow
  text SomJapanese, "『"
  emit SomInsertPartyName, { partySlot = $02 }
  text SomJapanese, "‥‥"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  text SomJapanese, "\n おまえのことは、いつまでも\n わすれないよ！"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  text SomJapanese, "ぜったいに！"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomClearDialogueWindow
  %SomCallEvent((EventScriptPointersC9[$059].offset - EventScriptPointersC9[$000].offset) / 2)
  text SomJapanese, "『‥‥ウン、私も！"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomClearDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $40 }
  emit SomWaitForActorActions
  text SomJapanese, "『‥‥"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  text SomJapanese, "それに、ディラックも‥‥"
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  text SomJapanese, "\n 私たち、かれらにまけないように"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  text SomJapanese, " がんばって生きていかなきゃね！"
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomCloseDialogueWindow
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomCallEvent((EventScriptPointersC9[$056].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  %SomCallEvent((EventScriptPointersC9[$052].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomOpenDialogueWindow
  text SomJapanese, "『神獣のはへんが\n ゆきに変わっていく‥‥"
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomCloseDialogueWindow
  emit SomPlayActorAction, { actorSelector = $01, action = $B2 }
  emit SomPlayActorAction, { actorSelector = $02, action = $B2 }
  emit SomWaitForActorActions
  emit SomIncrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomIncrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $06 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomBeginCreditsScroll
  text SomCredits, "SEIKENDENSETSU PROJECT"
  emit SomEndCreditsScroll
  emit SomSetStoryVariable, { selector = $F7, value = $0B }
  %SomCallEvent((EventScriptPointersC9[$054].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomLoopActorAction, { actorSelector = $01, action = $89 }
  emit SomLoopActorAction, { actorSelector = $02, action = $89 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "EXECTIVE PRODUCER\n  TETSUO MIZUNO"
  emit SomEndCreditsScroll
  emit SomSetStoryVariable, { selector = $F7, value = $0F }
  emit SomLoopActorAction, { actorSelector = $01, action = $8A }
  emit SomLoopActorAction, { actorSelector = $02, action = $8A }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $E8 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $58 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $7F }
  emit SomWaitForActorActions
  %SomCallEvent((EventScriptPointersC9[$054].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomLoopActorAction, { actorSelector = $01, action = $8A }
  emit SomLoopActorAction, { actorSelector = $02, action = $8A }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent((EventScriptPointersC9[$054].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $44 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $58 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "PRODUCER\n CONCEPT AND SYSTEM DESIGN\n SCENARIO MESSAGE DATA\n  HIROMICHI TANAKA"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $E9 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3F }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $28 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $28 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $C8 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $48 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomBeginCreditsScroll
  text SomCredits, "DIRECTOR\n GAME DESIGN IN CHIEF\n ANIMATION AND MONSTER DESIGN\n  KOICHI ISHII"
  emit SomEndCreditsScroll
  %SomCallEvent((EventScriptPointersC9[$056].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  emit SomScreenTint, { mode = $06, targetRgbFlags = $FFFF }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$33E].offset - EventScriptPointersCA[$300].offset) / 2)))
  %SomCallEvent((EventScriptPointersC9[$053].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomLoopActorAction, { actorSelector = $01, action = $89 }
  emit SomLoopActorAction, { actorSelector = $02, action = $89 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$332].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomTogglePartyVisibility, { opcode = $04 }
  emit SomIncrementStoryNibble, { selector = $01 }
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $EE }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $01, action = $8B }
  emit SomLoopActorAction, { actorSelector = $02, action = $8B }
  emit SomLoopActorAction, { actorSelector = $05, action = $81 }
  emit SomLoopActorAction, { actorSelector = $06, action = $81 }
  emit SomLoopActorAction, { actorSelector = $07, action = $81 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "GAME DESIGNERS"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $6F }
  emit SomLoopActorAction, { actorSelector = $01, action = $8B }
  emit SomLoopActorAction, { actorSelector = $02, action = $8B }
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "BATTLE SYSTEM DESIGN\nMONSTER LOGICS\n  GORO OHASHI\n\n\nMAP DATA SYSTEM DESIGN AND DATA\n  YASUSHI MATSUMURA\n\n\nMAP DATA\n  TOSHIYUKI INOUE"
  emit SomEndCreditsScroll
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $E7 }
  emit SomTogglePartyVisibility, { opcode = $05 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $50 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $C0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $80 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $BF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $10 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomBeginCreditsScroll
  text SomCredits, "PROGRAMMERS"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $E6 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $08 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $01, action = $89 }
  emit SomLoopActorAction, { actorSelector = $02, action = $89 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $18 }
  %SomCallEvent((EventScriptPointersC9[$052].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $08, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "MAIN PROGRAM\n  NASIR GEBELLI\n\nMONSTER CONTROL PROGRAM\n  SATORU YOSHIEDA\n\nBOSS MONSTER PROGRAM\n  TAKU MURATA\n\nMESSAGE PROGRAM\n  MASAAKI SAITO\n\nRING MENU PROGRAM\n  RYO MUTO\n\nCALICULATION PROGRAM\n  YOSHIYUKI MIYAGAWA\n\nSOUND PROGRAM\n  MINORU AKAO\n\nDEMO PROGRAM\n  FUMIAKI FUKAYA"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $19, exitIdLow = $59 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "GRAPHIC DESIGNERS"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $EF }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomLoopActorAction, { actorSelector = $05, action = $81 }
  emit SomLoopActorAction, { actorSelector = $06, action = $81 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "MAP GRAPHIC DESIGN IN CHIEF\n  YASUHIKO KAMATA\n\nMAP GRAPHIC DESIGN\n  TETSUYA TAKAHASHI\n\nWORLD MAP GRAPHIC DESIGN\n  AKIRA UEDA\n\nMAP GRAPHIC DESIGN\n  MANABU DAISHIMA\n\nMAP GRAPHIC DESIGN\n  MISAKO TSUTSUI\n\nMAP DESIGN\n  HIDETOSHI KEZUKA"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $18, exitIdLow = $44 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $5C }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $8C }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $5C }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $7F }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C4 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $78 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "CHARACTER DESIGNERS"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $F0 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent((EventScriptPointersC9[$056].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $04, action = $81 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "PLAYER CHARACTER DESIGN\n  SHINICHI KAMEOKA\n\nMONSTER CHARACTER DESIGN\n  HIROYUKI NARUSHIMA\n\nCHARACTER DESIGN\n  SHINICHIRO OKANIWA\n\nMAGIC ANIMATION\n  SHINTAROU TAKAI\n\nMONSTER ANIMATION\n  NORIKO SASAKI"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $1B, exitIdLow = $F1 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $88 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $B8 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $B8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $B8 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $B8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $70 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $78 }
  emit SomWaitForActorActions
  %SomCallEvent((EventScriptPointersC9[$055].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomBeginCreditsScroll
  text SomCredits, "SOUND DESIGNERS"
  emit SomEndCreditsScroll
  emit SomBeginCreditsScroll
  text SomCredits, "MUSIC COMPOSER\n  HIROKI KIKUTA\n\n\nSOUND EFFECT DISIGNERS\n  YASUNORI MITSUDA\n  KENJI ITO"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $18, exitIdLow = $43 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $09 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $11 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $BC }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $BC }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $BC }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $BC }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $B8 }
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $B8 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $C8 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "ENGLISH SUPPORT\n  KAORU MORIYAMA\n\nMAIN VISUAL ART WORK\n  HIROO ISONO\n\nNETWORK MANAGEMENT \n  KEITAROU ADACHI"
  emit SomEndCreditsScroll
  emit SomMoveOrFaceActor, { actorSelector = $02, directionAndDuration = $40 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "PUBLICITY\n  YUSUKE HIRATA\n  TADASHI NOMURA\n  NORIKO WATANABE\n\nSALES\n  HIROSHI KOBAYASHI\n  JUN SAITO\n  KIYOMI TANIKAWA\n"
  emit SomEndCreditsScroll
  %SomCallEvent((EventScriptPointersC9[$05C].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $10 }
  %SomCallEvent((EventScriptPointersC9[$059].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomWaitForInputOrTimer, { timerOrInput = $20 }
  emit SomDeactivateActor, { selector = $01 }
  emit SomIncrementStoryNibble, { selector = $68 }
  emit SomRefreshRoomActors
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomLoopActorAction, { actorSelector = $01, action = $89 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomChangeRoom, { opcode = $18, exitIdLow = $42 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $34 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "DEBUG SUPPORT\n  TSUKASA FUJITA\n\n\nTEST PLAYERS\n\nTOSHIAKI SUZUKI\nMAKOTO SHIMAMOTO\nTAKEO OHIN\nKONOMI ISHIZUKA\nHIROYUKI IKEDA\nATSUHITO SAKODA\nYUKIO MITSUHASHI\nTOMOHIRO KONDO\nHISASHI KASUGA\nEIICHI IWABUCHI\nTOSHIHIKO SUZUKI\nMASATO OIKAWA\nTAKAYUKI TUYUZAKI\nMASAAKI YANO\nKENICHI SHINODA\nEIJI SHIMAMURA\n"
  emit SomEndCreditsScroll
  emit SomChangeRoom, { opcode = $18, exitIdLow = $41 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $BF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $88 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $D0 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $D0 }
  emit SomWaitForActorActions
  emit SomBeginCreditsScroll
  text SomCredits, "SPECIAL THANKS TO\n  ALL SQUARE STAFFS\n  AND MANY TEST PLAYERS"
  emit SomEndCreditsScroll
  %SomCallEvent((EventScriptPointersC9[$058].offset - EventScriptPointersC9[$000].offset) / 2)
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$348].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $0C }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $0A }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $08 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $06 }
  emit SomWaitForInputOrTimer, { timerOrInput = $08 }
  emit SomSetStoryVariable, { selector = $F7, value = $04 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $00 }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $09 }
  emit SomDecrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $0A }
  emit SomDecrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $0B }
  emit SomDecrementStoryNibble, { selector = $F7 }
  emit SomWaitForInputOrTimer, { timerOrInput = $0C }
  emit SomSetStoryVariable, { selector = $F7, value = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $04, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $05, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $06, directionAndDuration = $00 }
  emit SomMoveOrFaceActor, { actorSelector = $07, directionAndDuration = $00 }
  emit SomWaitForActorActions
  %SomCallEvent(($0700 | ((EventScriptPointersCA[$33A].offset - EventScriptPointersCA[$300].offset) / 2)))
  emit SomChangeRoom, { opcode = $18, exitIdLow = $40 }
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $BF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $BF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $90 }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $C0 }
  emit SomWaitForActorActions
  emit SomScreenTint, { mode = $06, targetRgbFlags = $3FFF }
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomIncrementStoryNibble, { selector = $68 }
  emit SomRefreshRoomActors
  emit SomScreenEffect, { mode = $07 }
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomScreenTint, { mode = $06, targetRgbFlags = $3FFF }
  emit SomWaitForInputOrTimer, { timerOrInput = $30 }
  emit SomTogglePartyVisibility, { opcode = $04 }
  emit SomChangeRoom, { opcode = $1A, exitIdLow = $6C }
  emit SomPlayActorAction, { actorSelector = $04, action = $AF }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomMoveOrFaceActor, { actorSelector = $01, directionAndDuration = $3F }
  emit SomWaitForActorActions
  emit SomWaitForInputOrTimer, { timerOrInput = $40 }
  emit SomPlayActorAction, { actorSelector = $04, action = $96 }
  emit SomWaitForActorActions
  emit SomScreenTint, { mode = $06, targetRgbFlags = $FFFF }
  emit SomWaitForInputOrTimer, { timerOrInput = $40 }
  %SomJumpEvent((EventScriptPointersC9[$047].offset - EventScriptPointersC9[$000].offset) / 2)
  emit SomEndEvent
  text SomJapanese, "  "
  emit SomWaitForInputOrTimer, { timerOrInput = $FF }

; Historical binding names used to verify the native event span during regeneration.
Event22Script = Event0022JochGoldIsleDirections
EventGlyphsC91176 = Event062NekoServiceOfferText
EventGlyphsC911A0 = Event062NekoStayChoiceText
EventGlyphsC911A6 = Event062NekoShopChoiceText
EventGlyphsC911F3 = Event064NekoInnPricePromptText
EventGlyphsC9121D = Event064NekoInnChoicePrefixControl
EventGlyphsC91221 = Event064NekoInnYesChoiceText
EventGlyphsC91226 = Event064NekoInnNoChoiceText
EventGlyphsC91236 = Event065NekoShopOfferText
EventGlyphsC91263 = Event065NekoBuyChoiceText
EventGlyphsC91268 = Event065NekoSellChoiceText
EventGlyphsC91B42 = Event0CFCannonTravelPricePromptText
EventGlyphsC91B60 = Event0CFCannonTravelPotosChoiceText
EventGlyphsC91B67 = Event0CFCannonTravelGaiaChoiceText
EventGlyphsC921A9 = Event0EFCannonPotosDepartureText
EventGlyphsC921D7 = Event0F0CannonGaiaDepartureText
EventGlyphsC92326 = Event0F8CannonFareShortfallText
EventGlyphsC946BE = Event148PandoraHouseUpstairsDirectionsText
EventGlyphsC946F0 = Event149ElmanGreetingSpeakerText
EventGlyphsC946F8 = Event149ElmanGreetingPauseText
EventGlyphsC946FF = Event14AGirlDyluckExpeditionNewsText
EventGlyphsC94756 = Event14BGirlLeavesToFindDyluckText
EventGlyphsC947A1 = Event14CPandoraHouseMarriageArrangementText
EventGlyphsC947F4 = Event14DPandoraHouseMarriageReturnQuestionText
EventGlyphsC94B2E = Event15AElmanReturnSpeakerText
EventGlyphsC94B36 = Event15AElmanWelcomesGirlBackText
EventGlyphsC94B4A = Event15AGirlRefusesToReturnWithoutDyluckText
EventGlyphsC94B7E = Event15CPandoraHouseElmanWorryText
Event16DThanatosTrapAndWallFace = Event16DThanatosTrapAndWallFaceDialogue
Event16EThanatosAftermathAndBorderlessFarewell = Event016EThanatosAftermathDialogue
Event173JemaAftermathAndTeleport = Event0173JemaAftermathDialogue
EventGlyphsC996CC = Event220KippoVillageGreetingText
Event25DScript = Event025DCastleGuardRequiresKingsPermission
Event25EScript = Event025ECastleGuardGrantsPassage
Event263WhiteDragonRumor = Event0263WhiteDragonRumorDialogue
Event264ManaBeastLegend = Event0264ManaBeastLegendDialogue
DesertEvent28DObserved = DesertEvent28DWheresTheFireDialogue
DesertEvent29AObserved = DesertEvent29ACommanderMorieOrdersDialogue
Event2B1Script = Event02B1KingAmarReportsWaterStillMissing
Event2FCScript = Event02FCUnfinishedDiaryDialogue
Event327Script = Event0327InnPriceHundredFiftyGp
Event3D6Script = Event03D6ResidentReactsToFlyingParty
Event3E9MandalaOrbNews = Event03E9LorimaMissileAttackBroadcast
Event3EAMandalaOrbSong = Event03EARecordedSongAndStatic
Event3EBScript = Event03EBBrokenDeviceStatic
Event3ECScript = Event03ECPartyReactsToDeviceExplosion
Event3EDScript = Event03EDBroadcastDebatesManaExhaustion
Event3EEScript = Event03EELincolnQuizShowBroadcast
Event3EFScript = Event03EFManaBeastAttacksFortressBroadcast
Event3F0Script = Event03F0RecordedStaticAndBeeps
