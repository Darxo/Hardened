// This is the base class for rumors of all kinds
this.hd_rumor <- {
	m = {
	// Public
		ID = "",					// Can be used to fetching or triggering this specific rumor script
		Name = "Unnamed Rumor",		// Mainly used for debug purposes to have a human readable name. maybe not useful
		Type = ::Hardened.Global.Rumors.Type.None,	// Category of rumors this script feeds into and belongs to
		Score = 120,				// Score used to determine which rumor script is chosen, when multiple ones for the same rumor type exist and are valid
		StaticRumorContainer = null,		// May be initialized with an instance of ::MSU.Class.WeightedContainer

		DuplicateCoolown = 1 * ::World.getTime().SecondsPerDay,		// After this time, the same world entity is allowed to be targeted again in succession

	// Private
		// Useful world information for this rumor
		CurrentLocation = null,		// Reference to the current location that the player is at, if he is somewhere

		LastTriggered = null,				// Last time this rumor triggered, so that we allow the same world entity again after some time
	},

	function create()
	{
	}

	function init()
	{
		this.m.CurrentLocation = ::World.State.getCurrentTown();
		this.onInit();
	}

	// Determine, whether this rumor is available to be in the pool of rumor choices
	function canGenerateRumor()
	{
		if (!this.isValid()) return false;
		if (this.generateRawRumorText() == null) return false;

		return true;
	}

// Virtual Function
	function onInit()
	{
	}

	function isValid()
	{
		return true;
	}

	// May be overwritten, if a type of rumor wants custom behavior or conditions
	/// @return rumor text with placeholders (for performance reasons)
	function generateRawRumorText()
	{
		return this.drawRandomStaticRumor();
	}

	function onPrepareVariables( _vars )
	{
	}

	// Event, that is called once for every rumor type, before checks and draws for a new rumor are happening
	// It can be used to search for a nearby target for the rumor
	function onUpdate()
	{
	}

	// Likelyhood of this rumor
	function getScore()
	{
		return this.m.Score;
	}

// Private Functions
	// Similar support to the function event::buildText but we support less
	/// @return array of vars, used for filling out placeholders in rumor texts
	function prepareVariables()
	{
		local vars = [];

		this.prepareStaticVars(vars);
		this.onPrepareVariables(vars);

		return vars;
	}

	function prepareStaticVars( _vars )
	{
		local nobleHouses = ::World.FactionManager.getFactionsOfType(::Const.FactionType.NobleHouse);
		_vars.extend([
			[
				"SPEECH_ON",
				"\n\n[color=#bcad8c]\"",
			],
			[
				"SPEECH_START",
				"[color=#bcad8c]\"",""
			],
			[
				"SPEECH_OFF",
				"\"[/color]\n\n",
			],
			[
				"OOC",
				"[color=#f6eedb]",
			],
			[
				"OOC_OFF",
				"[/color]",
			],
			[
				"companyname",
				::World.Assets.getName(),
			],
			[
				"randomname",
				::MSU.Array.rand(::Const.Strings.CharacterNames),
			],
			[
				"randomfemalename",
				::MSU.Array.rand(::Const.Strings.CharacterNamesFemale),
			],
			[
				"randomnoble",
				::MSU.Array.rand(::Const.Strings.KnightNames),
			],
			[
				"randommercenarycompany",
				::Hardened.util.findUnusedMercenaryName(),
			],
			[
				"randomtown",
				::MSU.Array.rand(::World.EntityManager.getSettlements()).getNameOnly(),
			],
			[
				"randomnoblehouse",
				::MSU.Array.rand(nobleHouses),
			],
			[
				"townname"
				this.m.CurrentLocation.getName(),
			],
		]);
	}

	// Given a world party, return an alias name for a generic unit from it in lower case
	// This can be used to describe the army in generic rumor texts in the style of "We have seen a plethora of ..., west of here";
	function getPartyRumorAlias( _party )
	{
		if (_party.getFlags().has("HD_IsBountyHunters"))
		{
			return "bounty hunters";
		}

		if (_party.getFlags().has("IsMercenaries"))
		{
			return "mercenaries";
		}

		switch (_party.m.Name)	// Not getName(), because that one may be translated
		{
			case "Citizens":
				return "citizens";
			case "Peasants":
				return "peasants";
			case "Trading Caravan":
				return "traders";
			case "Supply Caravan":
				return "noble escorts";
		}

		local factionInstance = ::World.FactionManager.getFaction(_party.getFaction());
		switch (factionInstance.m.Name)
		{
			case "Enemy":
				return "beasts";
			case "Arena":
				return "arena fighters";
			case "Bandits":
				return "brigands";
			case "Desert Raiders":
				return "nomads";
			case "Necromancers":
			case "Undead":
				return "undead";
			case "Barbarians":
				return "barbarians";
			case "Orcs":
				return "orcs";
			case "Goblins":
				return "goblins";
		}

		local factionInstance = ::World.FactionManager.getFaction(_party.getFaction());
		switch (factionInstance.getType())
		{
			case ::Const.FactionType.NobleHouse:
				return "noble soldiers";
			case ::Const.FactionType.OrientalCityState:
				return "southern soldiers";
		}

		::logWarning("Hardened: " + _party.getName() + " could not provide an alias. Falling back to 'unknown figures'");
		return "unknown figures";	// Default for any world party not accounted for otherwise
	}

	// @return lower case numeral for the size of _party, that can be put directly in front of its alias
	function getIndirectNumeral( _party )
	{
		local entry = ::Hardened.Numerals.getNumeralEntryByAmount(_party.getTroops().len());
		if (::Hardened.Numerals.isPartyRange()) return entry.Range;
		return (entry.Name + entry.Suffix).tolower();
	}

	function getSettlementTypeAsString( _settlement )
	{
		if (_settlement.isSouthern())
		{
			if (_settlement.m.Size == 2) return "large village";
			if (_settlement.m.Size == 3) return "city state";
		}
		else
		{
			if (_settlement.isMilitary())
			{
				if (_settlement.m.Size == 1) return "small fort";
				if (_settlement.m.Size == 2) return "stone keep";
				if (_settlement.m.Size == 3) return "citadel";
			}
			else
			{
				if (_settlement.m.Size == 1) return "small village";
				if (_settlement.m.Size == 2) return "large village";
				if (_settlement.m.Size == 3) return "large town";
			}
		}

		return "settlement";
	}

	// Generate additional position-specific vars depending the _worldParty
	/// @param _worldParty must be a non-null world_entity
	function prepareVarsForWorldEntity( _vars, _worldEntity )
	{
		local distance = ::World.State.getPlayer().getTile().getDistanceTo(_worldEntity.getTile());
		distance = ::Const.Strings.Distance[::Math.min(::Const.Strings.Distance.len() - 1, distance / 30.0 * (::Const.Strings.Distance.len() - 1))];

		local randomProduce = "";
		if (_worldEntity.isLocation() && _worldEntity.m.LocationType == ::Const.World.LocationType.Settlement)
		{
			randomProduce = ::new("scripts/items/" + ::MSU.Array.rand(_worldEntity.getProduce())).getName();
		}

		_vars.extend([
			[
				"world_entity_name",
				_worldEntity.getName(),
			],
			[
				"location",
				_worldEntity.getName(),
			],
			[
				"direction",
				::Const.Strings.Direction8[::World.State.getPlayer().getTile().getDirection8To(_worldEntity.getTile())],
			],
			[
				"distance",
				distance,
			],
			[
				"terrain",
				::Const.Strings.Terrain[_worldEntity.getTile().Type],
			],
			[
				"random_produce",
				randomProduce,
			],
		]);
	}

	function findRandomValidWorldEntity()
	{
		local validWorldEntities = [];
		foreach (worldEntity in ::Hardened.util.getAllWorldEntities())
		{
			if (this.isValidTarget(worldEntity)) validWorldEntities.push(worldEntity);
		}
		return ::MSU.Array.rand(validWorldEntities);
	}

	// Should not be overwritten
	/// @return string representing the chosen tavern rumor text
	function drawRandomStaticRumor()
	{
		if (this.m.StaticRumorContainer == null) return null;

		return this.m.StaticRumorContainer.roll();
	}

	function buildText( _rumor )
	{
		local vars = this.prepareVariables();
		return ::buildTextFromTemplate(_rumor, vars);
	}

	function clear()
	{
	}

	// Because we use WorldFlags, it is important, that this function is called before the World Flags are serialized
	function onSerialize()
	{
		local serializedString = "";
		foreach (party in this.getAllBountyHunters())
		{
			if (::MSU.isNull(party)) continue;
			if (!party.isAlive()) continue;
			serializedString += party.getID() + ";";
		}
		::World.Flags.set(this.m.WorldFlagName, serializedString);
	}

	function onDeserialize()
	{
		if (!::World.Flags.has(this.m.WorldFlagName)) return;

		local deserializedString = ::World.Flags.get(this.m.WorldFlagName);
		foreach (bountyHunterID in split(deserializedString, ";"))
		{
			local party = ::World.getEntityByID(bountyHunterID.tointeger());
			if (party == null) continue;

			this.m.BountyHunters.push(::WeakTableRef(party));
		}
	}
}
