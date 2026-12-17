ScriptName Fragments:Scenes:SF_CREW_EliteCrew_Astrid_Di_0200088F Extends Scene Const Hidden
{Astrid Reloaded: end of the dismiss scene (00088F, "You can stop following me; stay with the ship.").
The original fragment only called DismissSceneEnded(), which in the vanilla game clears her only when she
holds the elite-crew follower slot. Mods that allow several followers can make her a follower without that
slot, so the line did nothing (test 20261030b). She stays hired crew either way.
0.9.7: always run the normal dismiss first. Gang's All Here's version of it also works outside the slot and
clears its commenter roles (so other companions keep commenting). Only if she is still a follower afterwards
(vanilla game, or another multi-follower mod) is she removed from the follower role directly.}

Function Fragment_Phase_02_End()
	crew_EliteCrewQuestScript kmyQuest = GetOwningQuest() as crew_EliteCrewQuestScript
	Actor astrid = kmyQuest.CrewMemberRef
	kmyQuest.DismissSceneEnded()
	If kmyQuest.SQ_Followers.IsRoleActive(astrid)
		kmyQuest.SQ_Followers.SetRoleInactive(astrid)
		Debug.Trace("AstridCrew: dismissed " + astrid + " as a follower (normal dismiss left her following)")
	Else
		Debug.Trace("AstridCrew: dismissed " + astrid + " through the normal crew dismiss")
	EndIf
EndFunction
