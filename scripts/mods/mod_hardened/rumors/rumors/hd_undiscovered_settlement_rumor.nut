::Const.Strings.HD_RumorsUnvisitedTowns <- [
	// Building
	"It's a %indirect_name% with one of the {finest | best} %random_building% you'll find anywhere. If you ever go, look for %randomname% and give him my regards.",
	"I was there some years ago, and they had a {good | fine} %random_building%. Wonder if it\'s still standing. Might be worth a look if you ever pass through.",

	// Produce
	"They make some {excellent | fine} %random_produce% there. If you ever find yourself in town, ask for %randomname%. He might be able to get you a good deal.",
	"It's a %indirect_name% known for its %random_produce%. A {merchant | trader | peddler} told me they make some of the finest around.",

	// Direction
	"It\'s somewhere to the %direction%, if I\'m not mistaken. If you go there, look up %randomname% for me. We used to drink together in the old days.",
	"It's a %indirect_name% %direction% from here. I knew a fellow from there once, a {good man | decent sort} by the name of %randomname%.",
	"It's a %indirect_name% to the %direction% of here %terrain%, if I remember correctly. I made the journey once with old %randomname%. Haven\'t seen him since.",
	"You\'ll have to travel %distance% to the %direction% to reach it. If you ever go, look up %randomname% for me. He still owes me a {favour | drink}.",

	// Distance and Terrain
	"It's a %indirect_name%, %distance% from here %terrain%. I remember making the journey once. If you happen to meet %randomname% there, tell him old friends still remember him.",
	"You\'ll find it\'s %distance% from here %terrain%. I made that journey years ago, though I doubt %randomname% still remembers me. We had quite a few drinks together back then.",

	// Fluff
	"Had a {traveler | merchant | sellsword} from there drinking here just last week. Told me all sorts of tales about the place, though I can\'t say I remember much of them. Seemed a decent fellow.",
	"It's a %indirect_name% where old %randomname% went looking for work some years ago. Never did hear whether he found any, but if you run into him, tell him he still owes me a {favour | drink}.",
];

local sharedIntroduction = "{You might have heard of %location%, though I doubt you\'ve been there. | Ever been to %location%? | You wouldn\'t know %location%, I suppose. | You could do worse than visit %location%, if you haven\'t already. | Have you ever had business in %location%? | I don\'t suppose you\'ve ever travelled as far as %location%? | Know anything about %location%? | Heard of a place called %location%? | There\'s a place called %location% not too far from here. | You might want to pay %location% a visit someday. | I wonder if you\'ve ever crossed paths with anyone from %location%. | I remember passing through %location% some years ago. | Have you ever thought of making your way to %location%? | I\'ve been meaning to ask if you\'ve ever visited %location%. | You look like a man who\'s travelled far. Ever been to %location%? | Not many travellers around here seem to know %location%. | I wouldn\'t be surprised if you\'ve never heard of %location%. | There\'s a settlement by the name of %location% that might interest you. | Speaking of places worth visiting, have you ever been to %location%?} ";
foreach (index, rumor in ::Const.Strings.HD_RumorsUnvisitedTowns)
{
	::Const.Strings.HD_RumorsUnvisitedTowns[index] = sharedIntroduction + rumor;
}

this.hd_undiscovered_settlement_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MaximumDistance = 50,

		// Private
		ChosenLocation = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_undiscovered_settlement";
		this.m.Name = "Undiscovered Settlement";
		this.m.Type = ::Hardened.Global.Rumors.Type.NearbyUndiscoveredSettlement;
	}

	function generateRawRumorText()
	{
		local validLocations = this.getValidLocations();
		if (validLocations.len() == 0) return null;

		this.m.ChosenLocation = ::MSU.Array.rand(validLocations);
		return ::MSU.Array.rand(::Const.Strings.HD_RumorsUnvisitedTowns);
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenLocation);

		_vars.extend([
			[
				"random_building",
				::MSU.Array.rand(this.getInterestingBuildingNames(this.m.ChosenLocation)),
			],
			[
				"indirect_name",
				this.getSettlementTypeAsString(this.m.ChosenLocation),
			],
		]);
	}

// New Functions
	function getValidLocations()
	{
		local validLocations = [];

		foreach (settlement in ::World.EntityManager.getSettlements())
		{
			if (settlement.isDiscovered()) continue;		// New, compared to vanilla

			local distance = settlement.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance > this.m.MaximumDistance) continue;

			validLocations.push(settlement);
		}
		return validLocations;
	}

	function getInterestingBuildingNames( _settlement )
	{
		local interestingBuildingNames = [];
		foreach (building in _settlement.m.Buildings)
		{
			if (building == null) continue;
			if (building.getID() == "building.crowd") continue;
			if (building.getID() == "building.marketplace") continue;
			if (building.getID() == "building.tavern") continue;	// Taverns spawn very deterministically in larger towns

			interestingBuildingNames.push(building.getName());
		}

		if (interestingBuildingNames.len() == 0)
		{
			// Some settlements have no interesting buildings. In order to not break those building related rumors, we add the "Marketplace"
			// Modded settlements might not even have that one
			interestingBuildingNames.push("Marketplace");
		}

		return interestingBuildingNames;
	}
});
