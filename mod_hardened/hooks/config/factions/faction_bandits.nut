{	// Balanced
	// scripts/entity/tactical/enemies/bandit_thug
	::Reforged.Entities.editEntity("BanditThug",
		{
			Cost = 10, 		// Reforged: 9; Vanilla: 9
			Strength = 10, 	// Reforged: 9; Vanilla: 9
		},
		{
			XP = 100 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 120; Vanilla 150
			Hitpoints = 55, // Reforged: 55
			Bravery = 40, // Reforged: 40
			Stamina = 100, // Reforged: 95
			MeleeSkill = 55, // Reforged: 55
			RangedSkill = 40, // Reforged: 45
			MeleeDefense = 5,	// Reforged: 0
			RangedDefense = 0, // Reforged: 0
			Initiative = 100,	// Reforged: 95
		}
	);

	// scripts/entity/tactical/enemies/rf_bandit_pillager
	::Reforged.Entities.editEntity("RF_BanditPillager",
		{
			Cost = 16, 		// Reforged: 18
			Strength = 16, 	// Reforged: 18
		},
		{
			XP = 160 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 120; Vanilla 150
			Hitpoints = 65, // Reforged: 75
			Bravery = 50, // Reforged: 50
			Stamina = 115, // Reforged: 115
			MeleeSkill = 65, // Reforged: 65
			RangedSkill = 55, // Reforged: 55
			MeleeDefense = 5,	// Reforged: 10
			RangedDefense = 0, // Reforged: 0
			Initiative = 100,	// Reforged: 105
		}
	);

	// scripts/entity/tactical/enemies/bandit_raider
	::Reforged.Entities.editEntity("BanditRaider",
		{
			Cost = 24, 		// Reforged: 22; Vanilla: 20
			Strength = 24, 	// Reforged: 28; Vanilla: 20
		},
		{
			XP = 240 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 250; Vanilla 250
			Hitpoints = 75, // Reforged: 80; Vanilla: 75
			Bravery = 60, // Reforged: 60; Vanilla: 55
			Stamina = 125, // Reforged: 125
			MeleeSkill = 75, // Reforged: 72
			RangedSkill = 60, // Reforged: 60
			MeleeDefense = 10,	// Reforged: 10
			RangedDefense = 0, // Reforged: 0
			Initiative = 110,	// Reforged: 110; Vanilla: 115
		}
	);

	// scripts/entity/tactical/enemies/bandit_marauder
	::Reforged.Entities.editEntity("BanditMarauder",
		{
			Cost = 35, 		// Vanilla: 22; Reforged: 26
			Strength = 35, 	// Vanilla: 28; Reforged: 36
		},
		{
			XP = 350 * ::Hardened.Global.FactionExperience.Brigands, // Vanilla: 350; Reforged: 300
			Hitpoints = 85,		// Reforged: 85
			Bravery = 70,		// Reforged: 70
			Stamina = 130,		// Reforged: 130
			MeleeSkill = 85,	// Vanilla: 75; Reforged: 80
			RangedSkill = 65,	// Reforged: 65
			MeleeDefense = 15,	// Reforged: 15
			RangedDefense = 0,	// Vanilla: 10; Reforged: 0
			Initiative = 110,	// Reforged: 115
		}
	);
}

{	// Ranged
	// scripts/entity/tactical/enemies/bandit_marksman
	::Reforged.Entities.editEntity("BanditPoacher",
		null,	// In Vanilla the BanditPoacher spawnlist entry is called "BanditMarksmanLOW", so we cant adjust those stats here
		{
			XP = 120 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 150; Vanilla 175
			Hitpoints = 55, // Reforged: 55; Vanilla: 60
			Bravery = 40, // Reforged: 40
			Stamina = 80, // Reforged: 95
			MeleeSkill = 40, // Reforged: 50
			RangedSkill = 60, // Reforged: 50
			MeleeDefense = 0,	// Reforged: 0
			RangedDefense = 5, // Reforged: 5
			Initiative = 80,	// Reforged: 95
			Vision = 8,		// Reforged: 7
		}
	);

	// scripts/entity/tactical/enemies/bandit_poacher
	::Reforged.Entities.editEntity("BanditMarksmanLOW",
		{
			Cost = 12, 		// Reforged: 9; Vanilla: 9
			Strength = 12, 	// Reforged: 9; Vanilla: 9
		}
	);

	// scripts/entity/tactical/enemies/bandit_marksman
	::Reforged.Entities.editEntity("BanditMarksman",
		{
			Cost = 20, 		// Reforged: 18; Vanilla: 15
			Strength = 20, 	// Reforged: 18; Vanilla: 15
		},
		{
			XP = 200 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 225; Vanilla 225
			Hitpoints = 65, // Reforged: 60; Vanilla: 60
			Bravery = 50, // Reforged: 50; Vanilla 50
			Stamina = 115, // Reforged: 105; Vanilla: 115
			MeleeSkill = 50, // Reforged: 50; Vanilla 50
			RangedSkill = 65, // Reforged: 70; Vanilla 60
			MeleeDefense = 5,	// Reforged: 0
			RangedDefense = 15, // Reforged: 10; Vanilla 10
			Initiative = 100,	// Reforged: 110
			Vision = 8,		// Reforged: 7
		}
	);

	// scripts/entity/tactical/enemies/rf_bandit_sharpshooter
	::Reforged.Entities.editEntity("RF_BanditSharpshooter",
		{
			Cost = 35, 		// Reforged: 30
			Strength = 35, 	// Reforged: 30
		},
		{
			XP = 350 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 275
			Hitpoints = 70, // Reforged: 65
			Bravery = 55, // Reforged: 55
			Stamina = 130, // Reforged: 115
			MeleeSkill = 60, // Reforged: 55
			RangedSkill = 80, // Reforged: 70
			MeleeDefense = 10,	// Reforged: 5
			RangedDefense = 25, // Reforged: 15
			Initiative = 100,	// Reforged: 115
			Vision = 8,		// Reforged: 7
		}
	);
}

{	// Tough
	// scripts/entity/tactical/enemies/rf_bandit_pillager_tough
	::Reforged.Entities.editEntity("RF_BanditPillagerTough",
		{
			Cost = 18, 		// Reforged: 18
			Strength = 18, 	// Reforged: 20
		},
		{
			XP = 180 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 200
			Hitpoints = 110, // Reforged: 110
			Bravery = 60, // Reforged: 60
			Stamina = 120, // Reforged: 115
			MeleeSkill = 65, // Reforged: 65
			RangedSkill = 25, // Reforged: 45
			MeleeDefense = 5,	// Reforged: 0
			RangedDefense = 0, // Reforged: 0
			Initiative = 60,	// Reforged: 70
		}
	);

	// scripts/entity/tactical/enemies/rf_bandit_raider_tough
	::Reforged.Entities.editEntity("RF_BanditRaiderTough",
		{
			Cost = 27, 		// Reforged: 22
			Strength = 27, 	// Reforged: 28
		},
		{
			XP = 270 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 250
			Hitpoints = 130, // Reforged: 130
			Bravery = 70, // Reforged: 70
			Stamina = 120, // Reforged: 115
			MeleeSkill = 75, // Reforged: 72
			RangedSkill = 25, // Reforged: 45
			MeleeDefense = 10,	// Reforged: 5
			RangedDefense = 0, // Reforged: 0
			Initiative = 70,	// Reforged: 75
		}
	);

	// scripts/entity/tactical/enemies/rf_bandit_marauder_tough
	::Reforged.Entities.editEntity("RF_BanditMarauderTough",
		{
			Cost = 40, 		// Reforged: 26
			Strength = 40, 	// Reforged: 36
			Variant = 2,	// Brigand Marauder can now produce Champions
			NameList = ::Const.Strings.HD_BanditMarauderTitles,
			TitleList = null,
		},
		{
			XP = 400 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 300
			Hitpoints = 150, // Reforged: 150
			Bravery = 80, // Reforged: 80
			Stamina = 140, // Reforged: 125
			MeleeSkill = 80, // Reforged: 85
			RangedSkill = 25, // Reforged: 45
			MeleeDefense = 15,	// Reforged: 10
			RangedDefense = 0, // Reforged: 0
			Initiative = 70,	// Reforged: 80
		}
	);
}

{	// Fast
	// scripts/entity/tactical/enemies/rf_bandit_vandal
	::Reforged.Entities.editEntity("RF_BanditVandal",	// Brigand Scoundrel
		{
			Cost = 18, 		// Reforged: 18
			Strength = 18, 	// Reforged: 20
			Row = 1,		// Reforged: 0
		},
		{
			XP = 180 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 200
			Hitpoints = 60, // Reforged: 60
			Bravery = 40, // Reforged: 45
			Stamina = 100, // Reforged: 100
			MeleeSkill = 65, // Reforged: 65
			RangedSkill = 60, // Reforged: 55
			MeleeDefense = 0,	// Reforged: 0
			RangedDefense = 0, // Reforged: 0
			Initiative = 120,	// Reforged: 110
			Vision = 8,			// Reforged: 7
		}
	);

	// scripts/entity/tactical/enemies/rf_bandit_outlaw
	::Reforged.Entities.editEntity("RF_BanditOutlaw",	// Brigand Robber
		{
			Cost = 27, 		// Reforged: 22
			Strength = 27, 	// Reforged: 28
			Row = 1,		// Reforged: 0
		},
		{
			XP = 270 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 250
			Hitpoints = 65, // Reforged: 70
			Bravery = 50, // Reforged: 55
			Stamina = 110, // Reforged: 110
			MeleeSkill = 75, // Reforged: 72
			RangedSkill = 70, // Reforged: 60
			MeleeDefense = 0,	// Reforged: 10
			RangedDefense = 0, // Reforged: 5
			Initiative = 130,	// Reforged: 125
			Vision = 8,			// Reforged: 7
		}
	);

	// scripts/entity/tactical/enemies/rf_bandit_highwayman
	::Reforged.Entities.editEntity("RF_BanditHighwayman",	// Now called // Brigand Killer
		{
			Cost = 40, 		// Reforged: 26
			Strength = 40, 	// Reforged: 36
			Row = 1,		// Reforged: 0
			Variant = 2,	// Brigand Killer can now produce Champions
			NameList = ::Const.Strings.HD_BanditKillerTitles,
			TitleList = null,
		},
		{
			XP = 400 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 300
			Hitpoints = 70, // Reforged: 70
			Bravery = 60, // Reforged: 60
			Stamina = 120, // Reforged: 120
			MeleeSkill = 80, // Reforged: 80
			RangedSkill = 80, // Reforged: 70
			MeleeDefense = 10,	// Reforged: 15
			RangedDefense = 10, // Reforged: 10
			Initiative = 140,	// Reforged: 130
			Vision = 8,			// Reforged: 7
		}
	);
}

{	// Leader
	// scripts/entity/tactical/enemies/bandit_leader
	::Reforged.Entities.editEntity("BanditLeader",	// Brigand Leader
		{
			Cost = 50,
			Strength = 50,
			Variant = 5,		// Reforged: 1
			HD_FormationRole = ::Hardened.Deployment.FormationRole.Center,
		},
		{
			XP = 500 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 400
			Hitpoints = 120, 	// Reforged: 100
			Bravery = 100, 		// Reforged: 80
			Stamina = 150, 		// Reforged: 130
			MeleeSkill = 80, 	// Reforged: 80
			RangedSkill = 45, 	// Reforged: 45
			MeleeDefense = 20,	// Reforged: 20
			RangedDefense = 15, // Reforged: 5
			Initiative = 125,	// Reforged: 125
		}
	);
	::Const.EntityIcon[::Const.EntityType.BanditLeader] = "bandit_marauder_orientation";

	// scripts/entity/tactical/enemies/rf_bandit_baron
	::Reforged.Entities.editEntity("RF_BanditBaron",	// Brigand Baron
		{
			Cost = 80,
			Strength = 80,
			Variant = 10,		// Reforged: 1
			HD_FormationRole = ::Hardened.Deployment.FormationRole.Center,
		},
		{
			XP = 800 * ::Hardened.Global.FactionExperience.Brigands, // Reforged: 500
			Hitpoints = 150, 	// Reforged: 120
			Bravery = 130, 		// Reforged: 100
			Stamina = 180, 		// Reforged: 150
			MeleeSkill = 100, 	// Reforged: 90
			RangedSkill = 45, 	// Reforged: 45
			MeleeDefense = 30,	// Reforged: 30
			RangedDefense = 30, // Reforged: 0
			Initiative = 125,	// Reforged: 125
		}
	);
}

{	// Dogs
	// scripts/entity/tactical/enemies/wardog
	::Reforged.Entities.editEntity("Wardog",	// Wardog
		{
			Cost = 8,
			Strength = 8,
			HD_FormationRole = ::Hardened.Deployment.FormationRole.Flank,
		},
		// scripts/entity/tactical/enemies/wardog
		// scripts/entity/tactical/enemies/armored_wardog
		{
			XP = 80,				// Vanilla: 75
			ActionPoints = 12,
			Hitpoints = 50,
			Bravery = 50,			// Vanilla: 40
			Stamina = 130,
			MeleeSkill = 40,		// Vanilla: 50
			RangedSkill = 0,
			MeleeDefense = 25,	// Vanilla: 20
			RangedDefense = 25,
			Initiative = 130,
			Vision = 5,			// Vanilla: 7
			Reach = 2,
		}
	);

	// scripts/entity/tactical/enemies/armored_wardog
	::Reforged.Entities.editEntity("ArmoredWardog",	// Armored Wardog
		{
			Cost = 12,
			Strength = 12,
			HD_FormationRole = ::Hardened.Deployment.FormationRole.Flank,
		}
	);

	// scripts/entity/tactical/warhound
	// scripts/entity/tactical/armored_warhound
	::Reforged.Entities.editEntity("Warhound",	// Warhound
		{
			Cost = 10,
			Strength = 10,
			HD_FormationRole = ::Hardened.Deployment.FormationRole.Flank,
		},
		{
			XP = 100,
			ActionPoints = 10,	// Vanilla: 11
			Hitpoints = 70,
			Bravery = 50,
			Stamina = 140,
			MeleeSkill = 50,	// Vanilla: 55
			RangedSkill = 0,
			MeleeDefense = 20,
			RangedDefense = 20,
			Initiative = 100,	// Vanilla: 110
			Vision = 5,		// Vanilla: 7
			Reach = 2,
		}
	);
}
