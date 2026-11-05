{	// Noble Army
	{	// Leader
		// scripts/entity/tactical/humans/noble_sergeant
		::Reforged.Entities.editEntity("Sergeant",	// Noble Sergeant
			{
				Cost = 35,
				Strength = 35,
				HD_FormationRole = ::Hardened.Deployment.FormationRole.Center,
			},
			{
				XP = 350 * ::Hardened.Global.FactionExperience.Nobles,
				ActionPoints = 9,
				Hitpoints = 120,
				Bravery = 90,
				Stamina = 130,
				MeleeSkill = 75,
				RangedSkill = 60,
				MeleeDefense = 0,
				RangedDefense = 30,
				Initiative = 110,
			}
		);

		// scripts/entity/tactical/humans/rf_marshal
		::Reforged.Entities.editEntity("RF_Marshal",	// Noble Marshal
			{
				Cost = 60,
				Strength = 60,
				HD_FormationRole = ::Hardened.Deployment.FormationRole.Center,
			},
			{
				XP = 600 * ::Hardened.Global.FactionExperience.Nobles,
				ActionPoints = 9,
				Hitpoints = 150,
				Bravery = 120,
				Stamina = 140,
				MeleeSkill = 85,
				RangedSkill = 60,
				MeleeDefense = 10,
				RangedDefense = 50,
				Initiative = 120,
			}
		);
	}

	{	// Knights
		// scripts/entity/tactical/humans/knight
		::Reforged.Entities.editEntity("Knight",	// Noble Knight
			{
				Cost = 70,
				Strength = 70,
				Variant = 5,		// Vanilla: 2
				HD_FormationRole = ::Hardened.Deployment.FormationRole.Center,
			},
			{
				XP = 700 * ::Hardened.Global.FactionExperience.Nobles,
				ActionPoints = 9,
				Hitpoints = 150,
				Bravery = 70,
				Stamina = 150,
				MeleeSkill = 95,
				RangedSkill = 40,
				MeleeDefense = 30,
				RangedDefense = 10,
				Initiative = 115,
			}
		);

		// scripts/entity/tactical/humans/rf_knight_anointed
		::Reforged.Entities.editEntity("RF_KnightAnointed",	// Noble Anointed Knight
			{
				Cost = 100,
				Strength = 100,
				Variant = 10,		// Reforged: 2
				HD_FormationRole = ::Hardened.Deployment.FormationRole.Center,
			},
			{
				XP = 1000 * ::Hardened.Global.FactionExperience.Nobles,
				ActionPoints = 9,
				Hitpoints = 170,
				Bravery = 80,
				Stamina = 170,
				MeleeSkill = 100,
				RangedSkill = 40,
				MeleeDefense = 40,
				RangedDefense = 15,
				Initiative = 125,
			}
		);
	}

	{	// Elite
		// scripts/entity/tactical/humans/rf_fencer
		::Reforged.Entities.editEntity("RF_Fencer",	// Noble Fencer
			{
				Cost = 50,
				Strength = 50,
				Variant = 2,		// Reforged: 1
				HD_FormationRole = ::Hardened.Deployment.FormationRole.Flank,
			},
			{
				XP = 500 * ::Hardened.Global.FactionExperience.Nobles,
				ActionPoints = 9,
				Hitpoints = 55,
				Bravery = 70,
				Stamina = 150,
				MeleeSkill = 100,
				RangedSkill = 50,
				MeleeDefense = 20,
				RangedDefense = 10,
				Initiative = 160,
			}
		);
	}
}

// scripts/entity/tactical/humans/noble_billman
{
	// Mandatory stats
	::Const.Tactical.Actor.Billman.XP = 240 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.Billman.ActionPoints = 9;
	::Const.Tactical.Actor.Billman.Hitpoints = 70;
	::Const.Tactical.Actor.Billman.Bravery = 60;
	::Const.Tactical.Actor.Billman.Stamina = 100;
	::Const.Tactical.Actor.Billman.MeleeSkill = 75;
	::Const.Tactical.Actor.Billman.RangedSkill = 50;
	::Const.Tactical.Actor.Billman.MeleeDefense = 10;
	::Const.Tactical.Actor.Billman.RangedDefense = 10;
	::Const.Tactical.Actor.Billman.Initiative = 100;
}

// scripts/entity/tactical/humans/noble_arbalester
{
	// Mandatory stats
	::Const.Tactical.Actor.Arbalester.XP = 240 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.Arbalester.ActionPoints = 9;
	::Const.Tactical.Actor.Arbalester.Hitpoints = 70;
	::Const.Tactical.Actor.Arbalester.Bravery = 60;
	::Const.Tactical.Actor.Arbalester.Stamina = 100;
	::Const.Tactical.Actor.Arbalester.MeleeSkill = 55;
	::Const.Tactical.Actor.Arbalester.RangedSkill = 75;
	::Const.Tactical.Actor.Arbalester.MeleeDefense = 0;
	::Const.Tactical.Actor.Arbalester.RangedDefense = 10;
	::Const.Tactical.Actor.Arbalester.Initiative = 110;

	// Optional Stats
	::Const.Tactical.Actor.Arbalester.Vision <- 8;			// Vanilla: 7
}

// scripts/entity/tactical/humans/noble_footman
{
	// Mandatory stats
	::Const.Tactical.Actor.Footman.XP = 240 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.Footman.ActionPoints = 9;
	::Const.Tactical.Actor.Footman.Hitpoints = 85;
	::Const.Tactical.Actor.Footman.Bravery = 65;
	::Const.Tactical.Actor.Footman.Stamina = 120;
	::Const.Tactical.Actor.Footman.MeleeSkill = 70;
	::Const.Tactical.Actor.Footman.RangedSkill = 50;
	::Const.Tactical.Actor.Footman.MeleeDefense = 20;
	::Const.Tactical.Actor.Footman.RangedDefense = 10;
	::Const.Tactical.Actor.Footman.Initiative = 110;
}

// scripts/entity/tactical/humans/rf_squire
{
	// Mandatory stats
	::Const.Tactical.Actor.RF_Squire.XP = 350 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.RF_Squire.ActionPoints = 9;
	::Const.Tactical.Actor.RF_Squire.Hitpoints = 70;
	::Const.Tactical.Actor.RF_Squire.Bravery = 60;
	::Const.Tactical.Actor.RF_Squire.Stamina = 120;
	::Const.Tactical.Actor.RF_Squire.MeleeSkill = 70;
	::Const.Tactical.Actor.RF_Squire.RangedSkill = 50;
	::Const.Tactical.Actor.RF_Squire.MeleeDefense = 10;
	::Const.Tactical.Actor.RF_Squire.RangedDefense = 15;
	::Const.Tactical.Actor.RF_Squire.Initiative = 120;
}

// scripts/entity/tactical/humans/standard_bearer
{
	// Mandatory stats
	::Const.Tactical.Actor.StandardBearer.XP = 300 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.StandardBearer.ActionPoints = 9;
	::Const.Tactical.Actor.StandardBearer.Hitpoints = 70;
	::Const.Tactical.Actor.StandardBearer.Bravery = 110;
	::Const.Tactical.Actor.StandardBearer.Stamina = 115;
	::Const.Tactical.Actor.StandardBearer.MeleeSkill = 65;
	::Const.Tactical.Actor.StandardBearer.RangedSkill = 40;
	::Const.Tactical.Actor.StandardBearer.MeleeDefense = 10;
	::Const.Tactical.Actor.StandardBearer.RangedDefense = 10;
	::Const.Tactical.Actor.StandardBearer.Initiative = 105;
}

// scripts/entity/tactical/humans/rf_arbalester_heavy
{
	// Mandatory stats
	::Const.Tactical.Actor.RF_ArbalesterHeavy.XP = 400 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.ActionPoints = 9;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.Hitpoints = 80;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.Bravery = 60;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.Stamina = 110;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.MeleeSkill = 55;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.RangedSkill = 75;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.MeleeDefense = 0;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.RangedDefense = 15;
	::Const.Tactical.Actor.RF_ArbalesterHeavy.Initiative = 120;

	// Optional Stats
	::Const.Tactical.Actor.RF_ArbalesterHeavy.Vision <- 8;
}

// scripts/entity/tactical/humans/rf_billman_heavy
{
	// Mandatory stats
	::Const.Tactical.Actor.RF_BillmanHeavy.XP = 400 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.RF_BillmanHeavy.ActionPoints = 9;
	::Const.Tactical.Actor.RF_BillmanHeavy.Hitpoints = 80;
	::Const.Tactical.Actor.RF_BillmanHeavy.Bravery = 70;
	::Const.Tactical.Actor.RF_BillmanHeavy.Stamina = 120;
	::Const.Tactical.Actor.RF_BillmanHeavy.MeleeSkill = 85;
	::Const.Tactical.Actor.RF_BillmanHeavy.RangedSkill = 50;
	::Const.Tactical.Actor.RF_BillmanHeavy.MeleeDefense = 15;
	::Const.Tactical.Actor.RF_BillmanHeavy.RangedDefense = 15;
	::Const.Tactical.Actor.RF_BillmanHeavy.Initiative = 110;
}

// scripts/entity/tactical/humans/rf_footman_heavy
{
	// Mandatory stats
	::Const.Tactical.Actor.RF_FootmanHeavy.XP = 400 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.RF_FootmanHeavy.ActionPoints = 9;
	::Const.Tactical.Actor.RF_FootmanHeavy.Hitpoints = 100;
	::Const.Tactical.Actor.RF_FootmanHeavy.Bravery = 75;
	::Const.Tactical.Actor.RF_FootmanHeavy.Stamina = 150;
	::Const.Tactical.Actor.RF_FootmanHeavy.MeleeSkill = 75;
	::Const.Tactical.Actor.RF_FootmanHeavy.RangedSkill = 50;
	::Const.Tactical.Actor.RF_FootmanHeavy.MeleeDefense = 30;
	::Const.Tactical.Actor.RF_FootmanHeavy.RangedDefense = 20;
	::Const.Tactical.Actor.RF_FootmanHeavy.Initiative = 120;
}

// scripts/entity/tactical/humans/noble_greatsword
{
	// Mandatory stats
	::Const.Tactical.Actor.Greatsword.XP = 500 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.Greatsword.ActionPoints = 9;
	::Const.Tactical.Actor.Greatsword.Hitpoints = 90;
	::Const.Tactical.Actor.Greatsword.Bravery = 70;
	::Const.Tactical.Actor.Greatsword.Stamina = 150;
	::Const.Tactical.Actor.Greatsword.MeleeSkill = 90;
	::Const.Tactical.Actor.Greatsword.RangedSkill = 40;
	::Const.Tactical.Actor.Greatsword.MeleeDefense = 25;
	::Const.Tactical.Actor.Greatsword.RangedDefense = 15;
	::Const.Tactical.Actor.Greatsword.Initiative = 115;
}

// scripts/entity/tactical/humans/man_at_arms
::Reforged.Entities.editEntity("ManAtArms",
	{
		Cost = 50, 		// Vanilla: 25; Reforged: 30
		Strength = 50, 	// Vanilla: 30; Reforged: 35
		Variant = 2,	// Reforged: 1
	},
	{
		XP = 500 * ::Hardened.Global.FactionExperience.Nobles, // Vanilla: 250; Reforged: 400
		Hitpoints = 100,	// Vanilla: 90; Reforged: 85
		Bravery = 70,		// Reforged: 70
		Stamina = 150,		// Vanilla: 120; Reforged: 130
		MeleeSkill = 85,	// Vanilla: 70; Reforged: 85
		RangedSkill = 50,	// Reforged: 50
		MeleeDefense = 30,	// Vanilla: 10; Reforged: 20
		RangedDefense = 20,	// Vanilla: 5; Reforged: 0
		Initiative = 110,	// Reforged: 110
	}
);

// scripts/entity/tactical/humans/rf_herald
{
	// Mandatory stats
	::Const.Tactical.Actor.RF_Herald.XP = 450 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.RF_Herald.ActionPoints = 9;
	::Const.Tactical.Actor.RF_Herald.Hitpoints = 80;
	::Const.Tactical.Actor.RF_Herald.Bravery = 150;
	::Const.Tactical.Actor.RF_Herald.Stamina = 125;
	::Const.Tactical.Actor.RF_Herald.MeleeSkill = 75;
	::Const.Tactical.Actor.RF_Herald.RangedSkill = 50;
	::Const.Tactical.Actor.RF_Herald.MeleeDefense = 20;
	::Const.Tactical.Actor.RF_Herald.RangedDefense = 20;
	::Const.Tactical.Actor.RF_Herald.Initiative = 115;
}

// scripts/entity/tactical/humans/rf_heralds_bodyguard
{
	// Mandatory stats
	::Const.Tactical.Actor.RF_HeraldsBodyguard.XP = 450 * ::Hardened.Global.FactionExperience.Nobles;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.ActionPoints = 9;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.Hitpoints = 120;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.Bravery = 90;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.Stamina = 140;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.MeleeSkill = 75;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.RangedSkill = 60;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.MeleeDefense = 15;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.RangedDefense = 0;
	::Const.Tactical.Actor.RF_HeraldsBodyguard.Initiative = 130;
}
