this.hd_civilian_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_civilian";
		this.m.Name = "Civilian Settlement";
		this.m.Type = ::Hardened.Global.Rumors.Type.Fluff;
		this.m.StaticRumorContainer = ::MSU.Class.WeightedContainer().addMany(12, ::Const.Strings.RumorsCivilian);
	}

	function isValid()
	{
		if (this.m.CurrentLocation == null) return false;
		if (this.m.CurrentLocation.isMilitary()) return false;

		return true;
	}
});
