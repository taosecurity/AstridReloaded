ScriptName AstridCrimeResponseScript Extends EliteCrewCrimeResponseScript
{Astrid Reloaded: replaces the vanilla EliteCrewCrimeResponseScript on Astrid (NPC_ 000801).
Vanilla crew get angry when the player attacks or kills anyone whose crime faction is in their shared
crime list. Astrid's list (FactionSharedCrimeList_AstridOnly) holds the four Constellation companions and
every elite crew member, so attacking Sarah or Barrett made her quit. An assassin doesn't care about that.
Here she only gets angry (dismissed, angry for 6 game hours, as vanilla) when the player attacks or kills:
  - any child (Actor.IsChild(), which covers Cora Coe), or
  - an actor whose base is in ProtectedActors (Marika Boros 0143A0, Betty Howser 14E865).
Everything else (anger timer, dismissal, angry greeting, OnActivate message) is the vanilla parent's.
Logs "AstridCrew: anger ..." lines to the Papyrus log.}

ActorBase[] Property ProtectedActors Auto Const Mandatory
{Named adults Astrid protects: Crew_Elite_MarikaBoros, Crew_Elite_BettyHowser.}

bool Function IsProtectedVictim(Actor akVictim)
	If akVictim == None || akVictim == Game.GetPlayer() || akVictim == (self as Actor)
		Return False
	EndIf
	If akVictim.IsChild()
		Return True
	EndIf
	Return ProtectedActors.Find(akVictim.GetLeveledActorBase()) >= 0
EndFunction

; Parent: anyone in her shared crime list (minus COM_NotCivilian). Used by the assault and murder events.
bool Function IsValidCrimeVictim(Actor ActorToCheck)
	bool result = AmIHere() && IsProtectedVictim(ActorToCheck)
	Debug.Trace("AstridCrew: anger check " + ActorToCheck + " protected=" + result)
	Return result
EndFunction

; Parent: tests the player's combat targets against her shared crime list. Same idea, protected victims only.
Event Actor.OnCombatStateChanged(Actor akSender, ObjectReference akTarget, int aeCombatState)
	If aeCombatState <= 0 || !AmIHere() || AmIAngry()
		Return
	EndIf
	Actor[] combatants = Game.GetPlayer().GetAllCombatTargets()
	int i = 0
	While i < combatants.Length
		If IsProtectedVictim(combatants[i])
			Debug.Trace("AstridCrew: anger - player is fighting " + combatants[i])
			Pacify()
			AffinityEventOnCombat.Send(combatants[i])
			AutoDismiss()
			Return
		EndIf
		i += 1
	EndWhile
EndEvent

Function AutoDismiss() Protected
	Debug.Trace("AstridCrew: anger - dismissing Astrid (if she is active crew) for 6 game hours")
	Parent.AutoDismiss()
EndFunction
