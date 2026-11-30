// This hidden skill causes any root effects on any character to be removed when that character takes any burning damage
this.hd_burnable_roots_effect <- ::inherit("scripts/skills/skill", {
	m = {
		BurnableRootingEffects = ["effects.net", "effects.rooted", "effects.web", "effects.kraken_ensnare", "effects.serpent_ensnare"],
	},
	function create()
	{
		this.m.ID = "effects.hd_burning_roots";
		this.m.Name = "Burnable Roots";
		this.m.Description = "";
		this.m.Type = ::Const.SkillType.StatusEffect;
		this.m.IsSerialized = false;
		this.m.IsHidden = true;
	}

	function onDamageReceived( _attacker, _damageHitpoints, _damageArmor )
	{
		if (_damageHitpoints == 0 && _damageArmor == 0) return;
		if (::Tactical.State.MV_getCurrentHitInfo().DamageType != ::Const.Damage.DamageType.Burning) return;

		local actor = this.getContainer().getActor();
		local burnedRootEffect = ::Const.Tactical.Common.removeRooted(actor, true, this.m.BurnableRootingEffects);
		if (burnedRootEffect != null && !actor.isHiddenToPlayer())
		{
			::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(actor) + " breaks free (Flames burn away " + burnedRootEffect.getName() + ")");
		}
	}

// MSU Events
	function onQueryTooltip( _skill, _tooltip )
	{
		if (this.m.BurnableRootingEffects.find(_skill.getID()) != null)
		{
			_tooltip.push({
				id = 100,
				type = "text",
				icon = "ui/icons/special.png",
				text = ::Reforged.Mod.Tooltips.parseString("Is removed when you take Fire Damage"),
			});
		}
	}
});
