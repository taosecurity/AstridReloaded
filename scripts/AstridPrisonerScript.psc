ScriptName AstridPrisonerScript Extends Quest
{Astrid Reloaded 0.9.15: Astrid buys the prisoners in your brig. The brig, the prisoners' values and the sale all
belong to Useful Brigs (Korodic, Nexus 8139); this script only asks it. Useful Brigs is found at run time (no master),
the way Useful Brigs finds Non-Lethal Framework: Game.IsPluginInstalled, then Game.GetFormFromFile, CastAs and
CallFunction. Without it, ASTR_UBInstalled stays 0 and her talk option stays hidden.
She pays the higher of the Crimson Fleet and Red Mile totals (user's decision, 2026-12-05). Useful Brigs' own
SellAllPrisoners(<buyer's global>) pays that total, empties the brig and ends the conversation.
Logs to the Papyrus log only, with the prefix "AstridCrew: prisoners:" (no debug switch: the user's exception for
this plugin, 2026-11-27, extended to this script on 2026-12-05).}

GlobalVariable Property ASTR_UBInstalled Auto Const Mandatory
{1 while Useful Brigs is installed and its quest and globals were found; her talk option checks it.}
GlobalVariable Property ASTR_BrigCount Auto Const Mandatory
{The number of prisoners in the brig, for the player line's text and its conditions.}
GlobalVariable Property ASTR_BrigPay Auto Const Mandatory
{What she pays: the higher of Useful Brigs' Crimson Fleet and Red Mile totals.}

; Useful Brigs' records (Useful Brigs.esm, checked 2026-12-05 with sf-mod-check 0.29.0).
Int Property UBQuestID = 0x000807 Auto Const          ; UB_QUST_PrisonerManager, script UB_Script_BrigManager
Int Property UBCountID = 0x000808 Auto Const          ; UB_GLOB_PrisonerCountTotal
Int Property UBCrimsonFleetID = 0x00080F Auto Const   ; UB_GLOB_SellPrisonerRewardCFTotal
Int Property UBRedMileID = 0x000860 Auto Const        ; UB_GLOB_SellPrisonerRewardRMTotal

String LogPrefix = "AstridCrew: prisoners: " Const

ScriptObject Manager
GlobalVariable UBCount
GlobalVariable UBCrimsonFleet
GlobalVariable UBRedMile

Event OnQuestInit()
  RegisterForRemoteEvent(Game.GetPlayer(), "OnPlayerLoadGame")
  FindUsefulBrigs()
EndEvent

Event Actor.OnPlayerLoadGame(Actor akSender)
  FindUsefulBrigs()
EndEvent

; Finds Useful Brigs and sets ASTR_UBInstalled. Only "Useful Brigs.esm" is used: its FormIDs were checked; those of
; "Useful Brigs - Free.esm" weren't (it isn't on the build PC), so that plugin is only reported.
Function FindUsefulBrigs()
  Manager = None
  UBCount = None
  UBCrimsonFleet = None
  UBRedMile = None
  String plugin = "Useful Brigs.esm"
  If !Game.IsPluginInstalled(plugin)
    ASTR_UBInstalled.SetValue(0)
    If Game.IsPluginInstalled("Useful Brigs - Free.esm")
      Debug.Trace(LogPrefix + "WARNING: Useful Brigs - Free.esm is installed, but only Useful Brigs.esm is supported; the option stays hidden", 1)
    Else
      Debug.Trace(LogPrefix + "Useful Brigs not installed; the option stays hidden")
    EndIf
    Return
  EndIf
  Quest ubQuest = Game.GetFormFromFile(UBQuestID, plugin) as Quest
  If ubQuest
    Manager = ubQuest.CastAs("UB_Script_BrigManager")
  EndIf
  UBCount = Game.GetFormFromFile(UBCountID, plugin) as GlobalVariable
  UBCrimsonFleet = Game.GetFormFromFile(UBCrimsonFleetID, plugin) as GlobalVariable
  UBRedMile = Game.GetFormFromFile(UBRedMileID, plugin) as GlobalVariable
  If !Manager || !UBCount || !UBCrimsonFleet || !UBRedMile
    ASTR_UBInstalled.SetValue(0)
    Debug.Trace(LogPrefix + "WARNING: Useful Brigs' quest not found in " + plugin + " (quest " + ubQuest + ", manager " + Manager + ", count " + UBCount + ", Crimson Fleet " + UBCrimsonFleet + ", Red Mile " + UBRedMile + "); the option stays hidden", 1)
    Manager = None
    Return
  EndIf
  ASTR_UBInstalled.SetValue(1)
  Debug.Trace(LogPrefix + "Useful Brigs found (" + plugin + ")")
EndFunction

; Asks Useful Brigs to total the brig again, then copies the count and her price into our globals.
; The player's opening line runs this when it starts, so the numbers are current before the choices appear, even
; when her reply is skipped.
Function Refresh()
  If !Manager
    FindUsefulBrigs()
  EndIf
  If !Manager
    SetShown(0, 0)
    Return
  EndIf
  Manager.CallFunction("CalcPrisonerValues", new Var[0])
  Int count = UBCount.GetValueInt()
  Int crimsonFleet = UBCrimsonFleet.GetValueInt()
  Int redMile = UBRedMile.GetValueInt()
  SetShown(count, Math.Max(crimsonFleet, redMile) as Int)
  Debug.Trace(LogPrefix + Prisoners(count) + " in the brig; Crimson Fleet " + crimsonFleet + ", Red Mile " + redMile + "; she offers " + ASTR_BrigPay.GetValueInt() + " (" + BuyerName(crimsonFleet, redMile) + ")")
EndFunction

; 0.9.16: sets the count and her price, and refreshes this quest's copies of them. The choice text
; (<Global=ASTR_BrigCount>, <Global=ASTR_BrigPay>) reads those copies, not the globals, so without the update
; it kept showing 0 (test astr-0.9.15, 2026-12-05).
Function SetShown(Int aiCount, Int aiPay)
  ASTR_BrigCount.SetValue(aiCount)
  ASTR_BrigPay.SetValue(aiPay)
  Bool countOK = UpdateCurrentInstanceGlobal(ASTR_BrigCount)
  Bool payOK = UpdateCurrentInstanceGlobal(ASTR_BrigPay)
  If !countOK || !payOK
    Debug.Trace(LogPrefix + "WARNING: the choice text wasn't updated (count " + countOK + ", price " + payOK + "); ASTR_PrisonerQuest's text-display globals may be missing", 1)
  EndIf
EndFunction

; Her sale line runs this when it ends: Useful Brigs sells every prisoner at the higher buyer's price.
Function Sell()
  Refresh()
  If !Manager
    Debug.Trace(LogPrefix + "WARNING: sale skipped, Useful Brigs isn't available", 1)
    Return
  EndIf
  Int count = ASTR_BrigCount.GetValueInt()
  If count <= 0
    Debug.Trace(LogPrefix + "sale skipped, the brig is empty")
    Return
  EndIf
  Int crimsonFleet = UBCrimsonFleet.GetValueInt()
  Int redMile = UBRedMile.GetValueInt()
  GlobalVariable buyer = UBRedMile
  If crimsonFleet > redMile
    buyer = UBCrimsonFleet
  EndIf
  Actor player = Game.GetPlayer()
  MiscObject credits = Game.GetCredits()
  Int before = player.GetItemCount(credits)
  Var[] params = new Var[1]
  params[0] = buyer
  Manager.CallFunction("SellAllPrisoners", params)
  Int paid = player.GetItemCount(credits) - before
  Int left = UBCount.GetValueInt()
  ; Success is an empty brig: a sale can pay 0 when Useful Brigs' payout multipliers are set to 0.
  If left > 0
    Debug.Trace(LogPrefix + "WARNING: the sale didn't empty the brig: " + left + " of " + Prisoners(count) + " still there, " + paid + " credits paid; Useful Brigs may have been busy with another sale", 1)
  Else
    Debug.Trace(LogPrefix + "sold " + Prisoners(count) + " for " + paid + " credits through Useful Brigs (" + BuyerName(crimsonFleet, redMile) + " price); " + left + " left in the brig")
  EndIf
  Refresh()
EndFunction

String Function Prisoners(Int aiCount)
  If aiCount == 1
    Return "1 prisoner"
  EndIf
  Return aiCount + " prisoners"
EndFunction

String Function BuyerName(Int aiCrimsonFleet, Int aiRedMile)
  If aiCrimsonFleet > aiRedMile
    Return "Crimson Fleet"
  EndIf
  Return "Red Mile"
EndFunction
