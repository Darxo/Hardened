::Const.Strings.HD_RumorsNearbyParties <- [
	// Direction + Intend
	"A {traveler | merchant | sellsword} told me about %indirect_numeral% %party_alias% %distance% from here. Said they were %order_string%.",
	"I heard there are %indirect_numeral% %party_alias% %distance% from here, %order_string%. The fellow who told me didn't seem keen on going any closer.",

	// Distance + Terrain + Intend
	"Someone coming in from the road mentioned %indirect_numeral% %party_alias% %distance% from here %terrain%. Apparently, they were %order_string%.",
	"%randomname% claims to have spotted %indirect_numeral% %party_alias% %distance% from here %terrain%, %order_string%. I wouldn't know. Haven't been that way myself.",

	// Direction + Distance + Terrain
	"They say there are %indirect_numeral% %party_alias% %distance% to the %direction% from here %terrain%. I'd keep my distance if I were you.",
	"A {traveler | merchant | sellsword} passing through mentioned %indirect_numeral% %party_alias% %distance% to the %direction% from here %terrain%. He seemed rather eager to get away from them.",
];

this.hd_nearby_party_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MinimumDistance = 5,
		MaximumDistance = 20,

		// Private
		ChosenParty = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_nearby_party";
		this.m.Name = "Nearby Party";
		this.m.Type = ::Hardened.Global.Rumors.Type.NearbyParty;
	}

	function generateRawRumorText()
	{
		local validParties = this.getValidParties();
		if (validParties.len() == 0) return null;

		this.m.ChosenParty = ::MSU.Array.rand(validParties);
		return ::MSU.Array.rand(::Const.Strings.HD_RumorsNearbyParties);
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenParty);

		_vars.extend([
			[
				"indirect_numeral",
				::Hardened.Numerals.getNumeralString(this.m.ChosenParty.getTroops().len(), true).tolower(),
			],
			[
				"order_string",		// "They have been seen ..."
				this.getOrderString(this.m.ChosenParty),
			],
			[
				"party_alias",
				this.getPartyRumorAlias(this.m.ChosenParty),
			],
		]);
	}

// New Functions
	function getValidParties()
	{
		local validParties = [];

		foreach (party in ::Hardened.util.getAllWorldEntities())
		{
			if (!party.isParty()) continue;
			if (!party.isAttackable()) continue;	// Filter out invisible- (alps), dummy- (waypoint) or decorative parties
			if (party.getController() == null) continue;

			local distance = party.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance < this.m.MinimumDistance) continue;
			if (distance > this.m.MaximumDistance) continue;

			validParties.push(party);
		}
		return validParties;
	}

	// Generate a string, that fills out a sentence like, "They have been seen ...", describing the current ai order of the world party
	function getOrderString( _party )
	{
		local currentOrder = _party.getController().getCurrentOrder();
		if (currentOrder != null)
		{
			switch (currentOrder.getID())
			{
				case ::Const.World.AI.Behavior.ID.Ambush:		// Preparing or waiting in an ambush spot
					return "lying in ambush";
				case ::Const.World.AI.Behavior.ID.AttackZone:	// Attacking a designated area
					return "attacking the area";
				case ::Const.World.AI.Behavior.ID.Conquer:		// Conquering a rival settlement (Noble Crisis)
					return "conquering a settlement";
				case ::Const.World.AI.Behavior.ID.Convert:		// Turning a settlement into an undead one (Undead Crisis)
					return "defiling a settlement";
				case ::Const.World.AI.Behavior.ID.Destroy:		// Destroying a settlement (Greenskin Crisis)
					return "destroying a settlement";
				case ::Const.World.AI.Behavior.ID.Guard:		// Guarding a designated tile
					return "guarding the area";
				case ::Const.World.AI.Behavior.ID.Occupy:		// Taking control of a holy site
					return "occupying a holy site";
				case ::Const.World.AI.Behavior.ID.Patrol:		// Moving between settlements on patrol
					return "patrolling the area";
				case ::Const.World.AI.Behavior.ID.Raid:			// Raiding a settlement
					return "raiding a settlement";
				case ::Const.World.AI.Behavior.ID.Roam:			// Roaming within a designated area
					return "roaming the area";
				case ::Const.World.AI.Behavior.ID.Move:
					if (currentOrder.m.TargetTile == null) return "moving somewhere";
					local direction = _party.getTile().getDirection8To(currentOrder.m.TargetTile);
					return "moving " + ::Const.Strings.Direction8[direction];
			}
		}

		return "wandering about";
	}
});
