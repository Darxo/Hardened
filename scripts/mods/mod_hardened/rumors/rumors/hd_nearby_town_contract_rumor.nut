this.hd_nearby_town_contract_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MaximumDistance = 30,
		MinimumContractAmount = 2,		// Vanilla: 1

		// Private
		ChosenSettlement = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_nearby_town_contract";
		this.m.Name = "Nearby Town Contract";
		this.m.Type = ::Hardened.Global.Rumors.Type.NearbySettlementContracts;
	}

	function generateRawRumorText()
	{
		local validLocations = this.getValidLocations();
		if (validLocations.len() == 0) return null;

		this.m.ChosenSettlement = ::MSU.Array.rand(validLocations);
		return ::MSU.Array.rand(::Const.Strings.RumorsContract);
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenSettlement);

		_vars.push([
			"settlement",
			this.m.ChosenSettlement == null ? "UnknownLocation" : this.m.ChosenSettlement.getName(),
		]);
	}

// New Functions
	function getValidLocations()
	{
		local validLocations = [];

		foreach (settlement in ::World.EntityManager.getSettlements())
		{
			if (!settlement.isDiscovered()) continue;	// New compared to vanilla
			if (settlement.isMilitary()) continue;
			if (settlement.getID() == this.m.CurrentLocation.getID()) continue;
			if (::World.FactionManager.getFaction(settlement.getFactions()[0]).getContracts().len() < this.m.MinimumContractAmount) continue;

			local distance = settlement.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance > this.m.MaximumDistance) continue;

			validLocations.push(settlement);
		}
		return validLocations;
	}
});
