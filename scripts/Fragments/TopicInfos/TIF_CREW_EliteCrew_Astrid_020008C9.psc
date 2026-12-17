ScriptName Fragments:TopicInfos:TIF_CREW_EliteCrew_Astrid_020008C9 Extends TopicInfo Const Hidden
{Astrid Reloaded: her reply to "[Pay ... credits]" in the hire menu. The original only called Recruited(),
so the credit offer cost nothing (test 20261030c). Since 0.9.10 hiring costs 18,000 credits (the top of the
vanilla elite crew range), or 9,000 after the player wins the hiring persuasion (stage 700). A player with the
Taskmaster trait pays double, as vanilla crew charge them. The INFO conditions make sure the player can pay.
The vanilla charge in Recruited() is set to zero first, so the price is taken once, whatever order her quest's
start scripts ran in.}

Function Fragment_End(ObjectReference akSpeakerRef)
	crew_EliteCrewQuestScript kmyQuest = GetOwningQuest() as crew_EliteCrewQuestScript
	Actor player = Game.GetPlayer()
	Int cost = 18000
	If kmyQuest.GetStageDone(700)
		cost = 9000
	EndIf
	Bool taskmaster = player.HasPerk(kmyQuest.TRAIT_Taskmaster)
	If taskmaster
		cost = cost * 2
	EndIf
	player.RemoveItem(Game.GetCredits(), cost)
	Debug.Trace("AstridCrew: hired for " + cost + " credits (Taskmaster " + taskmaster + ")")
	kmyQuest.SetCostMultAndUpdateCost(0.0)
	kmyQuest.Recruited()
EndFunction
