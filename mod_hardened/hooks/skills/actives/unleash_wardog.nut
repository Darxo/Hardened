::Hardened.HooksMod.hook("scripts/skills/actives/unleash_wardog", function(q) {
	q.create = @(__original) { function create()
	{
		__original();

		this.m.ActionPointCost = 1;		// Vanilla: 3
		this.m.FatigueCost = 5;			// Vanilla: 15
	}}.create;
});
