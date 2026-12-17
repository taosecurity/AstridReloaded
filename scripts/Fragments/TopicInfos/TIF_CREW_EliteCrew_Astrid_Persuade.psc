ScriptName Fragments:TopicInfos:TIF_CREW_EliteCrew_Astrid_Persuade Extends TopicInfo Hidden Const
{Astrid Reloaded 0.9.4: her replies to "[Persuade] I can't afford what you're asking. Will you work for less?".
It's a single check (it replaced the vanilla persuasion minigame, whose round lines she has no recordings of).
The INFO conditions roll the chance from the player's Persuasion skill; these fragments record the result:
stage 700 = won (her price is 9,000 since 0.9.10), stage 710 = lost (18,000, no second try). A player with the
Taskmaster trait pays double either way (the hire fragment works the price out).}

Function Fragment_Won(ObjectReference akSpeakerRef)
	GetOwningQuest().SetStage(700)
	Debug.Trace("AstridCrew: persuasion won, price 9000")
EndFunction

Function Fragment_Lost(ObjectReference akSpeakerRef)
	GetOwningQuest().SetStage(710)
	Debug.Trace("AstridCrew: persuasion lost, price 18000")
EndFunction
