// This is loaded AFTER perk_defs.nut is loaded

// This must happen in FirstWorldInit, because Nested Tooltips requires all hooks to be complete, before BB Objects are instantiated
// In by using things like [$ $| ... ], we instantiate objects while generating perk descriptions

local adjustedDescriptions = [
	// Vanilla Perks
	{
		ID = "perk.adrenaline",
		Key = "Adrenaline",
		Description = ::UPD.getDescription({
			Fluff = "Feel the adrenaline rushing through your veins!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+adrenaline_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.anticipation",
		Key = "Anticipation",
		Description = ::UPD.getDescription({
			Fluff = "I saw these coming!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Take less Damage from the first " + ::MSU.Text.colorPositive(2) + " Attacks you, or your shield receive each battle",
					"This reduction is a percentage equal to your current [$ $|Concept.RangeDefense] plus an additional " + ::MSU.Text.colorPositive("10%") + " for each tile between the attacker and you",
				],
			}],
		}),
	},
	{
		ID = "perk.backstabber",
		Key = "Backstabber",
		Description = ::UPD.getDescription({
			Fluff = "Honor doesn\'t win you fights, stabbing the enemy where it hurts does.",
	 		Effects = [{
 				Type = ::UPD.EffectType.Passive,
 				Description = [
					"Gain " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance] for every character [surrounding|Concept.Surrounding] your target, except the first one",
				],
 			}],
	 	}),
	},
	{
		ID = "perk.bags_and_belts",
		Key = "BagsAndBelts",
		Description = ::UPD.getDescription({
			Fluff = "Preparedness is the key to victory.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Unlock two extra [$ $|Concept.BagSlots].",
					"Items placed in [bags|Concept.BagSlots] no longer apply a penalty to [Stamina|Concept.MaximumFatigue]",
				],
			}],
		}),
	},
	{
		ID = "perk.battle_flow",
		Key = "BattleFlow",
		Description = ::UPD.getDescription({
			Fluff = "On to the next!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round], killing an enemy recovers [Fatigue|Concept.Fatigue] equal to " + ::MSU.Text.colorPositive("15%") + " of your [Stamina|Concept.MaximumFatigue]",
				],
			}],
		}),
	},
	{
		ID = "perk.battle_forged",
		Key = "BattleForged",
		Description = ::UPD.getDescription({
			Fluff = "Specialize in heavy armor!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Take " + ::MSU.Text.colorPositive("1%") + " less Armor Damage from Attacks for every " + ::MSU.Text.colorPositive("20") + " current combined Body Armor and Helmet condition",
				],
			}],
		}),
	},
	{
		ID = "perk.berserk",
		Key = "Berserk",
		Description = ::UPD.getDescription({
			Fluff = "RAAARGH!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round], when you kill an enemy, recover " + ::MSU.Text.colorPositive("4") + " [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.bullseye",
		Key = "Bullseye",
		Description = ::UPD.getDescription({
			Fluff = "An open shot is all you need!",
			Requirement = "Non-AoE Ranged Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+20%") + " [$ $|Concept.ArmorPenetration] against targets who are not [in Cover|Concept.Cover]",
				],
			}],
		}),
	},
	{
		ID = "perk.brawny",
		Key = "Brawny",
		Description = ::UPD.getDescription({
			Fluff = "Wear your armor like a tortoise wears its shell.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					::MSU.Text.colorPositive("30%") + " less [Stamina|Concept.MaximumFatigue] penalty from your Body Armor and Helmet [$ $|Concept.Weight]",
				],
			}],
		}),
	},
	{
		ID = "perk.colossus",
		Key = "Colossus",
		Description = ::UPD.getDescription({
			Fluff = "Bring it on!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+15") + " [$ $|Concept.Hitpoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.coup_de_grace",
		Key = "CoupDeGrace",
		Description = ::UPD.getDescription({
			Fluff = "\'Off with their heads!\'",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("20%") + " more Damage against [injured|Concept.InjuryTemporary] or [rooted|Concept.Rooted] characters",
				]
			}]
		})
	},
	{
		ID = "perk.crippling_strikes",
		Key = "CripplingStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Make sure to give it a nice twist when it\'s in there!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Become " + ::MSU.Text.colorPositive("50%") + " more effective at inflicting [Injuries|Concept.Injury]",
				],
			}],
		}),
	},
	{
		ID = "perk.dodge",
		Key = "Dodge",
		Description = ::UPD.getDescription({
			Fluff = "Too fast for you!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"For each empty adjacent tile, gain " + ::MSU.Text.colorPositive("5%") + " of your current [$ $|Concept.Initiative] as a bonus to [$ $|Concept.MeleeDefense] and [$ $|Concept.RangeDefense]",
				],
			}],
		}),
	},
	{
		ID = "perk.duelist",
		Key = "Duelist",
		Description = ::UPD.getDescription({
			Fluff = "One by one!",
			Requirement = "One-Handed Melee Weapon",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"While adjacent to at most 1 enemy, gain "  + ::MSU.Text.colorPositive("+2") + " [Reach|Concept.Reach] and " + ::MSU.Text.colorPositive("+30%") + " [$ $|Concept.ArmorPenetration]",
					"While adjacent to exactly 2 enemies, gain "  + ::MSU.Text.colorPositive("+1") + " [Reach|Concept.Reach] and " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.ArmorPenetration]",
				],
			}],
		}),
	},
	{
		ID = "perk.fortified_mind",
		Key = "FortifiedMind",
		Description = ::UPD.getDescription({
			Fluff = "An iron will is not swayed from the true path easily",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+25") + " [$ $|Concept.Bravery]",
					"Lose [$ $|Concept.Bravery] equal to the [$ $|Concept.Weight] of your Helmet",
				],
			}],
		}),
	},
	{
		ID = "perk.footwork",
		Key = "Footwork",
		Description = ::UPD.getDescription({
			Fluff = "Slip right from an opponent\'s grasp!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+footwork]",
				],
			}],
		}),
	},
	{
		ID = "perk.gifted",
		Key = "Gifted",
		Description = ::UPD.getDescription({
			Fluff = "Mercenary life comes easy when you\'re naturally gifted.",
			Effects = [{
				Type = ::UPD.EffectType.OneTimeEffect,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("1") + " [$ $|Concept.LevelUp] with maximum rolls but ignoring [$ $|Concept.Talent]",
				],
			}],
			Footer = ::MSU.Text.colorNegative("This perk cannot be refunded."),
		}),
	},
	{
		ID = "perk.hold_out",
		Key = "HoldOut",
		Description = ::UPD.getDescription({
			Fluff = "Keep it together!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Negative [status effects|Concept.StatusEffect] on you last " + ::MSU.Text.colorPositive(-1) + " [turn|Concept.Turn] (to a minimum of 1)",
					"Whenever [$ $|Concept.Stunned] expires on you, become immune to being [$ $|Concept.Stunned] until the start of your next [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.inspiring_presence",
		Key = "InspiringPresence",
		Description = ::UPD.getDescription({
			Fluff = "Standing next to a company\'s leader figure inspires your men to go beyond their limits!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Have " + ::MSU.Text.colorNegative("10%") + " less [$ $|Concept.Bravery]",
					"At the start of each [round|Concept.Round] every adjacent ally from your company, with less [$ $|Concept.Bravery] than you, gains [$ $|Skill+hd_inspiring_presence_buff_effect] if they are adjacent to an enemy",
					"Does not affect [$ $|Concept.Stunned] or [fleeing|Skill+hd_dummy_morale_state_fleeing] allies.",
				],
			}],
		}),
	},
	{
		ID = "perk.lone_wolf",
		Key = "LoneWolf",
		Description = ::UPD.getDescription({
			Fluff = "I work best alone.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"When no members of your faction are within 2 tiles of distance from you, gain " + ::MSU.Text.colorPositive("15%") + " more [$ $|Concept.MeleeSkill], [$ $|Concept.RangeSkill], [$ $|Concept.MeleeDefense], [$ $|Concept.RangeDefense] and [$ $|Concept.Bravery]",
				],
			}]
		})
	},
	{
		ID = "perk.nimble",
		Key = "Nimble",
		Description = ::UPD.getDescription({
			Fluff = "Specialize in light armor! By nimbly dodging or deflecting blows, convert any hits to glancing hits",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Take " + ::MSU.Text.colorPositive("60%") + " less [Hitpoint|Concept.Hitpoints] Damage from Attacks",
					"Take more Armor Damage equal to the combined [$ $|Concept.Weight] of your Body Armor and Helmet as a percentage",
				],
			}],
		}),
	},
	{
		ID = "perk.nine_lives",
		Key = "NineLives",
		Description = ::UPD.getDescription({
			Fluff = "Slip past death by sheer instinct!",
	 		Effects = [{
 				Type = ::UPD.EffectType.Passive,
 				Description = [
					"Survive the first time you would receive fatal damage each battle and recover " + ::MSU.Text.colorPositive("11-15") + " [$ $|Concept.Hitpoints]",
					"When receiving fatal damage, remove all damage over time effects from you",
				]
 			}]
	 	}),
	},
	{
		ID = "perk.overwhelm",
		Key = "Overwhelm",
		Description = ::UPD.getDescription({
			Fluff = "Prevent the enemy from attacking effectively by overwhelming them with your attacks!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Attacks against anyone who has not started their [turn|Concept.Turn] yet in the current [round|Concept.Round] apply 1 stack of [$ $|Skill+overwhelmed_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.axe",
		Key = "SpecAxe",
		Description = ::UPD.getDescription({
			Fluff = "Master combat with axes and destroying shields",
			Requirement = "Axe",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Axe Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"[$ $|Skill+round_swing] gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
						"[$ $|Skill+split_shield] applies [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+hd_bearded_blade_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.bow",
		Key = "SpecBow",
		Description = ::UPD.getDescription({
			Fluff = "Master the art of archery and pelting your opponents with arrows from afar.",
			Requirement = "Bow",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Bow Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"Bow Ranged Attacks have " + ::MSU.Text.colorPositive("+1") + " Range",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_arrow_to_the_knee_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.cleaver",
		Key = "SpecCleaver",
		Description = ::UPD.getDescription({
			Fluff = "Master cleavers and fight with a bloodlust.",
			Requirement = "Cleaver",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Cleaver Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"[$ $|Skill+disarm_skill] gains " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
						"Deal " + ::MSU.Text.colorPositive("+50%") + " [$ $|Concept.CriticalDamage] when hitting an [$ $|Concept.Unarmed] character in the Body",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.crossbow",
		Key = "SpecCrossbow",
		Description = ::UPD.getDescription({
			Fluff = "Master crossbows and firearms, and how best to aim.",
			Requirement = "Crossbow or Firearm",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Crossbow and Firearm Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"Gain " + ::MSU.Text.colorPositive("+1") + " [Vision|Concept.SightDistance] if you wear a Helmet with a vision penalty",
						"[$ $|Skill+reload_handgonne_skill] with [Handgonnes|Item+handgonne] costs " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [Take Aim|Skill+rf_take_aim_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.dagger",
		Key = "SpecDagger",
		Description = ::UPD.getDescription({
			Fluff = "Master swift and versatile daggers",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Dagger Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+puncture] and [$ $|Skill+deathblow_skill] cost " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					"Once per [round|Concept.Round], the first use of your offhand item [weighing|Concept.Weight] less than " + ::MSU.Text.colorPositive(10) + " costs no [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.flail",
		Key = "SpecFlail",
		Description = ::UPD.getDescription({
			Fluff = "Master flails and circumvent your opponent\'s shield.",
			Requirement = "Flail",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Flail Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+lash_skill] and [$ $|Skill+hail_skill] ignore the defense bonus granted by shields but not by [$ $|Skill+shieldwall_effect]",
					"[$ $|Skill+pound] has a " + ::MSU.Text.colorPositive("50%") + " chance to apply [$ $|Skill+stunned_effect] to the target on [head hits|Concept.ChanceToHitHead]",
					"After you use a Flail Skill, gain [$ $|Skill+rf_from_all_sides_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.hammer",
		Key = "SpecHammer",
		Description = ::UPD.getDescription({
			Fluff = "Master hammers and fighting against heavily armored opponents.",
			Requirement = "Hammer",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Hammer Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"[$ $|Skill+shatter_skill] gains " + ::MSU.Text.colorPositive("+5%") + " [$ $|Concept.Hitchance]",
						::MSU.Text.colorPositive("50%") + " of the Armor Damage you deal to one body part is also dealt to the other body part",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.mace",
		Key = "SpecMace",
		Description = ::UPD.getDescription({
			Fluff = "Master maces to beat your opponents into submission, armored or not.",
			Requirement = "Mace",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Mace Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"Whenever you hit a [Staggered|Skill+staggered_effect] character, apply [$ $|Skill+dazed_effect] for " + ::MSU.Text.colorPositive(1) + " [Turn|Concept.Turn]",
						"[$ $|Skill+knock_out] and [$ $|Skill+knock_over_skill] have a " + ::MSU.Text.colorPositive("100%") + " chance to apply [$ $|Skill+stunned_effect]",
						"[$ $|Skill+strike_down_skill] [stuns|Skill+stunned_effect] the target for an additional [Turn|Concept.Turn]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.polearm",
		Key = "SpecPolearm",
		Description = ::UPD.getDescription({
			Fluff = "Master polearms and keeping the enemy at bay",
			Requirement = "Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Polearm Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+hook] and [$ $|Skill+repel] gain " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
					"Gain [Bolster|Perk+perk_rf_bolster]",
				],
			}],
		}),
	},
	{
		ID = "perk.mastery.spear",
		Key = "SpecSpear",
		Description = ::UPD.getDescription({
			Fluff = "Master fighting with spears and keeping the enemy at bay",
			Requirement = "Spear",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Spear Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"[$ $|Skill+spearwall] can be used while [Engaged in Melee|Concept.ZoneOfControl] and is no longer disabled when enemies overcome it",
						"[Reach Advantage|Concept.ReachAdvantage] grants an additional " + ::MSU.Text.colorizeMultWithText(::Reforged.Reach.ReachAdvantageMult) + " [$ $|Concept.MeleeSkill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.sword",
		Key = "SpecSword",
		Description = ::UPD.getDescription({
			Fluff = "Master the art of swordfighting and using your opponent\'s mistakes to your advantage",
			Requirement = "Sword",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Sword Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
						"[$ $|Skill+gash_skill] becomes " + ::MSU.Text.colorPositive("100%") + " more effective at inflicting [Injuries|Concept.Injury]",
						"[$ $|Skill+split] and [$ $|Skill+swing] gain " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance]",
						"Whenever you attack an enemy whose [turn|Concept.Turn] has already started, lower their [$ $|Concept.Initiative] by a stacking " + ::MSU.Text.colorNegative("15%") + " (up to " + ::MSU.Text.colorNegative("90%") + ") until the start of their next [turn|Concept.Turn]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.mastery.throwing",
		Key = "SpecThrowing",
		Description = ::UPD.getDescription({
			Fluff = "Master throwing weapons to wound or kill the enemy before they even get close",
			Requirement = "Throwable",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Throwable Skills cost " + ::MSU.Text.colorizeMultWithText(::Hardened.Global.WeaponSpecFatigueMult, {InvertColor = true}) + " [Fatigue|Concept.Fatigue]",
					"Your first Throwable Attack each [round|Concept.Round] deals " + ::MSU.Text.colorizeMultWithText(1.3) + " Damage",
					"Once per [round|Concept.Round], after you use a Throwable Attack, swapping any item becomes a free action",
				],
			}],
		}),
	},
	{
		ID = "perk.killing_frenzy",
		Key = "KillingFrenzy",
		Description = ::UPD.getDescription({
			Fluff = "Go into a killing frenzy!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("25%") + " more Damage if you killed an enemy [recently|Concept.Recently]",
				],
			}],
		}),
	},
	{
		ID = "perk.quick_hands",
		Key = "QuickHands",
		Description = ::UPD.getDescription({
			Fluff = "Fastest hands in the West.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round], swapping items, except shields, becomes a free action",
				]
			}]
		})
	},
	{
		ID = "perk.rally_the_troops",
		Key = "RallyTheTroops",
		Description = ::UPD.getDescription({
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Unlock [$ $|Skill+rally_the_troops]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.relentless",
		Key = "Relentless",
		Description = ::UPD.getDescription({
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Receive " + ::MSU.Text.colorPositive("50%") + " less [$ $|Concept.Initiative] penalty from your [Fatigue|Concept.Fatigue]",
						"Using [Wait|Concept.Wait] or [$ $|Skill+recover_skill] will no longer apply the [$ $|Skill+hd_wait_effect] debuff",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rotation",
		Key = "Rotation",
		Description = ::UPD.getDescription({
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Unlock [$ $|Skill+rotation]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.shield_expert",
		Key = "ShieldExpert",
		Description = ::UPD.getDescription({
			Fluff = "Learn to better deflect hits to the side instead of blocking them head on",
			Requirement = "Shield",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Enemies will never have [Reach Advantage|Concept.ReachAdvantage] against you",
						"Your shield takes " + ::MSU.Text.colorPositive("50%") + " less Damage up to a minimum of 1",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_cover_ally_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.steel_brow",
		Key = "SteelBrow",
		Description = ::UPD.getDescription({
			Fluff = "I can take it!",
	 		Effects = [{
 				Type = ::UPD.EffectType.Passive,
 				Description = [
					"Take no [$ $|Concept.CriticalDamage] when receiving a [hit to the head|Concept.ChanceToHitHead]",
				]
 			}]
	 	}),
	},
	{
		ID = "perk.student",	// This does not need to be the updated id
		Key = "Student",
		Description = ::UPD.getDescription({
			Fluff = "Everything can be learned if you put your mind to it",
			Effects = [{
				Type = ::UPD.EffectType.OneTimeEffect,
				Description = [
					"Gain " + ::MSU.Text.colorPositive(1) + " perk point when you reach [level|Concept.Level] 8",
				],
			}],
			Footer = ::MSU.Text.colorNegative("This perk cannot be picked if you are already level 8. This perk cannot be refunded."),
		}),
	},
	{
		ID = "perk.taunt",
		Key = "Taunt",
		Description = ::UPD.getDescription({
			Fluff = "You fight like a dairy farmer!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+taunt]",
				],
			}],
		}),
	},
	{
		ID = "perk.underdog",
		Key = "Underdog",
		Description = ::UPD.getDescription({
			Fluff = "\'I\'m used to it.\'",
	 		Effects = [{
 				Type = ::UPD.EffectType.Passive,
 				Description = [
					"Gain " + ::MSU.Text.colorPositive("+5") + " [$ $|Concept.MeleeDefense] for every enemy [surrounding|Concept.Surrounding] you, except the first one",
				],
 			}],
	 	}),
	},


	// Reforged Perks
	{
		ID = "perk.rf_angler",
		Key = "RF_Angler",
		Description = ::UPD.getDescription({
			Fluff = "Throw nets in a way that perfectly billows around your targets.",
			Requirement = "Throwing Net",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+throw_net] applies [Staggered|Skill+staggered_effect]",
						"[$ $|Skill+throw_net] gains " + ::MSU.Text.colorPositive(1) + " maximum range",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_net_pull_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_battle_fervor",
		Key = "RF_BattleFervor",
		Description = ::UPD.getDescription({
			Fluff = "It is our destiny!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Have " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.Bravery]",
					"While at Steady [Morale|Concept.Morale], gain " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.MeleeSkill], [$ $|Concept.RangeSkill], [$ $|Concept.MeleeDefense] and [$ $|Concept.RangeDefense]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bear_down",
		Key = "RF_BearDown",
		Description = ::UPD.getDescription({
			Fluff = "\'Give their \'ed a nice knock, then move in for the kill!\'",
			Requirement = "Mace",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Every [hit to the head|Concept.ChanceToHitHead] applies [$ $|Skill+dazed_effect] to your target for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn] or increases the duration of an existing [$ $|Skill+dazed_effect] by " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_between_the_ribs",
		Key = "RF_BetweenTheRibs",
		Description = ::UPD.getDescription({
			Fluff = "Striking when an enemy is distracted allows this character to aim for the vulnerable bits!",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"For every character [surrounding|Concept.Surrounding] your target, except the first one, deal " + ::MSU.Text.colorPositive("10%") + " more Damage, gain " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.ArmorPenetration] and " + ::MSU.Text.colorNegative("-10%") + " [chance to hit the head|Concept.ChanceToHitHead]"
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bestial_vigor",
		Key = "RF_BestialVigor",
		Description = ::UPD.getDescription({
			Fluff = "Time for Plan B!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+hd_backup_plan_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_blitzkrieg",
		Key = "RF_Blitzkrieg",
		Description = ::UPD.getDescription({
			Fluff = "It will be over in a flash!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+hd_blitzkrieg_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bloodlust",
		Key = "RF_Bloodlust",
		Description = ::UPD.getDescription({
			Fluff = "When surrounded by carnage, you feel revitalized and right at home!",
			Requirement = "Cleaver",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("10%") + " more Damage against [bleeding|Skill+bleeding_effect] characters",
					"Receive " + ::MSU.Text.colorPositive("10%") + " less Damage from [bleeding|Skill+bleeding_effect] characters",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bolster",
		Key = "RF_Bolster",
		Description = ::UPD.getDescription({
			Fluff = "Your battle brothers feel confident when you\'re there backing them up!",
			Requirement = "Polearm Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round], when you attack, trigger a Positive [Morale Check|Concept.MoraleCheck] for adjacent members of your company, who are not fleeing",
					"This Attack can make at most one adjacent ally [$ $|Skill+hd_dummy_morale_state_confident]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bone_breaker",
		Key = "RF_BoneBreaker",
		Description = ::UPD.getDescription({
			Fluff = "Snap, crunch, crumble. Music to your ears!",
			Requirement = "Mace Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Armor Damage you deal is treated as additional [Hitpoint|Concept.Hitpoints] Damage for purpose of inflicting [injuries|Concept.InjuryTemporary]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bully",
		Key = "RF_Bully",
		Description = ::UPD.getDescription({
			Fluff = "Did you say stop?",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("10%") + " more Damage against characters with a lower [morale|Concept.Morale] than you",
					::MSU.Text.colorPositive("+5") + " [$ $|Concept.MeleeDefense] against characters with less maximum [$ $|Concept.Hitpoints] than you",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_bulwark",
		Key = "RF_Bulwark",
		Description = ::UPD.getDescription({
			Fluff = "\'Not much to be afraid of behind a suit of plate!\'",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("5%") + " of your current combined head and body armor condition as [$ $|Concept.Bravery]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_calculated_strikes",
		Key = "RF_CalculatedStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Take your time and strike true!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("20%") + " more Damage against anyone who has not started their [turn|Concept.Turn] yet in the current [round|Concept.Round]"
					"Have " + ::MSU.Text.colorNegative("15%") + " less [$ $|Concept.Initiative]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_centurion",
		Key = "RF_Centurion",
		Description = ::UPD.getDescription({
			Fluff = "Faster!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Allied skeletons within " + ::MSU.Text.colorPositive(4) + " tiles, have [$ $|Skill+rf_centurion_command_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_cheap_trick",
		Key = "RF_CheapTrick",
		Description = ::UPD.getDescription({
			Fluff = "Fighting dirty? We call that winning.",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+rf_cheap_trick_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_command",
		Key = "RF_Command",
		Description = ::UPD.getDescription({
			Fluff = "\'You shall do it!\'",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+rf_command_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_combo",
		Key = "RF_Combo",
		Description = ::UPD.getDescription({
			Fluff = "The good ole' one-two.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"All Skills that you have not used yet this [round|Concept.Round], during your [turn|Concept.Turn], cost " + ::MSU.Text.colorPositive(-2) + " [Action Points|Concept.ActionPoints], except the first skill you use each [round|Concept.Round] during your [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_concussive_strikes",
		Key = "RF_ConcussiveStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Crush one, and watch the shockwave rattle the rest!",
			Requirement = "Mace",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever you [stun|Skill+stunned_effect] or kill an enemy, apply [$ $|Skill+dazed_effect] to all enemies adjacent to the target for " + ::MSU.Text.colorPositive(1) + " [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_death_dealer",
		Key = "RF_DeathDealer",
		Description = ::UPD.getDescription({
			Fluff = "Like wheat before a scythe!",
			Requirement = "AoE Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("5%") + " more Damage for every enemy within 2 tiles of you",
					"Whenever you use an AoE Attack, remove all [rooted|Concept.Rooted] effects from you",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_decanus",
		Key = "RF_Decanus",
		Description = ::UPD.getDescription({
			Fluff = "Fight in formation!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Allied skeletons within " + ::MSU.Text.colorPositive(3) + " tiles, have [$ $|Skill+rf_decanus_command_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_decisive",
		Key = "RF_Decisive",
		Description = ::UPD.getDescription({
			Fluff = "There is no time to wait!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain a stack whenever you end your [turn|Concept.Turn] without having used [Wait|Concept.Wait], up to a maximum of 3 stacks",
					"Have " + ::MSU.Text.colorPositive("15%") + " more [$ $|Concept.Initiative] while you have at least 1 stack",
					"Skills build up " + ::MSU.Text.colorPositive("15%") + " less [Fatigue|Concept.Fatigue] while you have at least 2 stacks",
					"Deal " + ::MSU.Text.colorPositive("15%") + " more Damage while you have 3 stacks",
					"You lose all stacks if you use [Wait|Concept.Wait]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_deep_impact",
		Key = "RF_DeepImpact",		// Now called "Breakthrough"
		Description = ::UPD.getDescription({
			Fluff = "Clear a path with every strike, claiming the ground as your own.",
			Requirement = "Hammer",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Knockback chance with [$ $|Skill+shatter_skill] is equal to your [$ $|Concept.RangeSkill] as a percentage",
						"[$ $|Skill+shatter_skill] knocks enemies back an additional tile for every " + ::MSU.Text.colorNeutral("40") + " [$ $|Concept.RangeSkill] you have",
						"Stagger chance with [$ $|Skill+shatter_skill] is equal to your [$ $|Concept.Initiative] as a percentage",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_pummel_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_discovered_talent",
		Key = "RF_DiscoveredTalent",
		Description = ::UPD.getDescription({
			Fluff = "You don\'t know where it came from, but you\'ve suddenly started excelling at everything you do!",
				Effects = [{
				Type = ::UPD.EffectType.OneTimeEffect,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("3") + " [Talent|Concept.Talent] Stars in an Attribute that has none",
					"Gain " + ::MSU.Text.colorPositive("1") + " random Fighting Style Perk Group",
				],
			}],
			Footer = ::MSU.Text.colorNegative("This perk cannot be picked while you have a pending Level-Up. This perk cannot be refunded."),
		}),
	},
	{
		ID = "perk.rf_dismantle",
		Key = "RF_Dismantle",
		Description = ::UPD.getDescription({
			Fluff = "Strip them of their protection first!",
			Requirement = "Axe",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Deal " + ::MSU.Text.colorPositive("+20%") + " Armor Damage",
					"Deal " + ::MSU.Text.colorPositive("100%") + " more Shield Damage",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_dismemberment",
		Key = "RF_Dismemberment",
		Description = ::UPD.getDescription({
			Fluff = "Welcome to the chopping block!",
			Requirement = "Axe",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"When inflicting an [injury|Concept.InjuryTemporary] with an Attack, if you meet the [threshold|Concept.InjuryThreshold] for the lowest possible [injury|Concept.InjuryTemporary], instead inflict one with the highest [threshold|Concept.InjuryThreshold]",
					"Gain " + ::MSU.Text.colorPositive("+20%") + " chance to hit the body part with the most [temporary injuries|Concept.InjuryTemporary]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_double_strike",
		Key = "RF_DoubleStrike",
		Description = ::UPD.getDescription({
			Fluff = "Here, have another!",
			Requirement = "Non-AoE Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"After a successful hit, deal " + ::MSU.Text.colorPositive("25%") + " more Damage until you miss an attack, move, [wait|Concept.Wait] or end your [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_dynamic_duo",
		Key = "RF_DynamicDuo",
		Description = ::UPD.getDescription({
			Fluff = "You\'ve learned that you fight best with a buddy to watch your back!",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"You and your Partner unlock [$ $|Skill+rf_dynamic_duo_shuffle_skill]",
						"You and your Partner gain " + ::MSU.Text.colorPositive("+20") + " [$ $|Concept.Bravery] and [$ $|Concept.Initiative] while you are adjacent to each other and there are no other members of your company adjacent to you or your partner",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_dynamic_duo_select_partner_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_en_garde",
		Key = "RF_EnGarde",
		Description = ::UPD.getDescription({
			Fluff = "You\'ve become so well-practiced with a blade that attacking and defending are done congruously!",
			Requirement = "Sword",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+10") + " [$ $|Concept.MeleeSkill] while it is not your [turn|Concept.Turn]",
					"[$ $|Skill+riposte_effect] is no longer removed when you get hit or do a counter attack",
					"Recover " + ::MSU.Text.colorPositive("1") + " [Action Point|Concept.ActionPoints] whenever an enemy misses a Melee Attack against you",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_supporter",
		Key = "RF_Supporter",
		Description = ::UPD.getDescription({
			Fluff = "I\'ve got your back!",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Once per [turn|Concept.Turn], after you use a skill targeting an adjacent ally, recover " + ::MSU.Text.colorPositive("3") + " [Action Points|Concept.ActionPoints].",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_encourage_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_entrenched",
		Key = "RF_Entrenched",
		Description = ::UPD.getDescription({
			Fluff = "From an advantageous position, you control the battlefield!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+5") + " [$ $|Concept.Bravery] per adjacent ally",
					"Gain " + ::MSU.Text.colorPositive("+5") + " [$ $|Concept.RangeDefense] per adjacent obstacle",
					"Have " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.RangeSkill] while at least 3 adjacent tiles are occupied by allies or obstacles",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_exploit_opening",
		Key = "RF_ExploitOpening",
		Description = ::UPD.getDescription({
			Fluff = "A low shield. A slobby stab. A fake stumble. All are ways that you\'ve learned to tempt your opponent into a fatal false move!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain a stacking " + ::MSU.Text.colorPositive("+10%") + " [$ $|Concept.Hitchance] whenever an enemy misses an Attack against you",
					"Bonus is reset upon landing a hit",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_fencer",
		Key = "RF_Fencer",
		Description = ::UPD.getDescription({
			Fluff = "Master the art of fighting with a nimble sword",
			Requirement = "Fencing Sword",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your weapon loses " + ::MSU.Text.colorPositive("50%") + " less condition",
					"When using a one-handed fencing sword, the [Action Point|Concept.ActionPoints] costs of [$ $|Skill+rf_sword_thrust_skill], [$ $|Skill+riposte] and [$ $|Skill+lunge_skill] are reduced by " + ::MSU.Text.colorPositive(1),
					"When using a two-handed fencing sword, the range of [$ $|Skill+lunge_skill] is increased by " + ::MSU.Text.colorPositive(1) + " tile",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_feral_rage",
		Key = "RF_FeralRage",
		Description = ::UPD.getDescription({
			Fluff = "Now you made me angry!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("1") + " Stack of [$ $|Skill+hd_feral_rage_effect] whenever you miss a Non-AoE Attack or get hit by an Attack from an Enemy, up to a maximum of " + ::MSU.Text.colorNeutral("4") + " Stacks",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_finesse",
		Key = "RF_Finesse",
		Description = ::UPD.getDescription({
			Fluff = "Years of combat training have given you insight into the most efficient way of carrying yourself on the battlefield.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"All skills cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_flail_spinner",
		Key = "RF_FlailSpinner",
		Description = ::UPD.getDescription({
			Fluff = "Use the momentum of your flail to enable quick follow-up blows!",
			Requirement = "Flail",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever you use an Attack Skill during your [turn|Concept.Turn], perform a free extra use of the same Skill on a different valid enemy within 2 tiles. This Attack deals " + ::MSU.Text.colorNegative("50%") + " less Damage",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_flaming_arrows",
		Key = "RF_FlamingArrows",
		Description = ::UPD.getDescription({
			Fluff = "Burn them all!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"A successful [$ $|Skill+aimed_shot] will now light the target tile on fire for 2 [rounds|Concept.Round] and trigger a [Morale Check|Concept.MoraleCheck] for all adjacent enemies",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_formidable_approach",
		Key = "RF_FormidableApproach",
		Description = ::UPD.getDescription({
			// Fluff = "Make them think twice about getting close!",
			Requirement = "Two-Handed Melee Weapon",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"During your [turn|Concept.Turn], moving next to an enemy grants " + ::MSU.Text.colorPositive("+15") + " [$ $|Concept.MeleeSkill] against them until they damage you or you move away from each other",
					"During your [turn|Concept.Turn], moving next to an enemy that has less maximum [$ $|Concept.Hitpoints] than you, removes [$ $|Skill+hd_dummy_morale_state_confident] from them",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_fresh_and_furious",
		Key = "RF_FreshAndFurious",
		Description = ::UPD.getDescription({
			Fluff = "The period of vigor at the beginning of the fight is when you do the most damage!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Attacks cost " + ::MSU.Text.colorPositive("-5") + " [Action Points|Concept.ActionPoints]",
					"This effect becomes disabled if you use any Attack during your [turn|Concept.Turn] and remains disabled until you use [$ $|Skill+recover_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_from_all_sides",
		Key = "RF_FromAllSides",
		Description = ::UPD.getDescription({
			Fluff = "You\'ve learned to use the unpredictable swings to keep your enemies guessing!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"After you use an Attack Skill, gain [$ $|Skill+rf_from_all_sides_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_fruits_of_labor",
		Key = "RF_FruitsOfLabor",
		Description = ::UPD.getDescription({
			Fluff = "You\'ve quickly realized that your years of hard labor give you an edge in mercenary work!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Have " + ::MSU.Text.colorPositive("5%") + " more [$ $|Concept.Hitpoints]",
					"Have " + ::MSU.Text.colorPositive("5%") + " more [$ $|Concept.MaximumFatigue]",
					"Have " + ::MSU.Text.colorPositive("5%") + " more [$ $|Concept.Bravery]",
					"Have " + ::MSU.Text.colorPositive("5%") + " more [$ $|Concept.Initiative]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_hold_steady",
		Key = "RF_HoldSteady",
		Description = ::UPD.getDescription({
			Fluff = "Direct your troops to stand their ground!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+hd_hold_steady_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_hybridization",
		Key = "RF_Hybridization",	// This is now called "Toolbox"
		Description = ::UPD.getDescription({
			Fluff = "Every tool has its use.",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Unlock one extra [bag slot|Concept.BagSlots]. This does not work if you have [Weapon Master|Perk+perk_rf_weapon_master]",
						"Piercing Throwable Attacks apply [$ $|Skill+rf_arrow_to_the_knee_debuff_effect] when hitting the body",
						"Cutting Throwable Attacks apply [$ $|Skill+overwhelmed_effect]",
						"Headshots with Blunt Throwable Attacks apply [$ $|Skill+staggered_effect]. All hits with Blunt Throwable Attacks apply [$ $|Skill+stunned_effect] if already [$ $|Skill+staggered_effect]",
						"[$ $|Item+throwing_spear] deal " + ::MSU.Text.colorizeMultWithText(2.0) + " Damage to shields",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_ghostlike",
		Key = "RF_Ghostlike",
		Description = ::UPD.getDescription({
			Fluff = "Blink and you\'ll miss me.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"During your [turn|Concept.Turn], gain " + ::MSU.Text.colorPositive("50%") + " of your [$ $|Concept.Bravery] as additional [$ $|Concept.MeleeDefense]"
					"When you start or resume your [turn|Concept.Turn] not adjacent to enemies, gain " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.ArmorPenetration] and " + ::MSU.Text.colorPositive("15%") + " more Damage against adjacent targets until you [wait|Concept.Wait] or end your [turn|Concept.Turn]"
				],
			}],
		}),
	},
	{
		ID = "perk.rf_iron_sights",
		Key = "RF_IronSights",
		Description = ::UPD.getDescription({
			Fluff = "With a little tinkering, you\'ve managed to rig up sighting methods for your ranged weapons that allow more focused shots!",
			Requirement = "Crossbow or Firearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+1%") + " [chance to hit the head|Concept.ChanceToHitHead] for every 3 [$ $|Concept.Initiative] you have",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_king_of_all_weapons",
		Key = "RF_KingOfAllWeapons",		// Current name is 'Spear Flurry'
		Description = ::UPD.getDescription({
			Fluff = "Wield the spear with unmatched endurance!",
			Requirement = "Spear",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Spear Attacks cost no [Fatigue|Concept.Fatigue]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_kingfisher",
		Key = "RF_Kingfisher",
		Description = ::UPD.getDescription({
			Fluff = "\'Teach a man to fish and he'll be worth his salt to the end of his days.\'",
			Requirement = "Throwing Net",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+2") + " [Reach|Concept.Reach]",
					"[$ $|Skill+throw_net] an adjacent target does not expend your net but prevents you from using or swapping it until that target breaks free or dies",
					"If you move more than 1 tile away from that netted target, lose your equipped net",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_legatus",
		Key = "RF_Legatus",
		Description = ::UPD.getDescription({
			Fluff = "Conquer them all!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Allied skeletons within " + ::MSU.Text.colorPositive(5) + " tiles, have [$ $|Skill+rf_legatus_command_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_leverage",
		Key = "RF_Leverage",
		Description = ::UPD.getDescription({
			Fluff = "Use the support of your comrades to amplify your strikes!",
			Requirement = "Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your first Polearm Attack each [turn|Concept.Turn] costs " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints] for every adjacent ally",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_line_breaker",
		Key = "RF_LineBreaker",
		Description = ::UPD.getDescription({
			Fluff = "\'Make way for the bad guy!\'",
			Requirement = "Shield",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"[$ $|Skill+knock_back] gains " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance] and applies [$ $|Skill+staggered_effect] on a hit",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_line_breaker_skill]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_long_reach",
		Key = "RF_LongReach",
		Description = ::UPD.getDescription({
			Fluff = "\'If the target is watchin\' the head of yer pike, they\'re sure not watchin\' their back!\'",
			Requirement = "Polearm",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Enemies at a distance of 2 tiles, which you can target with any polearm skill, are [surrounded|Concept.Surrounding] by you, while it is not your [turn|Concept.Turn]",
					"Does not work while [$ $|Concept.Stunned] or [$ $|Skill+hd_dummy_morale_state_fleeing]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_man_of_steel",
		Key = "RF_ManOfSteel",
		Description = ::UPD.getDescription({
			Fluff = "\'S\' is the symbol for \'Hope\'",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Take less [$ $|Concept.ArmorPenetration] Damage from Attacks equal your Helmet or Body Armor [$ $|Concept.Weight] as a percentage, whichever is lower",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_marksmanship",
		Key = "RF_Marksmanship",
		Description = ::UPD.getDescription({
			Fluff = "Free of nearby threats, your awareness sharpens.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"While no enemy is within 3 tiles of you, deal " + ::MSU.Text.colorPositive("+10") + " Damage",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_mauler",
		Key = "RF_Mauler",
		Description = ::UPD.getDescription({
			Fluff = "The wounded are weakest!",
			Requirement = "Cleaver",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round] during your [turn|Concept.Turn], when you move next to an [injured|Concept.InjuryTemporary] enemy, recover " + ::MSU.Text.colorPositive(3) + " [Action Points|Concept.ActionPoints]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_menacing",
		Key = "RF_Menacing",
		Description = ::UPD.getDescription({
			Fluff = "Your appearance gives your enemies a bit of doubt!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+10") + " [$ $|Concept.Threat]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_nailed_it",
		Key = "RF_NailedIt",
		Description = ::UPD.getDescription({
			Fluff = "\'One javelin to the head will take \'em right out!\'",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+25%") + " [chance to hit the head|Concept.ChanceToHitHead] when attacking at a distance of 2 tiles",
					"Your Attacks at a distance of 2 tiles will never hit the [Cover|Concept.Cover]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_pattern_recognition",
		Key = "RF_PatternRecognition",
		Description = ::UPD.getDescription({
			Fluff = "Your experience in battle has led to you being able to quickly adapt to an opponent\'s fighting style!",
			Requirement = "Melee Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever an enemy attacks you in melee or you attack an enemy, gain a stacking " + ::MSU.Text.colorPositive("+2") + " [$ $|Concept.MeleeSkill] and [$ $|Concept.MeleeDefense] against that enemy for the remainder of the battle.",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_phalanx",
		Key = "RF_Phalanx",
		Description = ::UPD.getDescription({
			Fluff = "Learn the ancient art of fighting in a shielded formation",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain " + ::MSU.Text.colorPositive("+1") + " [Reach|Concept.Reach] per adjacent ally equipped with a shield",
					"[$ $|Skill+shieldwall_effect] does not expire at the start of your [turn|Concept.Turn] if an adjacent ally has [$ $|Skill+shieldwall_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_professional",
		Key = "RF_Professional",
		Description = ::UPD.getDescription({
			Fluff = "I know what I\'m doing, I\'m a professional.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain the first two [perks|Concept.Perk] in a random melee perk group (except daggers) that you have access to",
					"Gain " + ::MSU.Text.colorNegative("5%") + " less [Experience|Concept.Experience]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_promised_potential",
		Key = "RF_PromisedPotential",
		Description = ::UPD.getDescription({
			Fluff = "The Captain said he\'d take a gamble on you, but you\'d better not disappoint!",
			Effects = [{
				Type = ::UPD.EffectType.OneTimeEffect,
				Description = [
					"After gaining " + ::MSU.Text.colorPositive("4") + " more levels, transform into [$ $|Perk+perk_rf_realized_potential]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_offhand_training",
		Key = "RF_OffhandTraining",
		Description = ::UPD.getDescription({
			Fluff = "Frequent use of tools with your offhand has given you an enviable level of ambidexterity!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Tool skills cost " + ::MSU.Text.colorPositive("-1") + " [Action Point|Concept.ActionPoints]",
					"Wielding a tool in your offhand does not disable [$ $|Skill+double_grip]",
					"While wielding a tool in your offhand, the first successful Attack each [turn|Concept.Turn] applies [$ $|Skill+staggered_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_onslaught",
		Key = "RF_Onslaught",
		Description = ::UPD.getDescription({
			Fluff = "Break their ranks, break their backs, break them all!",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+hd_onslaught_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_opportunist",
		Key = "RF_Opportunist",
		Description = ::UPD.getDescription({
			Fluff = "Glide over terrain and strike before your enemies even see you coming.",
			Requirement = "Throwable",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"After moving 3 tiles during your [turn|Concept.Turn], Throwable Attacks cost " + ::MSU.Text.colorPositive(-5) + " [Action Points|Concept.ActionPoints], until you use a Throwable Attack, [wait|Concept.Wait] or end your [turn|Concept.Turn]",
					"Moving costs " + ::MSU.Text.colorPositive(-2) + " [Fatigue|Concept.Fatigue]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_poise",
		Key = "RF_Poise",		// Current name is 'Flexible'
		Description = ::UPD.getDescription({
			Fluff = "Deftly shift and twist, even within your armor, to minimize the impact of attacks",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Take up to " + ::MSU.Text.colorPositive("60%") + " less [$ $|Concept.ArmorPenetration] Damage from Attacks. Lose " + ::MSU.Text.colorNegative("1%") + " reduction for each [$ $|Concept.Weight] on your Body Armor and Helmet combined",
					"Take " + ::MSU.Text.colorPositive("2%") + " less Armor Damage from Attacks for every " + ::MSU.Text.colorPositive("5") + " [$ $|Concept.Initiative] you have, up to a maximum of " + ::MSU.Text.colorPositive("40%"),
				],
			}],
		}),
	},
	{
		ID = "perk.rf_rattle",
		Key = "RF_Rattle",		// Current name is 'Full Force'
		Description = ::UPD.getDescription({
			Fluff = "Leave nothing in reserve, strike with everything you've got!",
			Requirement = "Hammer",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Whenever you use an Attack Skill during your [turn|Concept.Turn], spend all remaining [Action Points|Concept.ActionPoints] and deal " + ::MSU.Text.colorPositive("8%") + " more Damage and Shield Damage during that Skill for every [Action Point|Concept.ActionPoints] spent this way",
					"This bonus is " + ::MSU.Text.colorPositive("doubled") + " for one-handed weapons",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_realized_potential",
		Key = "RF_RealizedPotential",
		Description = ::UPD.getDescription({
			Fluff = "From bones to brawn! This character has truly come a long way. Who was once a dreg of society is now a full-fledged mercenary.",
			Effects = [
				{
					Type = ::UPD.EffectType.OneTimeEffect,
					Description = [
						"Refund all spent Perk Points",
						"Gain " + ::MSU.Text.colorPositive("1") + " [$ $|Concept.LevelUp]",
						"Gain " + ::MSU.Text.colorPositive("1") + " random Shared Perk Group",
					],
				},
			],
			Footer = ::MSU.Text.colorNegative("This perk cannot be refunded."),
		}),
	},
	{
		ID = "perk.rf_rebuke",
		Key = "RF_Rebuke",
		Description = ::UPD.getDescription({
			Fluff = "Show \'em how it\'s done!",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Whenever an enemy misses a Melee Attack against you while it is not your [turn|Concept.Turn], gain [$ $|Skill+hd_rebuke_effect]",
						"Requires a usable [Attack of Opportunity|Concept.ZoneOfControl]. Does not work while [$ $|Concept.Stunned] or [fleeing|Skill+hd_dummy_morale_state_fleeing]",
					],
				},
				{
					Type = ::UPD.EffectType.Clarification,
					Description = [
						"A character will only trigger one counter attack per attack. Therefore this perk does not stack with other effects that trigger counter attacks",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_rising_star",
		Key = "RF_RisingStar",
		Description = ::UPD.getDescription({
			Fluff = "Captain said take it slow and steady and I could become a legend someday!",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Gain " + ::MSU.Text.colorPositive("20%") + " more [Experience|Concept.Experience] while you are below [Level|Concept.Level] 12",
					],
				},
				{
					Type = ::UPD.EffectType.OneTimeEffect,
					Description = [
						"When you reach [Level|Concept.Level] 12, gain " + ::MSU.Text.colorPositive(2) + " perk points",
					],
				},
			],
			Footer = ::MSU.Text.colorNegative("This perk cannot be refunded."),
		}),
	},
	{
		ID = "perk.rf_sanguinary",
		Key = "RF_Sanguinary",
		Description = ::UPD.getDescription({
			Fluff = "Make it rain blood!",
			Requirement = "Non-AoE Cleaver Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Attacks that inflict [$ $|Skill+bleeding_effect] inflict " + ::MSU.Text.colorPositive("5") + " additional stacks of [$ $|Skill+bleeding_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_savage_strength",
		Key = "RF_SavageStrength",
		Description = ::UPD.getDescription({
			Fluff = "Orcs call me brother!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Weapon Skills cost " + ::MSU.Text.colorPositive("20%") + " less [Fatigue|Concept.Fatigue]",
					"Become Immune to [$ $|Skill+disarmed_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_shield_sergeant",
		Key = "RF_ShieldSergeant",
		Description = ::UPD.getDescription({
			Fluff = "Lock and Shield",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Members of your company with a shield will gain [$ $|Skill+shieldwall_effect] at the start of each battle",
					"Whenever you use a shield skill during your [turn|Concept.Turn], all allies within " + ::MSU.Text.colorPositive(3) + " tiles who also have that skill will use it for free on a random valid tile",
					"[$ $|Skill+knock_back] and [$ $|Skill+rf_cover_ally_skill] can be used on empty tiles",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_skirmisher",
		Key = "RF_Skirmisher",
		Description = ::UPD.getDescription({
			Fluff = "Gain increased speed and endurance by balancing your armor and mobility",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					::MSU.Text.colorPositive("50%") + " less [$ $|Concept.Initiative] penalty from your Body Armor [$ $|Concept.Weight]",
					"Unaffected by [$ $|Skill+rf_encumbrance_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_small_target",
		Key = "RF_SmallTarget",
		Description = ::UPD.getDescription({
			Fluff = "You know how fragile a head can be.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					::MSU.Text.colorPositive("+10%") + " chance to [hit the head|Concept.ChanceToHitHead]",
					::MSU.Text.colorPositive("-10%") + " chance to take a [hit to the head|Concept.ChanceToHitHead]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_steady_brace",	// This is now called "Ready to go"
		Key = "RF_SteadyBrace",
		Description = ::UPD.getDescription({
			Fluff = "Take the time to load before the fighting starts.",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Crossbows and Firearms start each battle loaded, including those carried in the bag, if you have the correct ammunition equipped",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_strength_in_numbers",
		Key = "RF_StrengthInNumbers",
		Description = ::UPD.getDescription({
			Fluff = "\'Yeah, skill doesn\'t mean so much when you\'re surrounded by 10 angry townsfolk with sharp pitchforks!\'",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"For each adjacent ally, gain " + ::MSU.Text.colorPositive("+2") + " [$ $|Concept.MeleeSkill], [$ $|Concept.RangeSkill], [$ $|Concept.MeleeDefense], [$ $|Concept.RangeDefense] and [$ $|Concept.Bravery]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_survival_instinct",
		Key = "RF_SurvivalInstinct",
		Description = ::UPD.getDescription({
			Fluff = "Your will to live is strong!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Start of each battle with 1 stack",
					"Whenever you get hit by an Attack, gain 1 stack",
					"Whenever an Attack misses you, lose 1 stack",
					"You gain " + ::MSU.Text.colorPositive("+10") + " [$ $|Concept.MeleeDefense] and " + ::MSU.Text.colorPositive("+10") + " [$ $|Concept.RangeDefense] per stack",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_sweeping_strikes",
		Key = "RF_SweepingStrikes",
		Description = ::UPD.getDescription({
			Fluff = "Keep your enemies at bay with the swing of your weapon!",
			Requirement = "Two-Handed Melee Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round], if you use an Attack Skill on an adjacent enemy, gain " + ::MSU.Text.colorPositive("+5") + " [$ $|Concept.MeleeDefense] for every adjacent enemy until the start of your next [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_swift_stabs",
		Key = "RF_SwiftStabs",
		Description = ::UPD.getDescription({
			Fluff = "Strike swiftly and vanish before your enemies can react!",
			Requirement = "Dagger",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Dagger Attacks with a range of 1 tile can now target enemies up to 2 tiles away",
					"Attacking from 2 tiles away moves you 1 tile closer before the Attack",
					"If the Attack hits, you automatically return to your original tile",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_swordmaster_blade_dancer",
		Key = "RF_SwordmasterBladeDancer",
		Description = ::UPD.getDescription({
			Fluff = "Let's Dance!",
			Requirement = "Sword",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Gain additional [$ $|Concept.Initiative] equal to the [$ $|Concept.ArmorPenetration] percentage of your equipped sword",
					"When using a non-fencing sword, non-AoE skills cost " + ::MSU.Text.colorPositive(-1) + " [Action Point|Concept.ActionPoints] and build up " + ::MSU.Text.colorPositive("25%") + " less [Fatigue|Concept.Fatigue]",
					"[$ $|Skill+rf_passing_step_skill] costs " + ::MSU.Text.colorPositive(-2) + " [Action Points|Concept.ActionPoints] and " + ::MSU.Text.colorPositive(-2) + " [Fatigue|Concept.Fatigue]",
				],
			}],
		}),
		Footer = ::MSU.Text.colorNegative("You can only pick ONE perk from the Swordmaster perk group.")
	},
	{
		ID = "perk.rf_swordmaster_metzger",
		Key = "RF_SwordmasterMetzger",
		Description = ::UPD.getDescription({
			Fluff = "A sword, too, can take someone\'s head off just fine!",
			Requirement = "Non-Fencing Sword"
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Swords now additionally qualify as Cleavers",
						"Gain all the perks of the [Cleaver|PerkGroup+pg.rf_cleaver] perk group",
						"Attacks from Swords inflict [$ $|Skill+bleeding_effect]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+decapitate] with Swords",
					],
				},
				{
					Type = ::UPD.EffectType.OneTimeEffect,
					Description = [
						"Add the [Cleaver|PerkGroup+pg.rf_cleaver] perk group to this character\'s perk tree",
					]
				}
			],
		}),
		Footer = ::MSU.Text.colorNegative("You can only pick ONE perk from the Swordmaster perk group.")
	},
	{
		ID = "perk.rf_swordmaster_versatile_swordsman",
		Key = "RF_SwordmasterVersatileSwordsman",
		Description = ::UPD.getDescription({
			Fluff = "King of all trades. Jack of none.",
			Requirement = "Sword",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+rf_swordmaster_stance_half_swording_skill]",
					"Unlock [$ $|Skill+rf_swordmaster_stance_reverse_grip_skill]",
					"Unlock [$ $|Skill+rf_swordmaster_stance_meisterhau_skill]",
				]
			}],
		}),
		Footer = ::MSU.Text.colorNegative("You can only pick ONE perk from the Swordmaster perk group.")
	},
	{
		ID = "perk.rf_target_practice",
		Key = "RF_TargetPractice",
		Description = ::UPD.getDescription({
			Fluff = "With the right focus, your arrows will find their way!",
			Requirement = "Bow",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your attacks are " + ::MSU.Text.colorPositive("50%") + " less likely to hit the [Cover|Concept.Cover], when you have no clear line of fire on your target",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_tempo",
		Key = "RF_Tempo",
		Description = ::UPD.getDescription({
			Fluff = "By keeping ahead of your opponent, you set the terms of engagement!",
			Requirement = "Sword",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Have " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.Initiative] until the start of your next [turn|Concept.Turn] whenever you move a tile during your [turn|Concept.Turn]",
				],
			},
			{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+rf_passing_step_skill]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_the_rush_of_battle",
		Key = "RF_TheRushOfBattle",
		Description = ::UPD.getDescription({
			Fluff = "\'It\'s not uncommon to make it to the end of the battle not remembering any details, just that you slew many men!\'",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"While adjacent to an ally and an enemy, gain " + ::MSU.Text.colorPositive("20%") + " more [Injury Threshold|Concept.InjuryThreshold] for each adjacent enemy and Skills cost " + ::MSU.Text.colorPositive("10%") + " less [Fatigue|Concept.Fatigue] for each adjacent ally",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_through_the_gaps",
		Key = "RF_ThroughTheGaps",
		Description = ::UPD.getDescription({
			Fluff = "Learn to call your strikes and target gaps in your opponents\' armor!",
			Requirement = "Spear Attack",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Your Attacks against targets with armor will always target the body part with the lowest armor",
					"You no longer deal [$ $|Concept.CriticalDamage] on a [hit to the head|Concept.ChanceToHitHead]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_trick_shooter",
		Key = "RF_TrickShooter",
		Description = ::UPD.getDescription({
			Fluff = "Never repeat the same trick twice!",
			Requirement = "Bow",
			Effects = [
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_flaming_arrows_skill]",
					],
				},
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"All Bow Skills that you have not used yet this battle, have " + ::MSU.Text.colorPositive("+15%") + " [$ $|Concept.Hitchance]",
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_unstoppable",
		Key = "RF_Unstoppable",
		Description = ::UPD.getDescription({
			Fluff = "Once you get going, you cannot be stopped!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Once per [round|Concept.Round], during your [turn|Concept.Turn], if you hit an enemy with an Attack gain 1 stack, up to a maximum of 3 stacks",
					"Each stack grants " + ::MSU.Text.colorPositive("+1") + " [Action Point|Concept.ActionPoints] and " + ::MSU.Text.colorPositive("10%") + " more [$ $|Concept.Initiative]",
					"Lose 1 stack whenever you use a Non-Attack skill",
					"Lose all stacks when you use [$ $|Skill+recover_skill], gain [$ $|Concept.Stunned] or gain [$ $|Skill+staggered_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_vanquisher",
		Key = "RF_Vanquisher",
		Description = ::UPD.getDescription({
			Fluff = "Who\'s next?",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"When you step on a corpse, that was created this [round|Concept.Round], take " + ::MSU.Text.colorPositive("25%") + " less Damage and become immune to [$ $|Concept.Displacement] until the start of your next [turn|Concept.Turn]",
					],
				},
				{
					Type = ::UPD.EffectType.Active,
					Description = [
						"Unlock [$ $|Skill+rf_gain_ground_skill]"
					],
				},
			],
		}),
	},
	{
		ID = "perk.rf_vigorous_assault",
		Key = "RF_VigorousAssault",
		Description = ::UPD.getDescription({
			Fluff = "You\'ve learned to use the very momentum of your movement as a weapon unto itself!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"For every 2 tiles moved during your [turn|Concept.Turn], your next Attack costs " + ::MSU.Text.colorPositive(-1) + " [Action Point|Concept.ActionPoints]",
					"The effect is lost when you use an Attack Skill, [wait|Concept.Wait] or end your [turn|Concept.Turn]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_weapon_master",
		Key = "RF_WeaponMaster",
		Description = ::UPD.getDescription({
			Fluff = "Weapons are like tools, tailor-made to accomplish specific tasks.",
			Requirement = "Non-Hybrid Weapon",
			Effects = [
				{
					Type = ::UPD.EffectType.Passive,
					Description = [
						"Unlock one extra [bag slot|Concept.BagSlots]",
						"If you have the weapon group for your equipped weapon, gain all weapon perks from that perk group",
					],
				},
			],
			Footer = ::MSU.Text.colorNegative("This perk can only be unlocked after unlocking 3 weapon perks"),
		}),
	},
	{
		ID = "perk.rf_wear_them_down",
		Key = "RF_WearThemDown",
		Description = ::UPD.getDescription({
			Fluff = "Overwhelm your foes with metal and meat!"
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					"Any hit builds up an additional " + ::MSU.Text.colorNegative("10") + " [Fatigue|Concept.Fatigue] on the target",
					"Any miss builds up an additional " + ::MSU.Text.colorNegative("5") + " [Fatigue|Concept.Fatigue] on the target",
					"After your attack, if your target is fully [fatigued|Concept.Fatigue], apply [$ $|Skill+rf_worn_down_effect]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_wears_it_well",
		Key = "RF_WearsItWell",
		Description = ::UPD.getDescription({
			Fluff = "Years of carrying heavy loads has given you the capability to carry the burden of your mercenary gear with ease!",
			Effects = [{
				Type = ::UPD.EffectType.Passive,
				Description = [
					::MSU.Text.colorPositive("50%") + " less [Stamina|Concept.MaximumFatigue] and [$ $|Concept.Initiative] penalty from your Mainhand and Offhand [$ $|Concept.Weight]",
				],
			}],
		}),
	},
	{
		ID = "perk.rf_whirling_death",
		Key = "RF_WhirlingDeath",
		Description = ::UPD.getDescription({
			Fluff = "Create a whirlwind of death with the spinning head of your flail!",
			Requirement = "Flail",
			Effects = [{
				Type = ::UPD.EffectType.Active,
				Description = [
					"Unlock [$ $|Skill+hd_whirling_death_skill]",
				]
			}],
		}),
	},
];

foreach (description in adjustedDescriptions)
{
	::UPD.setDescription(description.ID, description.Key, ::Reforged.Mod.Tooltips.parseString(description.Description));
}

// Fix: some nested perk tooltips displaying outdated and broken reforged tooltips
// The first campaign after launching the game is loaded before FirstWorldInit.
// The perks created during that still have their raw Reforged description, because the perk replacements above haven't run yet
// We fix that by iterating over all perks from those early player characters and refresh their static perk descriptions
{
	local upToDateDescriptions = {}; // Each perk is only created once
	foreach (character in ::Hardened.Temp.EarlyPlayerCharacters)
	{
		if (::MSU.isNull(character)) continue;	// This character has been removed in the meantime

		foreach (skill in character.getSkills().m.Skills)
		{
			if (!skill.isType(::Const.SkillType.Perk)) continue;

			if (!(skill.ClassNameHash in upToDateDescriptions))
			{
				upToDateDescriptions[skill.ClassNameHash] <- ::new(::IO.scriptFilenameByHash(skill.ClassNameHash)).m.Description;
			}

			skill.m.Description = upToDateDescriptions[skill.ClassNameHash];
			skill.setBaseValue("Description", skill.m.Description); // Otherwise MSU's hardReset would restore the old description
		}
	}
	delete ::Hardened.Temp.EarlyPlayerCharacters;
}
