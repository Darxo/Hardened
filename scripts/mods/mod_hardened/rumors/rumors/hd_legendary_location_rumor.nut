this.hd_legendary_location_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MaximumDistance = 50,

		// Private
		ChosenLocation = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_legendary_location";
		this.m.Name = "Legendary Location";
		this.m.Type = ::Hardened.Global.Rumors.Type.LegendaryLocation;
	}

	function generateRawRumorText()
	{
		local validLocations = this.getValidLocations();
		if (validLocations.len() == 0) return null;

		this.m.ChosenLocation = ::MSU.Array.rand(validLocations);

		local rumorArray = ::Const.Strings.RumorsUniqueLocation[::Math.rand(0, 1)];
		return ::MSU.Array.rand(rumorArray);
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenLocation);

		foreach (var in _vars)
		{
			if (var[0] == "distance")
			{
				local wrongDistances = ::Const.Strings.Distance.filter(@(_idx, _val) _val != var[1]);
				_vars.push([
					"wrongDistance",
					::MSU.Array.rand(wrongDistances),
				]);
			}
			else if (var[0] == "direction")
			{
				local wrongDirections = ::Const.Strings.Direction8.filter(@(_idx, _val) _val != var[1]);
				_vars.push([
					"wrongDirection",
					::MSU.Array.rand(wrongDirections),
				]);
			}
			else if (var[0] == "terrain")
			{
				local wrongTerrains = ::Const.Strings.Terrain.filter(@(_idx, _val) (_val != var[1] && _val != ""));
				_vars.push([
					"wrongTerrain",
					::MSU.Array.rand(wrongTerrains),
				]);
			}
		}

		_vars.push([
			"legendaryLocationAdjective",
			::MSU.Array.rand(::Const.Strings.LegendaryLocationAdjective)
		])
	}

// New Functions
	function getValidLocations()
	{
		local validLocations = [];
		foreach (location in ::World.EntityManager.getLocations())
		{
			if (location.isDiscovered()) continue;
			if (!location.isLocationType(::Const.World.LocationType.Unique)) continue;
			if (location.getVisibilityMult() == 0.0) continue;	 	// These legendary locations are not meant to be found yet (tundra_elk_location)

			local distance = location.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance > this.m.MaximumDistance) continue;

			validLocations.push(location);
		}
		return validLocations;
	}
});
