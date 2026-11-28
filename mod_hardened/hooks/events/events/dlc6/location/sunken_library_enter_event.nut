::Hardened.HooksMod.hook("scripts/events/events/dlc6/location/sunken_library_enter_event", function(q) {
	q.create = @(__original) function()
	{
		__original();

		// Vanilla only removes those dogs from the stash, so we additionally check the equipped items too
		foreach (screen in this.m.Screens)
		{
			if (screen.ID == "C")
			{
				local oldGetResult = screen.Options[0].getResult;
				screen.Options[0].getResult = function( _event )
				{
					// We tweak the black monolith engagement type to FightInfestation, to mimic the player spawning far left and the rest of the enemies starting center
					::Const.Tactical.CombatInfo.HD_EngagementType = ::Hardened.Deployment.EngagementType.FightInfestation;
					local ret = oldGetResult(_event);
					::Const.Tactical.CombatInfo.HD_EngagementType = null;	// default
					return ret;
				}
				break;
			}
		}
	}
});
