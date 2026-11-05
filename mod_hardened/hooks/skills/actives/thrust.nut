::Hardened.HooksMod.hook("scripts/skills/actives/thrust", function(q) {
	q.getHitChanceModifier = @() { function getHitChanceModifier()
	{
		return 0; 	// Vanilla: 20; Reforged: 10
	}}.getHitChanceModifier;
});
