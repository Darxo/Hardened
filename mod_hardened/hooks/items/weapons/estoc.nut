::Hardened.HooksMod.hook("scripts/items/weapons/estoc", function(q) {
	q.create = @(__original) function()
	{
		__original();

		this.m.Reach = 6;	// Reforged: 5
	}
});
