::Hardened.HooksMod.hook("scripts/items/accessory/warhound_item", function(q) {
	q.m.HD_ActionPointModifier <- -2;

	q.create = @(__original) function()
	{
		__original();

		this.m.Value = 400;		// Vanilla: 300
		this.m.StaminaModifier = 0;		// Reforged: -3
	}

	q.onUpdateProperties = @(__original) function( _properties )
	{
		__original(_properties);

		if (!this.isUnleashed())
		{
			_properties.ActionPoints += this.m.HD_ActionPointModifier;
		}
	}

	q.getTooltip = @(__original) function()
	{
		local ret = __original();

		if (!this.isUnleashed() && this.m.HD_ActionPointModifier != 0)
		{
			ret.push({
				id = 10,
				type = "text",
				icon = "ui/icons/action_points.png",
				text = ::Reforged.Mod.Tooltips.parseString(::MSU.Text.colorizeValue(this.m.HD_ActionPointModifier, {AddSign = true}) + " [Action Points|Concept.ActionPoints]"),
			});
		}

		return ret;
	}
});
