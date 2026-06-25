::Const.Strings.HD_RumorsNearbyBattle <- [
	// Direction + Distance + Terrain
	"A {traveler | merchant | hunter} just told me there's a fight between %first_combatant% and %second_combatant% happening right now %distance% to the %direction% from here %terrain%.",
	"They say %first_combatant% and %second_combatant% are fighting %distance% to the %direction% from here %terrain%. I'd keep my distance if I were you.",

	// Direction + Indirect Numeral + Winner
	"A {traveler | merchant | hunter} told me there's a fight between %first_indirect_numeral% %first_combatant% and %second_indirect_numeral% %second_combatant% to the %direction%. He said the %stronger_combatant% seemed to have the upper hand.",
	"%randomname% says there's a fight between %first_indirect_numeral% %first_combatant% and %second_indirect_numeral% %second_combatant% to the %direction%. From what he saw, the %stronger_combatant% seem to be getting the better of it.",

	// Distance + Terrain + Indirect Numeral + Winner
	"I hear there's a fight between %first_indirect_numeral% %first_combatant% and %second_indirect_numeral% %second_combatant% %distance% from here %terrain%. The %stronger_combatant% seem to be winning, according to the fellow who saw it.",
	"A {traveler | merchant | hunter} just reported a fight between %first_indirect_numeral% %first_combatant% and %second_indirect_numeral% %second_combatant% %distance% from here %terrain%. He reckons the %stronger_combatant% are getting the upper hand.",
];

this.hd_nearby_battle_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MinimumDistance = 5,
		MaximumDistance = 20,

		// Private
		ChosenBattle = null,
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
		local validBattles = this.getValidBattles();
		if (validBattles.len() == 0) return null;

		this.m.ChosenBattle = ::MSU.Array.rand(validBattles);
		return ::MSU.Array.rand(::Const.Strings.HD_RumorsNearbyBattle);
	}

	function onPrepareVariables( _vars )
	{
		local chosenPair = ::World.Combat.HD_getRandomOpponentPair(this.m.ChosenBattle);

		this.prepareVarsForWorldEntity(_vars, chosenPair[0]);

		_vars.push([
			"first_combatant",
			this.getPartyRumorAlias(chosenPair[0]),
		]);
		_vars.push([
			"first_indirect_numeral",
			::Hardened.Numerals.getNumeralString(chosenPair[0].getTroops().len(), true).tolower(),
		]);

		_vars.push([
			"second_combatant",
			this.getPartyRumorAlias(chosenPair[1]),
		]);
		_vars.push([
			"second_indirect_numeral",
			::Hardened.Numerals.getNumeralString(chosenPair[1].getTroops().len(), true).tolower(),
		]);

		local strongerCombatant = chosenPair[0].getStrength() > chosenPair[1].getStrength() ? chosenPair[0] : chosenPair[1];
		_vars.push([
			"stronger_combatant",
			this.getPartyRumorAlias(strongerCombatant),
		]);
	}

// New Functions
	function getValidBattles()
	{
		local validBattles = [];

		foreach (combat in ::World.Combat.m.Combats)
		{
			if (combat.IsResolved) continue;

			local referencePair = ::World.Combat.HD_getRandomOpponentPair(combat);
			if (referencePair == null) continue;

			local distance = referencePair[0].getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance < this.m.MinimumDistance) continue;
			if (distance > this.m.MaximumDistance) continue;

			validBattles.push(combat);
		}
		return validBattles;
	}
});
