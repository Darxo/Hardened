::Hardened.HooksMod.hook("scripts/skills/backgrounds/hedge_knight_background", function(q) {
	q.onChangeAttributes = @(__original) function()
	{
		local ret = __original();

		ret.Hitpoints[0] = 17;	// Vanilla: 12

		return ret;
	}
});
