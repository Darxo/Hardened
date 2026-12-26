::Hardened.HooksMod.hook("scripts/skills/perks/perk_rf_fencer", function(q) {
	q.m.HD_LungeAPModifier <- -1;
	// Overwrite, because we no longer grant an action point discount
	q.onAfterUpdate = @() function( _properties )
	{
		if (!this.isEnabled()) return;
		if (this.m.HD_LungeAPModifier == 0) return;

		foreach (skill in this.getContainer().m.Skills)
		{
			if (skill.getID() != "actives.lunge") continue;

			skill.m.ActionPointCost += this.m.HD_LungeAPModifier;
		}
	}

	q.create = @(__original) function()
	{
		__original();
		this.m.FatigueMult = 1.0;	// This perk no longer grants a fatigue discount
		this.m.Bonus = 0;	// This perk no longer grants any hit chance bonus
	}

	// Overwrite, because we have our own rules on when perforate is added
	q.onEquip = @() { function onEquip(_item)
	{
		if (this.isEnabled())
		{
			_item.addSkill(::new("scripts/skills/actives/perforate_skill"));
		}
	}}.onEquip;

	// Overwrite because we don't change Passing Step in any way in our implementation
	q.onUpdate = @() function( _properties )
	{
		if (!this.isEnabled()) return;
		_properties.WeaponDurabilityLossMult *= 0.5;
	}

// Reforged Functions
	// Overwrite because we open up the conditions for this perk being active
	q.isEnabled = @() { function isEnabled()
	{
		local actor = this.getContainer().getActor();
		if (actor.isDisarmed()) return false;

		local weapon = actor.getMainhandItem();
		if (weapon == null) return false;
		if (!weapon.isItemType(::Const.Items.ItemType.Weapon)) return false;
		if (!weapon.isWeaponType(::Const.Items.WeaponType.Sword)) return false;

		if (weapon.isItemType(::Const.Items.ItemType.RF_Fencing)) return true;
		if (weapon.isItemType(::Const.Items.ItemType.OneHanded)) return true;

		return false;
	}}.isEnabled;
});
