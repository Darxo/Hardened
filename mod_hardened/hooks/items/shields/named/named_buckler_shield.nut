::Hardened.HooksMod.hook("scripts/items/shields/named/named_buckler_shield", function(q) {
	q.getTooltip = @(__original) { function getTooltip()
	{
		local ret = __original();

		foreach (i, entry in ret)
		{
			if (entry.id == 10 && entry.icon == "ui/icons/special.png")
			{
				ret.remove(i); // Remove any mention of the double grip bonus
				break;
			}
		}

		return ret;
	}}.getTooltip;

	q.setValuesBeforeRandomize = @(__original) { function setValuesBeforeRandomize( _baseItem )
	{
		__original(_baseItem);

		this.m.ConditionMax /= 2; // We revert the revert doubling of its condition

		this.m.MeleeDefense += 5;
		this.m.RangedDefense += 5;
	}}.setValuesBeforeRandomize;
});
