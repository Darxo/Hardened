this.hd_general_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_general";
		this.m.Name = "General";
		this.m.Type = ::Hardened.Global.Rumors.Type.Fluff;
		// Todo: split these vanilla rumors in those that always work when two people are present, and those which require a tavern present for the setting
		this.m.StaticRumorContainer = ::MSU.Class.WeightedContainer().addMany(12, ::Const.Strings.RumorsGeneral);
	}

	function isValid()
	{
		// Todo: make invalid, when others are present?
		return true;
	}
});
