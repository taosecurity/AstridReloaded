ScriptName Fragments:TopicInfos:TIF_CREW_EliteCrew_Astrid_Favor Extends TopicInfo Hidden Const
{Astrid Reloaded: the player asks Astrid "Anything find its way into your hands?" when she has no gift waiting
(scene CREW_EliteCrew_Astrid_TopLevel_Favor 000D19; INFOs 000D17 "If you insist." and 000D18 "If it must be done.").
Sets the vanilla crew give-item flag; the scene then plays her gift line and gives her normal gift list (not stolen).
The option only shows when she has no gift waiting and the vanilla gift cooldown has passed (scene conditions).}

Function Fragment_Begin(ObjectReference akSpeakerRef)
	COM_CREW_GiveItemActorScript astrid = akSpeakerRef as COM_CREW_GiveItemActorScript
	If astrid
		astrid.SetValue(astrid.COM_CREW_GiveItem_HasItems, 1)
		Debug.Trace("AstridCrew: favor asked; gift flag set on " + akSpeakerRef)
	Else
		Debug.Trace("AstridCrew: favor asked, but " + akSpeakerRef + " has no COM_CREW_GiveItemActorScript")
	EndIf
EndFunction
