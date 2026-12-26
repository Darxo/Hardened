// Prevent a tooltip about the now deleted skill "Hook Shield" from being added
// Prevent onTurnStart logic related to shield sergeant perk
::Hardened.snipeHook("scripts/skills/effects/shieldwall_effect", "mod_reforged");

// Remove reforged shield sergeant effects
// Prevent a tooltip about the now deleted skill "Hook Shield" from being added
// Prevent a tooltip about the fatigue mechanic from being added
::Hardened.snipeHook("scripts/skills/actives/shieldwall", "mod_reforged");

// Completely Revert Reforged Double Grip rework
::Hardened.snipeHook("scripts/skills/special/double_grip", "mod_reforged");

// Reverse Charm Rework
::Hardened.snipeHook("scripts/skills/actives/charm_skill", "mod_reforged");

// Completely Revert Modular Vanilla Handgonne Reload Hook: Remove hard-coded AP discount as that is now moved into the crossbow perk
::Hardened.snipeHook("scripts/skills/actives/reload_handgonne_skill", "mod_modular_vanilla");

// Completely Revert Reforged changes to the militia scenario (Adding Militia Perk Group to everyone)
::Hardened.snipeHook("scripts/scenarios/world/militia_scenario", "mod_reforged");

// Completely Revert Reforged changes to the militia scenario (Adding Militia Perk Group to everyone)
::Hardened.snipeHook("scripts/scenarios/world/beast_hunters_scenario", "mod_reforged");

// Completely Revert Reforged additions of legendary rumors. We implement them in a less hacky way
::Hardened.snipeHook("scripts/entity/world/settlements/buildings/tavern_building", "mod_reforged");

// Perks
{
	// Completely Revert Reforged Footwork additions (sprint skill)
	::Hardened.snipeHook("scripts/skills/perks/perk_footwork", "mod_reforged");

	// Completely Revert Reforged Quickhands nerf
	::Hardened.snipeHook("scripts/skills/perks/perk_quick_hands", "mod_reforged");

	// Completely Revert Reforged Cleaver Mastery Hook: Remove bloodlust perk, remove extra bleed stack
	::Hardened.snipeHook("scripts/skills/perks/perk_mastery_cleaver", "mod_reforged");

	// Completely Revert Reforged Hammer Mastery Hook: Remove dented armor effect, remove pummel skill
	::Hardened.snipeHook("scripts/skills/perks/perk_mastery_hammer", "mod_reforged");

	// Completely Revert Reforged Spear Mastery Hook: Remove free spear attack
	::Hardened.snipeHook("scripts/skills/perks/perk_mastery_spear", "mod_reforged");

	// Completely Revert Reforged damage bonus and special hit effects for throwing attacks
	::Hardened.snipeHook("scripts/skills/perks/perk_mastery_throwing", "mod_reforged");
}

// Items
{
	// Revert Reforged tooltip about double grip being activated
	::Hardened.snipeHook("scripts/items/shields/buckler_shield", "mod_reforged");
}

// Retinue
{
	// Completely Revert Reforged Lookout addition (faster scouting of hidden garrisons), because we disable that feature
	::Hardened.snipeHook("scripts/retinue/followers/lookout_follower", "mod_reforged");
}
