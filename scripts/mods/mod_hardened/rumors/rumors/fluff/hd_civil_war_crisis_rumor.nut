this.hd_civil_war_crisis_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_civil_war_crisis";
		this.m.Name = "Civil War Crisis";
		this.m.Type = ::Hardened.Global.Rumors.Type.Fluff;
		this.m.Score *= 2;	// We want crisis related fluff rumors to be a bit more likely
		this.m.StaticRumorContainer = ::MSU.Class.WeightedContainer().addMany(12, ::Const.Strings.RumorsGreaterEvil[::Const.World.GreaterEvilType.CivilWar]);
	}

	function isValid()
	{
		if (!::World.FactionManager.isGreaterEvil()) return false;
		if (::World.FactionManager.getGreaterEvilType() != ::Const.World.GreaterEvilType.CivilWar) return false;

		return true;
	}
});
