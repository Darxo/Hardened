::Hardened.HooksMod.hook("scripts/skills/actives/perforate_skill", function(q) {
	q.m.MeleeSkillAdd = 0; // Reforged: -10

	q.create = @(__original) function()
	{
		__original();
		this.m.ActionPointCost = 5;		// Reforged: 6
	}
});
