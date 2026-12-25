::Hardened.HooksMod.hook("scripts/skills/backgrounds/executioner_background", function(q) {
	q.getTooltip = @(__original) { function getTooltip()
	{
		local ret = __original();

		foreach (i, entry in ret)
		{
			if (entry.id == 10 && entry.icon == "ui/icons/special.png")
			{
				// Adjust Reforged' exeuctioner perk tooltip
				entry.text = ::Reforged.Mod.Tooltips.parseString("Have [$ $|Perk+perk_coup_de_grace] in your perk tree");
				break;
			}
		}

		return ret;
	}}.getTooltip;

	// Add non-refundable Executioner perk
	q.onAdded = @(__original) { function onAdded()
	{
		local isNew = this.m.IsNew;	// This member is set to false during __original
		__original();

		// We keep the added executioner perk in the perk tree, partly because its annoying to remove
		if (isNew) this.getContainer().removeByID("perk.coup_de_grace");
	}}.onAdded;
});
