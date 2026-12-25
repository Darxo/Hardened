::Hardened.HooksMod.hook("scripts/skills/effects/rf_retribution_effect", function(q) {
	// Overwrite because we apply the damage bonus during onAnySkillUsed now so we have more control and can give it to delayed skills correctly
	q.onUpdate = @(__original) function( _properties )
	{
		__original(_properties);
		if (this.m.Stacks > 0) _properties.ShowFrenzyEyes = true;
	}
});
