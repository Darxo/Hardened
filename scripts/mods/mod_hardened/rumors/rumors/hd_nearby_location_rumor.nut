this.hd_nearby_location_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MaximumDistance = 30,

		// Private
		ChosenLocation = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_nearby_location";
		this.m.Name = "Nearby Location";
		this.m.Type = ::Hardened.Global.Rumors.Type.NearbyLocation;
	}

	function generateRawRumorText()
	{
		local validLocations = this.getValidLocations();
		if (validLocations.len() == 0) return null;

		this.m.ChosenLocation = ::MSU.Array.rand(validLocations);
		return ::MSU.Array.rand(::Const.Strings.RumorsLocation);
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenLocation);
	}

// New Functions
	function getValidLocations()
	{
		local validLocations = [];

		foreach (location in ::World.EntityManager.getLocations())
		{
			if (location.isAlliedWithPlayer()) continue;
			if (location.isDiscovered()) continue;		// New, compared to vanilla
			if (location.isLocationType(::Const.World.LocationType.AttachedLocation)) continue;
			if (location.isLocationType(::Const.World.LocationType.Unique)) continue;

			local distance = location.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance > this.m.MaximumDistance) continue;

			validLocations.push(location);
		}
		return validLocations;
	}
});
