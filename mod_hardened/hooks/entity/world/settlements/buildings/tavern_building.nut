::Hardened.HooksMod.hook("scripts/entity/world/settlements/buildings/tavern_building", function(q) {
	q.m.HD_MaximumRumors = 5;	// In API-Hardened: 3

	q.HD_getMaximumRumors = @(__original) function()
	{
		local ret = __original();

		// Feat: implement rumor size increase for agent follower
		if (::World.Assets.m.IsNonFlavorRumorsOnly) ret += 5;

		return ret;
	}

	q.getRumor = @(__original) function( _isPaidFor = false )
	{
		local ret = __original(_isPaidFor);

		// Feat: display current and maximum amount of tavern rumors for this day
		ret = "[Rumors Given: " + this.m.RumorsGiven + "/" + this.HD_getMaximumRumors() + "]\n" + ret;

		return ret;
	}

	q.getRumorPrice = @(__original) function()
	{
		local ret = __original();

		// Feat: scale price of rumors linearly
		// The first rumor costs the same as vanilla
		// Every additional rumors costs +100% of the base cost
		ret += ret * this.m.RumorsGiven;

		// Feat: implement rumor discount for agent follower
		if (::World.Assets.m.IsNonFlavorRumorsOnly) ret *= 0.8;

		return ::Math.round(ret);
	}
});
