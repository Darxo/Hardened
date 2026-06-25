this.hd_greenskin_crisis_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_greenskin_crisis";
		this.m.Name = "Greenskin Crisis";
		this.m.Type = ::Hardened.Global.Rumors.Type.Fluff;
		this.m.Score *= 2;	// We want crisis related fluff rumors to be a bit more likely
		this.m.StaticRumorContainer = ::MSU.Class.WeightedContainer().addMany(12, ::Const.Strings.RumorsGreaterEvil[::Const.World.GreaterEvilType.Greenskins]);
	}

	function isValid()
	{
		if (!::World.FactionManager.isGreaterEvil()) return false;
		if (::World.FactionManager.getGreaterEvilType() != ::Const.World.GreaterEvilType.Greenskins) return false;

		return this.hd_rumor.isValid();
	}
});
