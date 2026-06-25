/*
Differences from the vanilla situation rumor
- We chose a random valid settlement within 30 tiles; Vanilla always chooses the closest one
- We only choose situations, that are valid for at least 3 more days; Vanilla does not care about remaining duration

*/

this.hd_nearby_settlement_situation_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MinimumSituationValidity = 3 * ::World.getTime().SecondsPerDay,
		MaximumDistance = 50,

		// Private
		ChosenSettlement = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_nearby_settlement_situation";
		this.m.Name = "Nearby Settlement Situation";
		this.m.Type = ::Hardened.Global.Rumors.Type.NearbySettlementSituation;
	}

	function generateRawRumorText()
	{
		local validLocations = this.getValidLocations();
		if (validLocations.len() == 0) return null;

		this.m.ChosenSettlement = ::MSU.Array.rand(validLocations);
		local situation = ::MSU.Array.rand(this.getValidSituation(this.m.ChosenSettlement));
		return ::MSU.Array.rand(situation.getRumors());
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenSettlement);

		_vars.extend([
			[
				"settlement",
				this.m.ChosenSettlement == null ? "UnknownLocation" : this.m.ChosenSettlement.getName(),
			],
		]);
	}

// New Functions
	function getValidLocations()
	{
		local validLocations = [];

		foreach (settlement in ::World.EntityManager.getSettlements())
		{
			if (!settlement.isDiscovered()) continue;		// New, compared to vanilla
			if (settlement.getID() == this.m.CurrentLocation.getID()) continue;
			if (settlement.getSituations().len() == 0) continue;

			local distance = settlement.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance > this.m.MaximumDistance) continue;

			if (this.getValidSituation(settlement).len() == 0) continue;

			validLocations.push(settlement);
		}
		return validLocations;
	}

	function getValidSituation( _settlement )
	{
		local validSituations = [];

		foreach (situation in _settlement.getSituations())
		{
			if (situation.getValidUntil() != 0 && situation.HD_getRemainingDuration() < this.m.MinimumSituationValidity) continue;

			validSituations.push(situation);
		}

		return validSituations;
	}
});
