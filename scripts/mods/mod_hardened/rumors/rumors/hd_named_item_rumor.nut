::Const.Strings.HD_RumorsItemsGeneric <- [
	[	// Weapons
		"Word has it that someone %direction% from here got their hands on something real fancy and sharp. Some sort of curious looking weapon.",
		"A {merchant | traveler} told me he saw a remarkable weapon %terrain% %distance% from here. Said it was unlike anything he had ever seen before.",
		"{Have you | Ever} heard of %item%? A {merchant | traveler} passing through here told me about this weapon. Said he had seen it {in the possession of some fellow | } %direction% of here.",
		"Someone should hire a band of mercenaries to search %NamedItemLocation%. Word has it there is a remarkable weapon to be found there, and whoever gets their hands on it could make a tidy sum.",
	],
	[	// Shields
		"Somewhere %direction% of here, someone is said to have a remarkable shield. I hear it is worth quite a bit, though who knows if that's true.",
		"A bewildered patron told me he saw someone carrying a most curious shield %terrain% %distance% from here. Couldn't tell me much else about it.",
		"{Have you | Ever} heard of %item%? A {merchant | traveler} passing through here claimed to have seen this shield. {Claimed | Said} he had seen it {in the possession of some fellow | } %direction% of here",
		"If you ask me, someone should gather a few good men and search %NamedItemLocation%. There is said to be a fine shield hidden there, and I doubt it will remain unnoticed forever.",
	],
	[	// Armor
		"A {merchant | traveler | friend of a friend} saw someone wearing the most astonishing armor %direction% from here. Said he had never seen anything like it!",
		"Somewhere %terrain% %distance% from here, there is said to be a mighty fine piece of armor. Whether it is worth the trouble of getting it is another matter.",
		"{Have you | Ever} heard of %item%? A {merchant | traveler} passing through here claimed to have seen this piece of armor. {Claimed | Said} he had seen it %direction% of here.",
		"Now, if I had a few good men at my disposal, I would send them to %NamedItemLocation%. There is said to be a magnificent piece of armor there, and whoever claims it might be set for life.",
	],
];

this.hd_named_item_rumor <- this.inherit("scripts/mods/mod_hardened/rumors/hd_rumor", {
	m = {
		MaximumDistance = 30,	// Vanilla: 20

		// Private
		ChosenDestination = null,	// Contains the last valid location that we produced a rumor about. Is used to fill the vars
		ChosenItem = null,
	},

	function create()
	{
		this.hd_rumor.create();
		this.m.ID = "rumor.hd_named_item";
		this.m.Name = "Named Item";
		this.m.Type = ::Hardened.Global.Rumors.Type.NamedItem;
	}

	function generateRawRumorText()
	{
		this.m.ChosenDestination = this.getValidLocation();
		if (this.m.ChosenDestination == null) return null;

		local type = 0;		// Weapon
		this.m.ChosenItem = ::MSU.Array.rand(this.m.ChosenDestination.getLoot().getItems());
		if (this.m.ChosenItem.isItemType(::Const.Items.ItemType.Shield))
		{
			type = 1;	// Shield
		}
		else if (this.m.ChosenItem.isItemType(::Const.Items.ItemType.Armor) || this.m.ChosenItem.isItemType(::Const.Items.ItemType.Helmet))
		{
			type = 2;	// Armor
		}

		local rumorContainer = this.getRumorsSelection(type, ::World.FactionManager.getFaction(this.m.ChosenDestination.getFaction()).getType());

		return ::MSU.Array.rand(rumorContainer);
	}

	function onPrepareVariables( _vars )
	{
		this.prepareVarsForWorldEntity(_vars, this.m.ChosenDestination);

		_vars.push([
			"NamedItemLocation",
			this.m.ChosenDestination == null ? "UnknownLocation" : this.m.ChosenDestination.getName(),
		]);
		_vars.push([
			"item",
			this.m.ChosenItem == null ? "UnknownItem" : this.m.ChosenItem.getName(),
		]);
	}

// New Functions
	function getValidLocation()
	{
		local validLocations = [];
		foreach (location in ::World.EntityManager.getLocations())
		{
			if (location.getLoot().isEmpty()) continue;

			local distance = location.getTile().getDistanceTo(this.m.CurrentLocation.getTile());
			if (distance > this.m.MaximumDistance) continue;

			validLocations.push(location);
		}
		return ::MSU.Array.rand(validLocations);
	}

	function getRumorsSelection( _itemType, _locationOwnerFaction )
	{
		switch (_locationOwnerFaction)
		{
			case ::Const.FactionType.Bandits:
				return ::Const.Strings.RumorsItemsBandits[_itemType];
			case ::Const.FactionType.Barbarians:
				return ::Const.Strings.RumorsItemsBarbarians[_itemType];
			case ::Const.FactionType.Goblins:
				return ::Const.Strings.RumorsItemsGoblins[_itemType];
			case ::Const.FactionType.OrientalBandits:
				return ::Const.Strings.RumorsItemsNomads[_itemType];
			case ::Const.FactionType.Orcs:
				return ::Const.Strings.RumorsItemsOrcs[_itemType];
			case ::Const.FactionType.Undead:
			case ::Const.FactionType.Zombies:
				return ::Const.Strings.RumorsItemsUndead[_itemType];
			default:
				return ::Const.Strings.HD_RumorsItemsGeneric[_itemType];
		}
	}
});
