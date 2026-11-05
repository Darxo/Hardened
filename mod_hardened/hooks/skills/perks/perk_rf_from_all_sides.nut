::Hardened.wipeClass("scripts/skills/perks/perk_rf_from_all_sides", [
	"create",
]);

::Hardened.HooksMod.hook("scripts/skills/perks/perk_rf_from_all_sides", function(q) {
// Hardened Functions
	q.onReallyAfterSkillExecuted = @(__original) function( _skill, _targetTile, _success )
	{
		__original(_skill, _targetTile, _success);

		if (this.isSkillValid(_skill))
		{
			this.getContainer().add(::new("scripts/skills/effects/rf_from_all_sides_effect"));
		}
	}

// New Functions
	q.isSkillValid <- function( _skill )
	{
		if (_skill == null) return false;

		return _skill.isAttack() && !_skill.isRanged();
	}
});
