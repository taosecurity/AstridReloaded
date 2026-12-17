ScriptName AstridPrisonerInfoScript Extends TopicInfo Const
{Astrid Reloaded 0.9.15: on two lines of the prisoner talk. Step 1 (the player's opening line, when it starts)
totals the brig so the choices show current numbers; step 2 (her sale lines, when they end) sells the prisoners.
The work is done by AstridPrisonerScript on ASTR_PrisonerQuest.}

AstridPrisonerScript Property ASTR_PrisonerQuest Auto Const Mandatory
Int Property Step Auto Const Mandatory
{1 = total the brig when the line starts; 2 = sell the prisoners when the line ends.}

Event OnBegin(ObjectReference akSpeakerRef, Bool abHasBeenSaid)
  If Step == 1
    ASTR_PrisonerQuest.Refresh()
  EndIf
EndEvent

Event OnEnd(ObjectReference akSpeakerRef, Bool abHasBeenSaid)
  If Step == 2
    ASTR_PrisonerQuest.Sell()
  EndIf
EndEvent
