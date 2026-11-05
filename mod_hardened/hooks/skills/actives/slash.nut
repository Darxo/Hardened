::Hardened.HooksMod.hook("scripts/skills/actives/slash", function(q) {
	q.getHitChanceModifier = @() { function getHitChanceModifier()
	{
		return 0; 	// Vanilla: 10; Reforged: 5
	}}.getHitChanceModifier;
});
