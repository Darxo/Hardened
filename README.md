# Introduction

Hardened is a large overhaul mod for Reforged, offering an alternate vision that stays within the bounds of savegame compatibility.

While Reforged sticks to the vanilla game's vision and focuses on realism, Hardened embraces a simpler, more experimental approach. This submod walks back several of Reforged's complex or restrictive design choices, opting for streamlined systems that prioritize fluidity and player freedom. Hardened also takes more risks with creative design choices, innovative quality of life features and fixes for obscure vanilla bugs or cheese strategies, which can occasionally introduce more bugs or incompatibilities than Reforged.
It has a considerably higher difficulty ceiling than Reforged for players looking for that challenge, while lower difficulty settings allow players to enjoy the rest of the overhaul at a more forgiving level.

Hardened reflects my personal vision for a Battle Brothers overhaul: a well-polished, balanced, varied and challenging experience.

# Overview
- Simplified and reworked core mechanics, including **Reach**, **Double Grip**, **Crowded**, **Stamina/Weight** and destructible Shields
- Reworked world generation, combat deployment, faction strength, locations, contracts and difficulty scaling
- [15 New Perks](https://github.com/Darxo/Hardened/wiki/New-Perks) and [110+ Perks are tweaked or reworked](https://github.com/Darxo/Hardened/wiki/Perk-changes-Side%E2%80%90By%E2%80%90Side)
- 240+ Weapons, Shields, [Body Armors](https://github.com/Darxo/Hardened/wiki/Vanilla-Hardened-Armor-Changes) and [Helmets](https://github.com/Darxo/Hardened/wiki/Hardened-Helmet-Changes) are rebalanced
- [Almost all NPCs rebalanced or redesigned]((https://docs.google.com/spreadsheets/d/1fOc6TcgiVm9P_iOyVoqwYNoXETsnuc9I_4YbblBHV18/edit?gid=1891685024#gid=1891685024)) around Hardened's mechanics
- High level of polish with precise descriptions, nested tooltips and Concepts explaining mechanics where you encounter them
- A few hundred other adjustments to enemies, ai, perk trees, skills and general mechanics
- ~200 Quality of Life improvements, many of them are optional
- 100+ fixes for Vanilla, including the removal of [many cheese strategies](https://github.com/Darxo/Hardened/wiki/Patched-Vanilla-Cheese-&-Exploits)

# List of all Changes

## Major Changes

### Reach Rework
*Forget everything you know about the Reforged Reach Mechanic*
- **Reach Advantage** grants 15% more Melee Skill
- You have **Reach Advantage** during any melee attack if your Reach is greater than the Reach of the entity you are attacking
- Every Character has a Reach value. This is usually 0 for those who can wield Weapons. All other characters have a value from 1-7 depending on their size
- Every Weapon has a Reach value. This is usually 0 for ranged Weapons
- Some skills or perks may increase or reduce the Reach of a character
- **Reach** is 0 while a character has no viable attack of opportunity skill (e.g. ranged weapon) or is fleeing

### Shield Revert/Rework

- Fatigue no longer has any effect on the defenses granted by shields (just like in Vanilla)
- All reforged changes to Condition, Melee Defense, Ranged Defense and Weight of vanilla shields have been reverted
- Named shields can roll condition as one of their two buffed properties (just like in Vanilla)
- **Schrat Shield** no longer spawns saplings
- Additionally the following balance changes have been made compared to the vanilla stats:
	- **Adarga Shields** now have 8 Weight (down from 10), 16 Condition (down from 18) and lose **Knock Back**
	- **Barrowkin Round Shield** now has 15 Melee Defense (down from 18), 15 Ranged Defense (down from 18), 10 Weight (down from 15), 24 Condition (down from 48) and costs 160 Crowns (up from 60)
	- **Buckler** now have 2 Weight (down from 4)
	- **Feral Shields** now have 20 Melee Defense (up from 15), 25 Ranged Defense (up from 20), 20 Weight (up from 12), 24 Condition (up from 16), +5 Fatigue on use (up from 0) and they lose **Knock Back**
	- **Heater Shields** now have 25 Melee Defense (up from 20) and lose **Shieldwall**
	- **Kite Shields** lose **Knock Back**
	- **Lindwurm Shields** now have 20 Melee Defense (up from 17), 20 Ranged Defense (down from 25)
	- **Heavy Metal Shields** now have 20 Melee Defense (up from 15) and 20 Ranged Defense (up from 15) and 24 Weight (up from 22)
	- **Old Wooden Shields** now have 13 Melee Defense (down from 15) and 13 Ranged Defense (down from 15)
	- **Reinforced Skirmisher Shields** now have 15 Melee Defense (up from 10), 15 Ranged Defense (up from 10), 4 Weight (down from 8) and cost 100 Crowns (up from 65). They lose **Shieldwall** and gain **Knock Back**
	- **Schrat Shields** now have 25 Melee Defense (up from 20), 20 Ranged Defense (up from 17) and lose **Shieldwall**
	- **Tower Shields** now have 30 Condition (up from 24) and lose **Knock Back**
	- **Wooden Skirmisher Shields** now have 2 Weight (down from 4). They lose **Shieldwall** and gain **Knock Back**
	- **Worn Heater Shields** now have 23 Melee Defense (up from 20), 13 Ranged Defense (down from 15) and lose **Shieldwall**
	- **Worn Kite Shields** now have 13 Melee Defense (down from 15), 23 Ranged Defense (down from 25) and lose **Knock Back**
- Wooden Shields, Kite Shields and Heater Shields which are colored in Mercenary Colors (e.g. your own) grant +5 Resolve while equipped and cost +50 Crowns

### Streamlined Difficulty Scaling

- Most vanilla difficulty scaling methods (day/player strength/renown scaling) are disabled
- Instead the following streamlined system is added:
	- Contracts are 1% more difficult for every 10 Renown, up to a maximum of 1000% more
	- Contracts pay 1% more Crowns for every 10 Renown, up to a maximum of 1000% more
	- Contracts with 1 Skull no longer apply the penalty to pay twice and those with 3 Skulls no longer apply the bonus to pay twice
	- Settlement have 1,3% more resources available per day (e.g. for spawning Caravans and Militia), up to a maximum of 400% at day ~300
	- Every other scaling encounter in the world becomes 1,3% more difficult per day, up to a maximum of 400% at day ~300
- You can view the current Contract Difficulty when looking at the renown tooltip
- You can view the current World Difficulty when looking at the day-time tooltip on the world map
- All major factions now have a global difficulty multiplier (ranging from 0.6 to 1.4), which decides how strong they are compared to each other
	- These difficulty multiplier influence the resources those factions have available for generating defenders in their locations and when sending out world parties
- Arena Contracts/Tournaments are excluded from that scaling rework and still work like they do in Vanilla

### Double Grip Rework

- Double Grip no longer provides unique effects for each weapon type
- Double Grip now always grants 20% more damage and 20% reduced fatigue cost of non-attack skills
- **Buckler** no longer allow **Double Grip** while engaged in melee with at most one opponent

### Crowded

*Forget everything you know about the Reforged Crowded Mechanic*
- Any Melee Attack Skill that has a Range of at least 2 tiles may have to deal with the new **Crowded** mechanic:
  - Every adjacent ally (except the first two) causes -5% Hitchance with such a skill
  - Every adjacent enemy causes -10% Hitchance with such a skill
  - This effect does not count adjacent characters who are 2 or more levels above or below
- As a consequence of the **Crowded** mechanic, 2-tile melee attacks lose the vanilla hitchance penalty to attack adjacent targets

### Combat Loot Changes

- Weapons worn by NPCs now have a 60% chance to drop (down from 90%) but no longer need to have at least 12 Condition to be eligible for dropping
- Throwing Weapons in a bag slot, or with full ammunition can now also drop
- Non-Named shields worn by enemies now have a 50% chance to drop (down from 90%)
- All shields worn by enemies can now drop, even if they have less than 25% Condition or less than 6 Condition left
- Helmets worn by players now need at least 1 Condition to be guaranteed to drop (down from 16)
- Body Armors worn by players now need at least 1 Condition to be guaranteed to drop (down from 11)
- Body Armors and Helmets worn by NPCs now require at least 50% condition on them to be eligible for dropping (up from 25%). They no longer require a minimum absolute condition to be eligible for dropping (down from 31)
- Body Armors and Helmets, which are eligible for dropping how have a 100% base chance to drop at 100% condition (up from 70% for helmets). This chance now scales linearly with condition, reaching 0% drop chance at 50% condition (e.g. 40% drop chance at 70% condition)
- **Bandages** worn by enemies now have a 60% chance to drop (down from 100%)

### Throwing Weapon Rework

- Throwing Weapons now have a minimum attack range of 1, just like all other ranged attacks
- Throwing regular **Throwing Weapons** now costs 15 Fatigue (up from 10 for Axes, 14 for Javelins and 12 for Bolas), just like in Vanilla
- Throwing **Heavy Throwing Weapons** now costs 5 Action Points (up from 4) and 18 Fatigue (up from 11 for Axes and 15 for Javelins)
- Throwing **Crude Javelins** now costs 5 Action Points (up from 4)
- **Heavy Javelins** now deal 40-50 Damage (up from 35-50), have 85% Armor Damage (up from 80%), have +0% Hitchance (up from -5%), 4 Maximum Ammo (down from 5), 0 Weight (down from 8), 3 Weight per Ammo, 2 Ammo Cost (down from 3) and cost 500 Crowns (up from 300)
- **Heavy Throwing Axes** now deal 45-60 Damage (up from 30-50), have 120% Armor Damage (up from 115%), have -10% Hitchance (down from -5%), +10% Headshot Chance (up from +5%), 0 Weight (down from 6), 3 Weight per Ammo, 2 Ammo Cost (down from 3) and cost 600 Crowns (up from 300)
- **Bolas** now deal 25-40 Damage (up from 20-35), have 0 Weight (down from 3), 1.5 Weight per Ammo, 2 Ammo Cost (down from 3) and cost 300 Crowns (up from 200). They now deal 100% Blunt Damage (instead of 50% blunt and 50% piercing)
- **Crude Javelins** now deal 35-45 Damage (up from 30-40), have 0 Weight (down from 8), 3 Weight per Ammo and 1 Ammo Cost (down from 3)
- **Javelins** now deal 35-45 Damage (up from 30-45), deal 70% Armor Damage (down from 75%), have 0 Weight (down from 6), 2 Weight per Ammo, 2 Ammo Cost (down from 3) and costs 350 Crown (up from 200)
- **Throwing Axes** now deal 35-50 Damage (up from 25-40), have -10% Hitchance (down from +0%), +10% Headshot Chance (up from +5%), 0 Weight (down from 4), 2 Weight per Ammo, 2 Ammo Cost (down from 3) and cost 400 Crowns (up from 200)

### Bows, Crossbows & Firearms Rework

- All Bows lose 5% Armor Penetration
- **Quick Shot** now has -2 Shooting Range (down from -1) and loses 5% Hitchance per tile (up from 4%)
- **Aimed Shot** no longer deals any bonus damage to Hitpoints
- Crossbows and Firearms now start each battles unloaded
- Crossbows and Firearms are unloaded after battle and their shots are returned to your Ammunition Supplies
- Reloading any Crossbow or Firearm now applies the **Reload Disorientation**  until the start of your next turn
  - **Reload Disorientation** grants 50% less Ranged Defense
- All Crossbows now have +10% chance to hit and +10% Armor Penetration
- **Shoot Bolt** and **Shoot Stake** can no longer be used, while engaged in melee
- Reloading all Crossbows now costs 5 Action Points (up from 4)
- Reloading all Firearms now costs 7 Action Points (down from 9)
- **Handgonne** fire pattern is reworked. It is still the same as in Vanilla when aiming onto the same axis. Anywhere else your shape will now be a triangle

### New Perks

- Add new **Anchor** perk in Tier 3 of **Unstoppable Group**: It grants immunity against **Displacement** until the start of your next turn, if you end your turn on the same tile you started it on. You also take 50% less Damage during your turn.
- Add new **Brace for Impact** perk in Tier 3 of **Vicious**: Whenever you move to a tile, gain 1 stack for each adjacent enemy (up to a maximum of 5), until the start of your next turn. Take 10% less Hitpoint Damage from Attacks and have 10% more Injury Threshold for each stack
- Add new **Copycat** perk for Tier 7 of **Entertainer** (new perk group): At the start of your turn, choose a random weapon type from a random adjacent character's equipped weapon, which belongs to a weapon perk group. Gain **Imitating**, targeting that weapon type, until the end of your turn
	- **Imitating** grants your mainhand weapon the chosen weapontype and grants you all perks from the perk group related to that weapon type. If you have not unlocked the weapon mastery from that perk group, you lose 10% Hitchance
- Add new **Hybridization** perk in Tier 3 of **Ranged Group**: It allows swapping two weapons with no shared weapon types for free, once per turn. It grants +10 Melee Defense if you have at least 70 Base Ranged Skill and it grants +10 Ranged Defense, if you have at least 70 Base Melee Skill
- Add new **Elusive** perk in Tier 2 of **Swift Group**: It reduces the AP cost for movement on all terrain by 1 to a minimum of 2. This does not stack with **Pathfinder** or **Scout**. After moving 2 tiles during your turn, become immune to rooted effects, until the start of your next turn
- Add new **Keep it Simple** perk for Tier 1 of **Laborer**: It grants +10 Melee Skill, +10 Ranged Skill, -5 Melee Defense and -5 Ranged Defense
- Add new **One with the Shield** perk in Tier 1 of **Shield Group**: It requires a shield. While you have Shieldwall effect you take 40% less Hitpoint damage from head attack. While you don't have Shieldwall effect you take 40% less Hitpoint damage from body attacks
- Add new **Parry** perk in Tier 3 of **Swift Group**: It requires a one handed melee weapon. It grants Melee Defense equal to your base Ranged Defense against weapon attacks. While engage with someone wielding a melee weapon, you have 70% less Ranged Defense. Does not work with shields, while stunned, fleeing or disarmed
- Add new **Play for Time** perk for Tier 2 of **Knave**: Gain +15 Melee Defense and +15 Ranged Defense against characters that are bleeding or poisoned
- Add new **Precise** perk to Tier 5 of **Swordmaster**. It grants +5% Hitchance and +5% maximum Hitchance
- Add new **Scout** perk in Tier 1 of **Ranged Group**: It grants +1 Vision for every 3 adjacent tiles that are either empty or at least 2 levels below your tile. It reduces the AP cost for movement on all terrain by 1 to a minimum of 2. This does not stack with **Elusive** or **Pathfinder**
- Add new **Set Up** perk for Tier 5 of **Entertainer** (new perk group): Using Wait delays your turn by 6 turns, instead of until the end of the current round. When you use Wait, gain **Payoff**
	- **Payoff** grants +20 Melee Skill, +20 Ranged Skill, +20% Armor Penetration and lasts until the end of your turn
- Add new **Versatile** perk to Tier 7 of **Swordmaster**. It requires a Sword and grants: Your Mainhand Weapon has all Weapon Types
- Add new **Warden** perk to Tier 5 of **Trained**: Adjacent allies take 30% less damage from Attacks from enemies that are adjacent to you. This does not affect allies who also have the **Warden** perk. Whenever an adjacent ally takes damage, move to the next position in the turn sequence
- Add the existing enemy-only perk **Wear them Down** in Tier 3 of **Fast Group**
- Add **Zweikampf** perk to Tier 3 of **Swordmaster**. While adjacent to exactly one character, gain +20 Resolve, +20 Initiative and take 25% less Damage from adjacent characters

### Reworked Day-Night-Cycle

- Each Day now consists of **Sunrise** (2 hours) followed by **Morning** (6 hours), **Midday** (2 hours), **Afternoon** (6 hours) and ending with **Sunset** (2 hours)
- Each Night now consists of **Dusk** (2 hours), followed by **Midnight** (2 hours) and **Dawn** (2 hours)
- Each new day now starts exactly the moment that night changes to day (Double Arena fix)
- The Day-Night disk on the world map now aligns correctly with the current time

### Stamina, Initiative and Weight

- The term **Maximum Fatigue** in most places is replaced with the shorter term **Stamina**. They mean the same thing
- You no longer lose or gain **Initiative**, when you lose or gain **Stamina** (e.g. from **Strong Trait** or from certain Injuries)
- A new term **Weight** replaces the existing **Maximum Fatigue** property on equippable items but works very similar
- The **Stamina** penalty from **Weight** is now applied last (after Stamina Multiplier from effects). This is similar to how the **Initiative** penalty from **Weight** is applied in Vanilla
  - Therefore percentage based debuffs and injuries affecting **Stamina** are worse
  - And percentage based buffs affecting **Stamina** are stronger
- No Character can ever have less than 15 **Stamina**

### Numeral Rework

- Add new numerals for enemy sizes and change the ranges of existing numerals
	- 2-3: A Few
	- 4-6: Some
	- 7-10:	Several
	- 11-15: Many
	- 16-23: Lots
	- 24-36: Dozens
	- 37-69: A plethora
	- 70+: An army
- You can no longer see the exact size of enemy parties on the world map
- Add settings to control, whether to display Numerals or their actual Ranges

### Notable Changes when coming from Reforged

- Disable **Veteran Perks**. Your brothers no longer gain perk points after Level 11
- You can no longer swap your weapon with a dagger from your bag for free
- Attachments no longer randomly spawn on NPCs

### Toxic Damage

- Add new **Toxic** Damage Type
- Change **Miasma** and **Spider Poison** to inflict **Toxic Damage** instead of unspecified damage
- Add new stackable **Intoxication** debuff. Each stack causes 50% more Toxic Damage taken. You lose 1 stack at the end of the round, if you haven't taken Toxic Damage this round
- Make **Miasma** inflict 1 stack of **Intoxication** each time it applies its damage
- Make **Antidote** also grant immunity to **Intoxication**

### Other Notable Changes

- You can now bring 2 fewer Brothers into Battle, compared to what your origin allows. The first two Cart Upgrades allow you to bring +1 Brother into battle each
- All Player Characters have +5 Hitpoints
- Base Vision for the player and all world parties is now 450 (down from 500)
- Player Characters now gain 100% XP from combat (up from 85%)
- Level 7 now requires 5500 XP (up from 5000). Level 8 now requires 8000 XP (up from 7000). Level 9 now requires 11000 XP (up from 9000). Level 10 now requires 14500 XP (up from 12000). Level 11 now requires 18500 XP (up from 15000)
- No Character can have less than 2 Vision
- When you pay compensation on dismissing a brother, he will share 50% of his experience with all remaining brothers. Each brother can only receive up to 10% of this shared experience.
- You can now purchase missing Weapon perk groups (2500 Crowns) or Armor perk groups (4000 Crowns) at the **Training Hall**. You can only buy one perk group this way per brother
- Lower Tier weapons no longer have a Fatigue Discount for the skills
- You can now use **Bandages** to treat injuries during battle that were received at most 1 round ago
- Add new **Retreat** skill for player characters, which allows you to retreat individual brothers from a battle if they stand on a border tile and are not engaged in melee
- The fatigue discount from having multiple weapon masteries now stacks when using hybrid weapons

## Skills

### Active/Passive Skills

- **Adrenaline** effect is now called **Adrenaline Rush**
- **Ancestral Summons** (from **Barrowkin Seer**) now grants the summoned unit **Unworthy** and **Worthless**
- **Arrow to the Knee** can now also be used on undead, that can receive leg injuries. It now has -5% Hitchance per tile (down from -4%)
- **Bearded Blade** (granted by **Axe Mastery**) is completely reworked. It now costs 4 Action Points and 25 Fatigue and it is an attack, that deals no damage and will disarm your opponent for 1 turn on a hit
- **Blitzkrieg** is completely reworked for the player: Each character can only use it once per battle. It now costs 9 AP (up from 7) and 50 Fatigue (up from 30). It now targets a tile (range of 4) and affects all tiles within 1 tile of that target. It grants all allies of your faction on those tiles **Adrenaline** until the start of their turn in the next round. NPCs still use the Reforged version of **Blitzkrieg**, which now also costs 9 AP (up from 7) and 50 Fatigue (up from 30)
- **Break Free** and **Break Free Ally** now cost 3 Action Points (down from 4). They now have -20% base chance to succeed (down from 0%). They now gain +30% chance to succeed on a failed attempt (up from +10%)
- **Castigate** (from **Censer of the Diviner**) now hits 4 tiles (up from 3). It can now target empty tiles
- **Charm** (from **Hexen**) is completely reworked. It costs 7 Action Points (up from 5) and has a Range of 8 tiles (up from 1). It now triggers 3 Mental Attacks (up from 2) with an additional difficulty of 20 (down from 35) and charms the target, if any has succeeded (instead of all of them). The charm duration is now equal to the amount of successful Mental Attacks (instead of always 2). A charmed character is now also stunned for 1 turn
- **Chilled Effect** is completely reworked. It is now stackable and lasts 2 turns by default. It now causes 10% less Damage dealt per turn and -1 Action Points per turn
- **Chop** now has a 50% chance to decapitate (up from 25%)
- **Cover Ally** (granted by **Shield Expert**) is completely reworked. It costs 4 Action Points and 20 Fatigue and can be used on adjacent allies. It grants the target defenses equal to the base defenses of the users equipped shield and it causes the user to lose an equal amount of defenses. It lasts until the start of the users next turn or until the user gets stunned, flees or moves away from the target
- **Dazed** no longer reduces the Stamina by 25%. It now increases the fatigue cost of all non-attacks by 25%. It now causes you to deal 20% less damage (up from 25% less)
- **Decapitation** (from **Executioners Sword**) is now called **Behead**. It now costs 25 Fatigue (up from 20). It no longer deals bonus damage the lower the targets hitpoints are. It now has a 100% chance to hit the head
- **Deathblow** now costs 15 Fatigue (up from 10)
- **Demolish Armor** now deals 60% more Armor Damage (up from 45% more)
- **Distracted** (caused by **Throw Dirt**) now reduces the damage by 20% (down from 35%) and disables the targets Zone of Control during the effect
- **Drink Night Owl Elixir** (from **Hexen** and **Assassins**) now costs 5 AP (up from 2)
- **Drum of War** now costs 30 Fatigue (up from 15) and has a range of 5 tiles (down from unlimited). It now recovers Fatigue equal to 5% of the users Initiative on all affected allies (instead of 15 Fatigue). It now wakes up all allies within 5 tiles. It is no longer usable whie engaged in melee
- **Encourage** (granted by **Supporter**) can no longer make someone confident and it no longer requires the user to have a higher morale than the target per tile distance
- **Encumbrance** is completly reworked. You have 1 Level of Encumbrance (up to a maximum of 4) for every 20 Weight above 30. Travelling costs +1 Fatigue for every level
- **Ethereal Bite** (form **Hollenhunds**) no longer inflicts **Grave Chill**
- **Ethereal Shroud** (form **Hollenhunds**) no longer inflicts **Numbness**. It now inflicts a stacking 2 turns of **Chilled**
- **Explode** (from **Flying Skulls**) is now called **Self Destruct**
- **Flaming Arrow** (granted by **Trick Shooter**) no longer causes an extra morale check on the main target. It now deals 100% Burning Damage (instead of 25% Burning and 75% Piercing Damage)
- **Footwork** (granted by **Footwork**) now costs -1 Action Point for every tile you move during your turn, until you use Footwork or end your turn. It can now only be used once per round. It can now be used even while not in the Zone of Control of an enemy
- **Frostbound** (from Barrowkin) no longer builds up 2 Fatigue, when you start your turn next to those Barrowkins. Instead it now applies **Worn Down** on everyone, starting their turn adjacent to those enemies
- **Hand-to-Hand Attack** now costs 3 Action Points (down from 4) and it is now enabled if you carry an empty throwing weapon in your main hand.
- **Hex** (from **Hexen**) now costs 4 Action Points (up from 3), 20 Fatigue (up from 5), has a range of 6 tiles (down from 8) and no longer has a cooldown before it can first be used. It now causes the user to take 50% less Hitpoint damage during its effect
- **Hold Steady Skill** is completely reworked for the player: It now costs 7 Action Points (unchanged) and 40 Fatigue (up from 30) and is no longer restricted to "once per battle". It now targets a tile (range of 4) and affects all tiles within 1 tile of that target (up to 7). It grants all allies of your faction on those tiles the **Hold Steady Effect** for 2 rounds. NPCs still use the Reforged version of **Hold Steady Skill**
- **Hold Steady Effect** (granted by **Hold Steady**) no longer grants +10 Melee Defense or +10 Ranged Defense. It now grants the **Entrenched** perk
- **Insect Swarm** now disables the targets Zone of Control during its effect. It no longer reduces the Initiative. It now reduces the combat stats by 30% (down from 50%). It now costs 3 Action Points (down from 6) and has a maximum range of 4 tiles (down from 7)
- The lightning strikes, triggered by **Lightbringer** are reworked the following way: They now deal 10-15 (down from 15-20) Non-Attack (previously Attack) Burning damage (previously undefined damage) to the head (previously to the body)
- **Lunge** now has also -10% additional Hitchance for NPCs (down from 0%). Its damage scaling from Initiative has been reworked: It now deals 1% less damage per Initiative below 100 and it deals 1% more damage per Initiative above 100 (up to a maximum of 75% more). It is no longer affected by **Crowded**
- **Net Effect** (caused by **Throw Net**) no longer affects the Initiative of the target. It now applies 50% less Melee Defense (up from 25%) and 50% less Ranged Defense (up from 45%)
- **Net Pull** now costs 30 Fatigue (up from 25)
- **Night Effect** now causes -3 Vision (down from -2)
- **Onslaught** is completely reworked for the player: It now costs 7 Action Points (unchanged) and 40 Fatigue (up from 30) and is no longer restricted to "once per battle". It now targets a tile (range of 4) and affects all tiles within 1 tile of that target. It grants all allies of your faction on those tiles the **Onslaught Effect** for 2 rounds. NPCs still use the Reforged version of **Onslaught Skill**
- **Onslaught Effect** (granted by **Onslaught**) no longer grants one use of **Line Breaker** skill, +10 Melee Skill or +20 Initiative. It now grants the
**Pathfinder**, **Vigorous Assault** and **Elusive** perks
- **Passing Step** (granted by **Tempo**) can now be used no matter the damage type of the attack or whether you have something in your offhand. It now has 0 additional fatigue cost (down from 2)
- **Perforate** (granted by **Fencer**) now costs 5 Action Points (down from 6) and has 0% additional Hitchance (up from -10%)
- **Pound** no longer has +10% Armor Penetration on a hit to the head or 30% chance to stun on a hit
- **Puncture** now requires the target to be surrounded by at least 2 enemies. It is now affected by **Double Grip** but deals 15% less damage at all times
- **Pummel** is now an Attack. It now costs 4 AP, when used with a One-Handed Hammer
- **Recover** now applies the same Initiative debuff as using **Wait**. It now recovers Fatigue equal to 50% of your Stamina (instead of 50% of your Fatigue). It no longer sets the remaining Action Points of the character to 0. Its action point cost can never be higher than your maximum action points
- **Release Falcon** now targets a tile at most 7 tiles away from the user and reveals all tiles in a radius of 8 tiles around that target
- **Reload Handgonne** now costs 25 Fatigue (up from 20)
- **Reverse Grip** (Versatile Swordsman) now adds -1 Reach while active (down from -30% less)
- **Riposte** now costs 3 Action Points (up from 2), 15 Fatigue (down from 25). It now grants +10 Melee Defense during its effect. It is now disabled when you get hit or after your first counter-attack. Riposte no longer has a penalty to Hitchance. It can now be used multiple times per round
- **Sanguine Curse Skill** (**Necorsavant Lord**) can now target empty tiles and affects all enemies on that tiles and its adjacent tiles. It trigger a mental morale check on every affected character with a difficulty of 30 and applies **Sanguine Curse Effect** on a success
- **Sanguine Curse Effect** is completely reworked. It lasts 2 rounds. Once per round, if the characters moves a tile, deal 15 direct hitpoint damage to it and recover hitpoints on the Necrosavant Lord equal to the damage dealt. The effect is removed when the Necrosavant Lord dies
- **Shieldwall** effect is now called **Shieldwalling**
- **Shuffle** (granted by **Dynamic Duo**) no longer puts your partner to the next position in the turn order. It now costs 0 Action Points and 5 Fatigue on all tile types
- **Poisoned (Spider)** now also reduces the Hitpoints Recovery of the target by 50%
- **Poisoned (Goblin)** no longer reduces the Initiative
- **Stab** now costs 3 Action Points (down from 4), 8 Fatigue (up from 7) and is 20% less effective in inflicting Injuries
- **Strike Down** now has a 100% Chance to Stun (up from 75%) and has a Stun Duration of 1 Turn (down from 2)
- **Swallow Whole** (from **Large Nachzehrer**) can no longer be used while rooted
- **Take Aim** (granted by **Crossbow and Firearm Mastery**) now costs 3 Action Points (up from 2). It now also lowers the Fatigue cost of your next Crossbow or Firearm Attack by 100%. It can now be used with any Firearm instead of only being restricted to the **Handgonne**. **Take Aim** with Firearms no longer enlarges the AoE beyond 6 tiles, when aiming at close range
- **Taunt** (granted by **Taunt** perk) now has a Range of 4 tiles (up from 3)
- **Thresh** no longer has 20% chance to stun on a hit
- **Throw Axe** now has a 50% chance to decapitate (up from 0%) and 25% chance to disembowel (up from 0%)
- **Throw Net** now costs 4 Action Points (down from 5), has a Range of 3 (up from 2) and no longer requires the targets Base Reach to be below a certain value
- **Unleash Wardog** (from **Wardog** item) now costs 1 AP (down from 3) and 5 Fatigue (down from 15). The **Wardog** item now applies -2 AP while not unleashed
- **Unleash Warhound** (from **Warhound** item) now costs 1 AP (down from 3) and 5 Fatigue (down from 15). The **Warhound** item now applies -2 AP while not unleashed
- **Unleash Wolf** (from **Wolf** item) now costs 1 AP (down from 3) and 5 Fatigue (down from 15). The **Wolf** item now applies -2 AP while not unleashed
- **Unnerving Presence** (From Barrowkin Huskarl) now has +0 Difficulty for the Morale Check it inflicts (down from +10)
- **Wail** (from **Klagmutter**) now costs 5 Action Points (down from 6)
- **Weave Web** (from **Webknecht**) now costs 50 Fatigue (up from 25). It no longer has any cooldown
- **Whip** (from **Goblin Overseer**) can no longer be used while engage in melee
- **Withered** no longer reduces Stamina or Fatigue Recovery. It now causes Non-Attacks to cost 50% more Fatigue per remaining turns on the effect duration

Skill nerfs as a result of the Reach system:
- **Gash** now has 0% additional Hitchance (down from 5%)
- **Hook** now has 0% additional Hitchance (down from 10%)
- **Impale** now has 0% additional Hitchance (down from 10%)
- **Lightbringer** now has 0% additional Hitchance (down from 10%)
- **Overhead Strike** now has 0% additional Hitchance (down from 5%)
- **Prong** now has 0% additional Hitchance (down from 10%)
- **Repel** now has 0% additional Hitchance (down from 10%)
- **Rupture** now has 0% additional Hitchance (down from 5%)
- **Swing** now has -10% additional Hitchance (down from -5%)
- **Slash** now has 0% additional Hitchance (down from 5%)
- **Split** now has -10% additional Hitchance (down from -5%)
- **Strike** now has 0% additional Hitchance (down from 5%)
- **Thrust** now has 0% additional Hitchance (down from 10%)

### Perks

Side-By-Side: https://darxo.github.io/perk-forge/compare.html?ds=reforged,hardened

- **Angler** no longer increases the cost of **Break Free** on the target. It now staggers every character that you net. **Net Pull** now has a Range of 3 (up from 2)
- **Anticipation** is completely reworked: Take less Damage from the first 2 Attacks you, or your shield receive each battle. This reduction is a percentage equal to your current Ranged Defense plus an additional 10% for each tile between the attacker and you
- **Axe Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer grants **Hook Shield**. It now causes **Split Shield** to apply **Dazed** for 1 turn
- **Backstabber** is rewritten. It now grants +5% Hitchance per character surrounding your target, except the first one. It now also affects ranged attacks
- **Bags and Belts** now also includes two-handed weapons but no longer grants Initiative
- **Battle Fervor** is completely reworked. It grants 10% more Resolve. It also grants 10% more Melee Skill, Melee Defense, Ranged Skill and Ranged Defense while at Steady Morale
- **Battle Flow** now recovers 15% of your Stamina (instead of 10% of your Base Stamina)
- **Battle Forged** no longer has any prerequisites. It no longer provide any Reach Ignore
- **Bestial Vigor** is completely reworked. It is now called **Backup Plan** and grants the skill **Backup Plan** which can be used once per battle to recover 7 Action Points and disable all Attack-Skills for the rest of this turn. It has been removed from the **Wildling** perk group and added to the **Tactician** perk group at Tier 2
- **Bully** is completely reworked. It now grants 10% more damage against anyone with a lower morale than you. It also grants +5 Melee Defense against anyone with less maximum Hitpoints than you
- **Between the Ribs** no longer requires the attack to be of piercing type. It now also lowers your chance to hit the head by 10% for each surrounding character
- **Bloodlust** (no longer available) is completely reworked. It now grants 10% more damage against bleeding enemies and makes you receive 10% less damage from bleeding enemies
- **Bolster** (granted by **Polearm Mastery**) now requires a Polearm equipped, instead of any weapon with a Reach of 6 or more. It can now only trigger once per round. It can now trigger while engaged in melee. It can now only make at most one ally confident per attack
- **Bone Breaker** is completely reworked. It now causes Armor Damage you deal to be treated as additional Hitpoint damage for the purpose of inflicting injuries
- **Bow Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer grants +1 Vision
- **Bullseye** no longer reduces the penalty for shooting behind cover. It also no longer works with **Take Aim**. It now provides 20% Armor Penetration (up from 10% and 20% resepctively). It no longer works with AoE attacks
- **Bulwark** is completely reworked. It now grants additional Resolve equal to 5% of your current combined Head and Body Armor condition
- **Brawny** no longer grants Initiative
- **Calculated Strikes** now lowers Initiative by 15% (down from 20%)
- **Cheap Trick** now affects all attacks of a skill, when you use it with an AoE skill
- **Cleaver Mastery** is completely reworked. It still makes Cleaver Skills cost 20% less Fatigue and grants +10% Hitchance when using **Disarm**. You now deal +50% Critical Damage when hitting the Body of someone who is disarmed or who doesn't wield a Weapon
- **Colossus** now grants +15 Hitpoints, instead of 25% more Hitpoints
- **Command** can now be used on fleeing allies. In this case it triggers a positive morale check first. Then, if they are not fleeing, they are moved forward in the turn order, like before
- **Combo** is reworked. It now reduces the cost of all skills you haven't used yet this turn by 2 Action Points, except the first skill you use each turn
- **Concussive strikes** is completely reworked. It is now called **Shockwave** and it makes it so your kills or stuns with maces will daze all enemies adjacent to your target for 1 turn
- **Crossbow and Firearm Mastery** now makes skills cost 20% less Fatigue (down from 25%). It now grants +1 Vision while you wear a Helmet with a Vision Penalty. It no longer reduces the reload cost of **Heavy Crossbows** by 1
- **Dagger Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer grant any reach ignore. It now reduces the action point cost of the first offhand skill each turn to 0, if your offhand item has a weight lower than 10
- **Decisive** no longer grants 15% more Resolve at 1 Stack
- **Death Dealer** is completely reworked. It now grants 5% more damage with AoE-Attacks for every enemy within 2 tiles. It also removes any rooted effects, whenever you use an AoE Attack
- **Deep Impact** is now called **Breakthrough** and has been completely reworked. It grants the **Pummel** skill, which can now be used with any hammer. Your knockback chance with **Shatter** is now equal to your **Ranged Skill**, as a percentage. **Shatter** now knocks enemies back an additional tile for every 40 **Ranged Skill** you have. **Stagger** chance with **Shatter** is now equal to your **Initiative**, as a percentage
- **Discovered Talent** is completely reworked. When you pick it, it now grants 3 Talent stars in a random attributes that you have none in and a random **Fighting Style** Perk Group. It can no longer be learned, while you have any pending Level-Up
- **Dismantle** has been completely reworked. It now grants +20% Armor Damage and 100% more Shield Damage
- **Dismemberment** no longer causes any morale checks. It now grants +20% chance to hit the body part with the most temporary injuries. This perk no longer requires the attack to be cutting damage in order to upgrade injuries
- **Dodge** now grants 5% of Initiative as extra Melee Defense and Ranged Defense for every empty adjacent tile (down from always 15%)
- **Double Strike** now grants 25% more damage (up from 20%). It now works with ranged attacks and the damage bonus is no longer lost when you swap weapons
- **Duelist** is completely reworked. It now only works for one-handed weapons. It grants 30% Armor Penetration and +2 Reach while adjacent to 0 or 1 enemies and it grants 15% Armor Penetration and +1 Reach while adjacent to 2 enemies
- **Dynamic Duo** no longer grants Melee Skill or Melee Defense. It no longer reduces hitchance and damage when attacking your partner. It now grants +20 Resolve and +20 Initiative, while the only adjacent allies next to your and your partner are each other
- **En Garde** is completely reworked. It now grants +10 Melee Skill while it is not your turn. It also makes it so **Riposte** is no longer disabled when you get hit or deal a counter attack (so like in Vanilla), and it recovers 1 Action Point whenever an opponent misses a melee attack against you
- **Entrenched** has been completely reworked. It now grants +5 Resolve per adjacent ally, +5 Ranged Defense per adjacent obstacle and 10% more Ranged Skill if at least 3 adjacent tiles are allies or obstacles
- **Executioner** no longer works against stunned or sleeping targets. It now works against all rooted targets instead of just a select subset of those effects
- **Exploit Opening** is completely reworked. It now grants a stacking +10% chance to hit whenever an opponent misses an attack against you. Bonus is reset upon landing a hit (just like Fast Adaptation)
- **Fast Adaptation** can now trigger multiple times per Attack-Use
- **Fencer** is completely reworked. It requires either a One-Handed Sword or a Fencing Sword. Your weapon loses 50% less condition. **Lunge** costs -1 Action Point. Unlock **Perforate**
- **Feral Rage** is completely reworked: Gain 1 Rage Stack whenever you miss a Non-AoE Attack or get hit by an Attack from an enemy, up to a maximum of 4 Stacks. Lose all Rage Stacks when you hit with a Non-AoE Attack. Deal 25% more Damage with Non-AoE Attacks for each Rage Stack. While you have at least 4 Rage Stacks, become Immune to Stuns and take 20% less Hitpoint Damage
- **Flail Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer grants +5% HitChance with **Thresh** and it no longer grants the **From all Sides** perk. You now gain the **From all Sides** effect until the start of your next turn, after you use a Flail Skill. This effect makes you count twice for the purpose of surrounding adjacent enemies
- **Flail Spinner** now has a 100% chance to procc (up from 50%) but will only target a random different valid enemy
- **Formidable Approach** is completely reworked. During your turn, moving next to an enemy that has less maximum Hitpoints than you, removes Confident from them. During your turn, moving next to an enemy grants +15 Melee Skill against them until they damage you or you move away from each other
- **Fortified Mind** now grants +25 Resolve (instead of 25% more) and you lose Resolve equal to the Weight of your Helmet
- **Footwork** perk no longer grants **Sprint**
- **Fresh and Furious** is completely reworked. It now makes all Attacks cost -5 Action Points. After you use any Attack during your turn, this effect gets disabled until you use **Recover**
- **From All Sides** (enemy only perk) is completely reworked. You now gain the **From all Sides** effect until the start of your next turn, after you use a Attack Skill. This effect makes you count twice for the purpose of surrounding adjacent enemies
- **Fruits of Labor** is reworked. It now grants 5% more Hitpoints, Stamina, Resolve and Initiative
- **Ghostlike** has been completely reworked. It no longer has any requirements. It now grants 50% of your Resolve as extra Melee Defense during your turn. When you start or resume your turn not adjacent to enemies, gain +15% Armor Penetration and 15% more damage against adjacent targets until you wait or end your turn
- **Hammer Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer grants **Pummel** or increases the Armor Damage dealt by **Crush Armor** and **Demolish Armor**. Now 50% of the Armor Damage you deal to one body part is also dealt to the other body part
- **Hybridization** is completely reworked. It is now called **Toolbox** and requires a Throwing Weapon. It grants +1 Bag Slot if you dont have **Weapon Master**. It now causes piercing type hits to the body to apply **Arrow to the Knee** for 1 turn, cutting type attacks to apply **Overwhelmed**, blunt type headshots to apply stagger for 1 turn and any hit with them to stun a staggered opponent and throwing spears to deal 100% more damage to shields
- **Inspiring Presence** no longer requires a banner. Have 10% less Resolve. At the start of each round it grants adjacent allies of your faction +3 Action Points for this turn, if they are adjacent to an enemy and have less Resolve than you. The same target can't be inspired multiple times per turn
- **Iron Sights** is completely reworked. It now grants +1% chance to hit the head with Crossbows and Firearms for every 3 Initiative you have
- **King of all Weapons** is now called **Spear Flurry** and is completely reworked. It now prevents spear attacks from building up any fatigue
- **Kingfisher** is reworked: It grants +2 Reach while you have a net equipped. Netting an adjacent target does not expend your net but prevents you from using or swapping it until that target breaks free or dies. If you move more than 1 tile away from that netted target, lose your equipped net
- **Leverage** is completely reworked. It now reduces the Action Point cost of your first polearm attack each round by 1 for each adjacent ally.
- **Line Breaker** no longer grants **Shield Bash**. It now causes **Knock Back** to stagger the target on a hit
- **Lone Wolf** is now only active if no ally from your company is within 2 tiles
- **Long Reach** now only works while it is NOT your turn. It also stops working while **Stunned** or **Fleeing**
- **Mace Mastery** no longer grants the **Bear Down** perk. It now causes all mace hits to apply dazed for 1 turn when hitting a staggered target. It now also causes the stun from **Strike Down** to last for 1 additional turn
- **Man of Steel** is completely reworked. It now makes you take less Armor Penetration damage from Attacks damage equal your Helmet or Body Armor Weight as a percentage, whichever is lower
- **Marksmanship** is completely reworked. It now grants +10 minimum and maximum damage while there are no enemies within 3 tiles
- **Mauler** is completely reworked. Once per round, during your turn, if you move next to an injured enemy, you recover 3 Action Points
- **Nailed It** is completely reworked. It now works with all attacks and grants 25% chance to hit the head at a distance of 2 tiles. It also makes it so your attacks at a distance of 2 tiles will never hit the cover
- **Nimble** is completely reworked: It now always provides a 60% Hitpoint damage reduction but no longer reduces your armor damage taken. It now increases your armor damage taken by a percentage equal to your combined helmet and armor weight
- **Nine Lives** no longer grants **Heightened Reflexes** for 1 turn when it triggers
- **Offhand Training** is completely reworked. It now reduces the AP cost of tool skills by 1. Wielding a tool in your offhand no longer disables **Double Grip** and while wielding a tool in your offhand, the first successful attack each turn, will stagger your target
- **Onslaught** no longer has a shared cooldown with other brothers who have this perk
- **Opportunist** is completely reworked. After moving 3 tiles during your turn, it grants a -5 Action Point discount throwing attacks, until you use a throwing attack, wait or end your turn. Moving on all terrain costs -2 Fatigue, just like the **Athletic** Trait
- **Overwhelm** can now trigger multiple times per Attack-Use
- **Pattern Recognition** can now trigger multiple times per Attack-Use. It now increases Melee Skill and Melee Defense by +2 for each stack (instead of +3 for the first 5 stacks and +1 for any further stack)
- **Phalanx** is completely reworked. It grants +1 Reach for every adjacent ally with a shield. **Shieldwall** no longer ends, while an adjacent brother also has **Shieldwall** active. It gains a new perk icon
- **Poise** is now called **Flexible** and is completely reworked: It now reduces damage which ignores Armor by 60%. This is reduced by 1% for each combined helmet and body armor weight. You take 2% less Armor Damage from Attacks for every 5 Initiative you have, up to a maximum of 40%.
- **Polearm Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer reduces the Action Point cost of 2 handed reach weapons by 1. It now grants +15% chance to hit for **Repel** and **Hook**.
- **Professional** now reduces the experience gained by 5%
- **Promised Potential** is completely reworked. It transforms into **Realized Potential** 4 levels after picking the perk
- **Quickhands** can now also swap two two-handed weapons, just like in Vanilla. It now stacks with other effects that grant free swaps
- **Rally the Troops** skill and tooltip is streamlined: It now explicitely has a cooldown of 1 round. It can now be used, even after you were rallied by someone else. Multiple uses of **Rally the Troops** can now affect the same character multiple times. Morale Checks now have a penalty of -15 per tile between the target and you (instead of -10 per tile distance). Rallying a fleeing character is now also affected by the distance penalty
- **Rattle** is now called **Full Force** and has been completely reworked. It now causes you to spend all remaining Action Points whenever you attack during your turn and gain 8% more Damage and 8% more Shield Samage per Action Point spent. The effect is double for one-handed weapons
- **Rebuke** is completely reworked. It now grants the **Rebuke Effect** whenever an opponent misses a melee attack against you while it's not your turn, until the start of your next turn. This effect reduces your damage by 25% but will make you retaliate every melee attack miss against you
- **Realized Potential** is completely reworked. It refunds all perks, grants 1 Level-Up and grants 1 random Shared Perk Group. It is not refundable
- **Resilient** is completely reworked: Negative status effects on you last -1 turn (to a minimum of 1). Whenever **stunned** expires on you, become immune to being stunned until the start of your next turn
- **Rising Star** now only grants 20% experience until you are level 12. It now grants +2 Perk Points at Level 12, instead of 5 levels after picking the perk
- **Rush of Battle** is completely reworked. While adjacent to an ally and an enemy, gain 20% more Injury Threshold per adjacent enemy and Skills cost 10% less Fatigue per adjacent ally
- **Sanguinary** is completely reworked. It now causes your Cleaver Attacks to apply 5 additional bleed stacks, if the attack applied at least one bleed stack
- **Savage Strength** now reduces fatigue cost of weapon skills by 20% (down from 25%). It now grants Immunity to Disarm
- **Shield Expert** no longer grants 25% increased shield defenses and no longer prevents fatigue build-up when you dodge attacks. It now grants 50% less shield damage taken and it makes it so enemies will never have Reach Advantage over the shield user
- **Shield Sergeant** is completely reworked. It grants **Shieldwall** effect to all allies who have a shield equipped, at the start of combat. It now causes allies within 3 tiles to imitate shield skills for free that you use during your turn. It also allows you to use **Knock Back** and **Cover Ally** on empty tiles
- **Skirmisher** is completely reworked. 50% less Initiative penalty from Body Armor Weight. Unaffected by **Encumbrance**
- **Small Target** now also reduces the chance to take a hit to the head by 10%
- **Spear Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer provides a free spear attack each turn. Instead it now grants 15% more Melee Skill while you have Reach Advantage
- **Survival Instinct** is completely reworked. It grants 1 stack at the start of each battle. It grants 1 stack, when you get hit by an attack, and you lose 1 stack when you dodge an attack. Every stack grants 10 Melee Defense and 10 Ranged Defense
- **Steady Brace** is now called **Ready to Go** and has been completely reworked. It makes it so your Crossbows and Firearms start each battle loaded, including those carried in the bag, if you have the correct- and enough ammunition equipped
- **Student** no longer grants any experience. It now grants +1 Perk Point when you reach level 8 instead of level 11
- **Strength in Numbers** now grants +2 Resolve for every adjacent ally (down from +5)
- **Sweeping Strikes** is completely reworked. It now grants +5 Melee Defense for every adjacent enemy until the start of your next turn the first time you use a melee attack skill on an adjacent enemy. It still requires a two-handed weapon
- **Swift Stabs** has been completely reworked. It's now called **Hit and Run**. It makes it so all dagger attacks can be used at 2 tiles and will move the user one tile closer before the attack. When the attack hits the enemy, the user is moved back to the original tile
- **Sword Mastery** now makes skills cost 20% less Fatigue (down from 25%). It no longer grants **Passing Step** and it no longer increases the HitChance with **Riposte**. It now causes your attacks against enemies whose turn has already started to lower their Initiative by a stacking 15% (up to a maximum of 90%) until the start of their next turn
- **Target Practice** has been completely reworked. It now makes it 50% less likely for your arrows to hit the cover, when you have no clear line of fire (stronger than vanilla Bullseye)
- **Tempo** is completely reworked. It grants 10% more Initiative until the start of your next turn whenever you move a tile during your turn. It also grants **Passing Step**
- **Through the Gaps** is completely reworked. It causes your piercing spear attacks to always target the body part with the lowest total armor but no longer deal critical damage on a hit to the head
- **Throwing Mastery** is mostly completely reworked. It now makes skills cost 20% less Fatigue (down from 25%). It now grants 30% more damage for your first throwing attack each turn, no matter the range. It now allows swapping any item once per round, after you attacks with a throwing weapon
- **Trick Shooter** is completely reworked. It makes all Bow Skills that you have not used yet this battle, have +15% Hitchance. It also grants the Flaming Arrow skill (instead of the perk)
- **Underdog** is rewritten. It now grants +5 Melee Defense for every character surrounding you, except the first one. Compared to the vanilla implementation this defense is now affected by defense multiplier and by the softcap for defense
- **Unstoppable** is completely reworked. Once per round during your turn, if you hit an enemy with an attack, gain 1 stack up to a maximum of 3. Each stack grants +1 Action Points and 10% more Initiative. Lose 1 stack whenever you use a Non-Attack skill. Lose all stacks when you use recover, get stunned or staggered
- **Vanquisher** is completely reworked. After you step on a corpse that has been created this round, you become Immune to **Displacement** and take 25% less Damage until the start of your next turn. **Gain Ground** (granted by **Vanquisher** perk) is now free
- **Vigorous Assault** is mostly reworked. It now works with all attacks. It no longer provides a fatigue discount. The discount is no longer lost when swapping weapons or using non-attack skills.
- **Weapon Master** now requires 3 unlocked weapon perks in order to be unlockable (up from 1). It now grants +1 Bag Slot at all times. It now requires a Non-Hybrid weapon in order to receive related perks. It now always grants all weapon perks for your equipped non-hybrid weapon
- **Wears it well** now grants 50% of combined Mainhand and Offhand Weight as Stamina and Initiative (Instead of 20% of Mainhand, Offhand, Helmet and Chest Weight)
- **Wear them Down** is completely reworked. It now causes your hits to apply an additional 10 Fatigue on the target and your misses to apply 5 Fatigue. After your attack, if your target is fully fatigued, apply **Worn Down** effect until the end of their turn, which applies 30% less Melee Defense and 30% less Ranged Defense and causes Non-Attack Skills to cost 50% more Fatigue
- **Whirling Death** is completely reworked. It now grants a new active skill which creates a buff for 3 turns granting 25% more damage, +2 Reach and 10 Melee Defense to the user

### Perk Groups
- Add new **Entertainer** perk group. It always appears on **Minstrels**, **Jugglers** and **Belly Dancers**. It can sometimes appear on **Indebted**
- **Bags and Belts** is added to **Light Armor** group and removed from **General** group
- **Between the Eyes** is removed from **Vicious Group** and can no longer appear
- **Berserk** moves to Tier 7 of **Vicious** Perk Group
- **Bone Breaker** moves to Tier 5 (down from Tier 7)
- **Bullseye** moves to Tier 6 (up from Tier 3)
- **Bully** moves to Tier 1 (down from Tier 2)
- **Cheap Trick** moves from **Knave** to Tier 1 of **Entertainer**
- **Colossus** is removed from **Tough** group and added to **Powerful Strikes** group
- **Crippling Strikes** is removed from **Powerful Strikes** and added to **Vigorous** group and **Wildling** group
- **Decisive** is removed from **Vigorous** group and added to **Leadership** and **Soldier** group
- **Death Dealer** is removed from **Agile** and added to **Powerful Strikes**. It moved to Tier 6 (up from Tier 4)
- **Deep Impact** (now **Breakthrough**) moves to T3 (down from Tier 6)
- **Dismantle** moves to Tier 6 (up from Tier 2)
- **Dismemberment** moves to Tier 2 (down from Tier 6)
- **Dodge** is removed from **Light Armor** group
- **Duelist** is removed from **Shield** group
- **Dynamic Duo** is removed from **Fast** group and added to **Agile** group
- **Exploit Opening** moves to Tier 2 (up from Tier 1)
- **Exude Confidence** is removed from **Soldier** group and added to **Vigorous** group
- **Fearsome** moves to Tier 5 of **Vicious** Perk Group
- **Wear them Down** is added to **Fast** group in Tier 3
- **Footwork** moves to Tier 1 (down from Tier 5)
- **Footwork** is added to Tier 1 of the **Fencer** perk group
- **Ghostlike** is now Tier 5 (up from Tier 4)
- **Inspiring Presence** added to **Noble** group
- **King of all Weapons** (now **Spear Flurry**) moves to Tier 6 (down from Tier 7)
- **Leverage** moves to Tier 7 (up from Tier 3)
- **Line Breaker** moves to Tier 5 (up from Tier 4)
- **Long Reach** moves to Tier 2 (down from Tier 7)
- **Man of Steel** moves to Tier 3 (down from Tier 7)
- **Marksmanship** is added to **Ranged** group. It is no longer a special perk
- **Mauler** moves to Tier 2 (down from Tier 6)
- **Menacing** moves to Tier 3 (up from Tier 1)
- **Onslaught** moves to Tier 3 (down from Tier 4)
- **Overwhelm** is removed from **Ranged** group
- **Pathfinder** moves to Tier 3 (up from Tier 1). It is removed from **Wildling** group and added to **Leadership** group
- **Phalanx** moves to Tier 3 (up from Tier 2 (Shield Group) and up from Tier 1 (Militia Group))
- **Polearm Mastery** and **Fortified Mind** are removed from the **Leadership** group
- **Rally the Troops** moves to Tier 3 (up from Tier 2). It is added to **Soldier** group
- **Rattle** (now **Full Force**) moves to Tier 6 (up from Tier 3)
- **Rebuke** moves to Tier Tier 7 (up from Tier 5)
- **Rising Star** moves to Tier 6 (down from Tier 7)
- **Rotation** is removed from **Trained**
- **Sanguinary** moves to Tier 6 (up from Tier 2)
- **Shield Expert** moves to Tier 4 (up from Tier 3)
- **Shield Sergeant** moves to Tier 4 (up from Tier 3)
- **Student** is added to **General** group. It is no longer a special perk
- **Survival Instinct** is removed from **Vigorous** group and added to **Tough** group
- **Tricksters Purses** moves to Tier 3 (up from Tier 1)
- **Underdog** moves to Tier 3 (down from 5)
- **Vigorous Assault** is removed from **Swift Strikes** group
- **Knave** no longer guarantees the **Dagger** perk group. Now it is just twice as likely. It also no longer guarantees the **Nimble** perk group
- **Leadership** perk group is now part of the **Shared** perk group collection and will compete with shared perk groups
- **Soldier Group** no longer guarantees **Professional perk** or **Trained Group**. Instead it only applies a 2.5x multiplier for **Trained Group**
- **Tactician** is now a **Special** perk group and no longer replaces a shared perk group, when it appears
- **Tough** group now uses the icon of **Killing Frenzy**
- **Wildling** no longer prevents the perk groups **Ranged**, **Gifted** and **Leadership** from appearing

### Backgrounds

- The default amount of Weapon Perk Groups appearing on any Background is now 4 (up from 3)
- **Assassin** now has +5 to minimum Ranged Skill (up from 0) and +10 to maximum Ranged Skill (up from 0)
- **Bowyer** now has -5 minimum Hitpoints (down from 0), +15 minimum Ranged Skill (up from +10) and +15 maximum Ranged Skill (up from +10)
- **Butcher** loses the Hitchance Bonus with **Butchers Cleaver**
- **Executioner** no longer unlocks **Executioner** perk for free, but he still gains access to it on his perk tree
- **Farmhand** loses the Hitchance Bonus with **Pitchforks** and **Hooked Blades**
- **Hedge Knight** now has 67 minimum Hitpoints (up from 62)
- **Indebted** now randomly roll any one of the exclusive perk groups (except pauper). Their stat ranges are reverted to how they are in vanilla
- **Lumberjack** loses the Hitchance Bonus with **Woodcutter's Axe** and **Hatchet**
- **Miner** loses the Hitchance Bonus with **Pickaxe**
- **Oathtaker** now spawn with +1 Weapon Group (down from +2). **Oathtaker** (outside of the Oathtaker origin) no longer gain random oaths every 15 days
- **Pimp** now has 0 to minimum Melee Skill (up from -5) and +5 to maximum Melee Skill (up from -5)
- **Shepherd** loses the Hitchance Bonus with **Slings**
- **Swordmaster** no longer has **Sword Mastery** unlocked by default. They now cost 1400 Crowns (down from 2400). They now come with 4 Weapon Masteries (up from 1). They can now have a talent in Ranged Defense (just like in Vanilla)
- **Thiefs** can now roll a maximum Ranged Defense of 10 (down from 13)

### Traits

- **Pit Fighter** now grants +1 Resolve during Arena Fights for each Arena Fight you have won so far
- **Arena Fighter** no longer grants +5 Resolve. On top of the bonuses from the previous rank, it now also grants 50% more chance to survive, if struck down while fighting in the Arena.
- **Arena Veteran** no longer grants +10 Resolve or 50% more chance to survive, if struck down. On top of the bonuses from the previous rank, you now also gain +15 global Resolve while you have the most Arena Wins out of all of your brothers
- **Ailing** now also makes temporary injuries you receive during combat last 50% longer
- **Brute Trait** now grants 15% more damage instead of 15% more hitpoint damage. It is no longer negated by **Steelbrow** or enemies who are immune to critical damage
- **Huge** no longer increases the Reach by 1
- **Impatient** trait is completely reworked. It now grants +15 Initiative, -5 Melee Defense and -5 Ranged Defense
- **Irrational** will no longer appear on recruits
- **Night Blind** now causes -2 Vision during night (down from -1)
- **Night Owl** now grants +2 Vision during night (up from +1)
- **Lucky** no longer grants a chance to reroll incoming attacks. It now provides a 5% chance to avoid damage from any source
- **Tiny** no longer reduces the Reach by 1
- **Weasel** now provides an additional 25 Melee Defense during that brothers turn while fleeing

### Injuries

- All temporary Injuries with an Injury Threshold of 25% now have an Injury Threshold of 20%
- Injuries now require 2 Medicine Supplies per day (up from 1)
- Injuries now have a 50% chance to improve each day when you have no remaining Medicine Supplies (up from 0%)
- **Collapsed Lung** no longer reduces the Stamina. Instead it now disables the use of **Recover**
- **Cut Leg Muscles** now inflict 30% less Melee Skill and Initiative (down from 40% less)
- **Crushed Windpipe** no longer reduces the Stamina. Instead it now disables the use of **Recover**
- **Dislocated Jaw** now causes you to have 30% less Resolve during your turn, instead of only while using Non-Attacks
- **Dislocated Shoulder** no longer reduces the maximum available Action Points by 3. Instead it now increases the Action Point cost of all skills by 3
- **Fractured Skull** now causes the character to receive +50% Critical Damage on a hit to the head. It grants -1 Vision (down from -2), 30% less Melee Skill (down from 50%), 30% less Ranged Skill (down from 50%), 30% less Melee Defense (down from 50%), 30% less Ranged Defense (down from 50%) and 30% less Initiative (down from 50%)
- **Pierced Lung** now reduces Stamina by 30% (down from 60%) and disables the use of **Recover**
- **Grazed Neck**, **Cut Artery** and **Cut Throat** are no longer removed, when bandaged
- **Grazed Neck**, **Cut Artery** and **Cut Throat** no longer deals damage over time
- **Grazed Neck** now applies 1 stack of bleed when inflicted
- **Cut Artery** now applies 3 stack of bleed when inflicted
- **Cut Throat** now applies 6 stack of bleed when inflicted

### Misc

- **Bandage Ally**, **Use Antidote**, **Goblin Whip**, **Serpent Hook**, **Shoot Bolt**, **Shoot Stake** and **Retreat** can now be used while inside **Smoke**
- **Bandage Ally** and **Use Antidote** can now target allies that are inside **Smoke**
- Add new **Battle Song** skill while holding a **Lute** for applying a temporary Resolve buff to nearby allies
- All Weapon Attacks that deal neither 0% nor 100% Armor Penetration will now inherit the Armor Penetration value of the weapon they come from
- Add sound effect for **Cheap Trick**, **Hold Steady**, **Onslaught** and **Take Aim** skills
- Knockback of all skills is reworked and standardized. It still always knocks someone back in a straight line, if user and target are on the same axis and there is space behind the target. In all other cases the destination is now random, instead of fixed/clock-wise
- Add NPC-Only perk **Drum Mastery**: **Drums of War** has +3 Radius. **Drums of War** recovers and additional 5 Fatigue and removes Dazed from all affected allies
- Add NPC-Only perk **Forestbond**. It recovers 3% Hitpoints per adjacent tree obstacle at the start of each turn
- Add NPC-Only perk **Judgement**. It grants +10% Hitchance against anyone whose turn has already started.
- Add NPC-Only perk **Ethereal**. It grants +10 Melee Defense and +10 Ranged Defense against Attacks for each tile between the Attacker and you
- Add new **Explosive** Effect and **Explode** skill  for **Flying Skulls**, which replaces their built-in on-death effect and provides a better explanation of it. **Explode** deals 25-35 (from 20-40) Fire Damage (instead of unspecified damage)

## Items

### Weapons

- **Ancestral Sword** now deals 42-47 Damage (up from 40-45), 85% Armor Damage (up from 80%), 8 Weight (up from 6), 72 Condition (up from 52) and costs 3000 Crowns (up from 1000)
- **Ancient Bladed Pike** now deals 55-75 Damage (down from 55-80), 130% Armor Damage (up from 125%), has 42 Condition (up from 30) and costs 800 Crowns (up from 600). It gains the **Spear** Weapontype
- **Ancient Spear** now deals 30-40 damage (up from 20-35), has 10 Weight (up from 6) and costs 750 Crowns (up from 150)
- **Ancient Sword** loses **Stab** and gains **Deathblow** (costing 5 Action Points and 15 Fatigue)
- **Barrowkin Axe** now deals 35-50 Damage (up from 30-45), 130% Armor Damage (up from 120%), 30% Armor Penetration (down from 35%), 16 Shielddamage (up from 14), has 4 Reach (up from 3), 80 Condition (up from 76) and costs 2300 Crowns (up from 800). It no longer uses different visual variants
- **Barrowkin Battle Axe** now deals 60-80 Damage (up from 45-65), 140% Armor Damage (up from 135%), +0% Headshot Chance (down from +5%), 12 Weight (down from 14), 32 Shielddamage (up from 24), 64 Condition (down from 72), 6 Reach (up from 5) and costs 1700 Crowns (up from 1650). It no longer has any discount on its weapon skills, loses **Chop** and gains **Roundswing**. It no longer uses different visual variants
- **Barrowkin Cleaver** now deals 45-55 Damage (up from 30-45), 85% Armor Damage (up from 80%), 25% Armor Penetration (down from 30%), 4 Reach (up from 3), 12 Weight (up from 10), 80 Condition (up from 60) and costs 1900 Crowns (up from 650)
- **Barrowkin Greataxe** now deals 80-100 Damage (up from 80-95), 40% Armor Penetration (down from 45%), 32 Shielddamage (down from 40), 80 Condition (down from 88), 6 Reach (up from 5) and costs 2800 Crowns (Up from 2000)
- **Barrowkin Long Blade** now deals 60-85 Damage (up from 55-70), 30% Armor Penetration (down from 35%), +5% Headshot Chance (down from +10%), 7 Reach (up from 6), 64 Condition (up from 60) and costs 1600 Crowns (down from 2400)
- **Named Barrowkin 2H Axe** is now fully based on the **Barrowkin Greataxe** instead of a **Bardiche**
- **Named Barrowkin 2H Sword** is now based on a **Warbrand**. Additionally it gains **Split**, deals 60-80 Damage (up from 55-75) and has 14 Weight (up from 12)
- **Battle Axe** now deals 60-80 Damage (up from 50-70), 32 Shield Damage (up from 26), has 10 Weight (down from 14), 140% Armor Damage (up from 125%), 0% Headshot Chance (down from 5%) and costs 1200 Crowns (down from 1950). It now has the skills **Split Man**, **Round Swing** and **Split Shield**. Named **Battle Axes** will no longer appear
- **Berserk Chain** now has 40% Armor Penetration (up from 30%), 4 Reach (down from 5) and deals 65-100 Damage (down from 60-110)
- **Boondock Bow** now deals 30-45 Damage (up from 25-40), has 50% Armor Damage (down from 55%) and 40% Armor Penetration (up from 35%)
- **Broken Ancient Bladed Pike** now deals 130% Armor Damage (up from 80%). It gains the **Spear** Weapontype
- **Cruel Falchion** is now a Sword/Dagger hybrid. It now also grant **Stab**
- **Crossbow** now has 60% Armor Penetration (up from 50%), 50% Armor Damage (down from 70%) and costs 900 Crowns (up from 750)
- **Composite Bow** now costs 800 Crowns (up from 400)
- **Cudgel** now deals 45-65 damage (up from 30-50), has 120% Armor Damage (up from 90%), has 4 Reach (up from 3), costs 600 Crowns (up from 300). **Bash** now costs 5 AP (up from 4). It loses **Knock Out** and gains **Strike Down**
- **Dagger** now deals 20-30 Damage (from 15-35) and has 50% Armor Damage (down from 60%)
- **Drum** is now lootable. It now now has 10 Weight (up from 0) and costs 400 Crowns (up from 0)
- **Estoc** now has 6 Reach (up from 5)
- **Executioners Sword** now deals 130-140 Damage (up from 95-110), has 120% Armor Damage (up from 90%), 25% Armor Penetration (down from 35%), 32 Shield Damage (up from 16) and 26 Weight (up from 12). It now has -15% Hitchance at all times
- **Goblin Skewer** are now a Spear/Dagger hybrid. **Thrust** is replaced with **Stab**. **Riposte** is removed
- **Goedendag** no longer grants **Cudgel** skill. It loses **Knock Out** and gains **Strike Down**
- **Fighting Axe** now costs 2300 crowns (down from 2800)
- **Firelance** now also has the **Firearm** weapontype
- **Flail** now deals 30-55 damage (up from 25-55) and has 3 Reach (down from 4)
- **Gnarly Staff** now has 8 Weight (up from 4)
- **Goblin Pike** gains the **Spear** Weapontype
- **Greatsword** loses **Split Shield**. It now costs 2000 Crowns (down from 2400)
- **Halberd** loses the **Polearm** weapon type, has 6 Reach (down from 7), 14 Weight (down from 18) and costs 1600 Crowns (down from 2500). It now has the skills **Strike** (same skill as **Long Axe**) and **Demolish Armor**
- **Head Chopper** now has 4 Reach (up from 3)
- **Head Splitter** now has 4 Reach (up from 3) and deals 20 Shield Damage (up from 16)
- **Heavy Crossbow** now has 60% Armor Penetration (up from 50%), 50% Armor Damage (down from 75%) and +2 Fatigue Cost for its weapon skills
- **Hooked Blade** now deals 40-60 Damage (down from 40-70) and costs 550 Crowns (down from 700)
- **Hunting Bow** now has 50% Armor Damage (down from 55%) and costs 800 Crowns (up from 600)
- **Knife** now deals 15-20 Damage (down from 15-25)
- **Light Crossbow** now has 60% Armor Penetration (up from 50%), 50% Armor Damage (down from 60%) and costs 400 Crowns (up from 300)
- **Longsword** now deals 45-55 damage (down from 65-85) has Armor Penetration of 30% (up from 25%), 75% Armor Damage (down from 100%), +0% Headshot Chance (down from +5%), 6 Reach (up from 5) and costs 1200 Crowns (down from 2400). It loses **Overhead Strike** and gains **Swing**. Its skills no longer have any discount. It can no longer appear as a named weapon
- **Lute** now has 6 Condition (up from 2), 50% Armor Damage (up from 10%) and costs 200 Crowns (up from 120). It gains the **Mace** Weapontype. It loses **Knock Out** and gains **Strike Down**
- **Military Cleaver** now has 3 Reach (down from 4)
- **Military Pick** now has 10 Weight (up from 8)
- **Pickaxe** now has 12 Weight (up from 10)
- **Pike** gains the **Spear** Weapontype
- **Player Banner** now causes -5 to Ranged Defense and it grants **Repel**
- **Poleflail** now has 5 Reach (down from 6) and costs 1600 Crowns (up from 1400). Its skills **Flail** and **Lash** now cost 6 Action Points (up from 5)
- **Qatal Dagger** now has 50% Armor Damage (down from 70%)
- **Reinforced Boondock Bow** now deals 40-55 Damage (up from 30-50), has 50% Armor Damage (down from 60%) and 40% Armor Penetration (up from 35%)
- **Reinforced Wooden Poleflail** now has 5 Reach (down from 6). Its skills **Flail** and **Lash** now cost 6 Action Points (up from 5)
- **Rondel Dagger** now deals 25-35 Damage (from 20-40), has 50% Armor Damage (down from 70%) and costs 500 Crowns
- **Rusty Warblade** loses **Decapitate** and gains **Split**
- **Short Bow** now deals 35-50 damage (up from 30-50), has a Range of 6 (down from 7) and costs 300 Crowns (up from 200)
- **Skull Crusher** now has a Weight of 40 (down from 45)
- **Spetum** now has 7 Reach (up from 6), 12 Weight (down from 14) and costs 900 Crowns (down from 1050). The named variant now costs 2800 Crowns (down from 3500)
- **Spiked Impaler** now has 80% Armor Damage (up from 75%) now has +2 Fatigue Cost for its weapon skills
- **Swordstaff** now has 12 Weight (up from 10). **Overhead Strike** no longer has a Reach Penalty
- **Thorned Whip** now deals 20-35 Damage (up from 15-25), has 10 Weight (up from 6), has a Condition of 25 (down from 40) and costs 600 Crowns (up from 400)
- **Three-Headed Flail** now attacks 2 times per skill use (down from 3) and deals 50% weapon damage per attack (up from 33%). It now has 3 Reach (down from 4) and deals 30-60 Damage (down from 30-75)
- **Throwing Spears** no longer inflict any fatigue when hitting a shield. They now have 4 Weight (down from 6) and costs 60 Crowns (down from 80)
- **Tree Limb** now deals 40-60 damage (up from 25-40), deals 90% Armor Damage (up from 75%), has 4 Reach (up from 3), 18 Weight (down from 20), costs 450 Crowns (up from 150). **Bash** now costs 5 AP (up from 4). It loses **Knock Out** and gains **Strike Down**
- **Two-handed Falchion** now deals 45-65 Damage (down from 50-65) and has 5 Reach (up from 4)
- **Two-handed Flail** now has 40% Armor Penetration (up from 30%), 4 Reach (down from 5), deals 55-90 Damage (down from 60-95) and costs 1800 Crowns (up from 1400)
- **Two-handed Wooden Hammer** now deals 40-60 Damage (down from 40-70), 200% Armor Damage (up from 150%) and costs 600 Crowns (up from 500)
- **Two-handed Wooden Flail** now has 40% Armor Penetration (up from 30%), 4 Reach (down from 5), deals 35-65 Damage (instead of 40-60) and costs 600 Crowns (up from 500). It no longer has any discount on its weapon skills
- **War Bow** now has 50% Armor Damage (down from 60%), 8 Weight (up from 6) and +2 Fatigue Cost for its weapon skills
- **Warbrand** now deals 65-75 damage (up from 50-75), has a Armor Penetration of 30% (up from 20%), 12 Weight (up from 10), +0% Headshot Chance (down from +5%) and costs 2600 Crowns (up from 1600). It loses **Split** and gains **Riposte**. Its skills no longer have a custom cost. The **Named Warbrand** no longer has any custom damage bonus
- **Warhammer** now has 12 Weight (up from 8)
- **Warfork** now has 14 Weight (up from 10) and costs 400 Crowns (down from 600)
- **Warscythe** now deals 55-75 Damage (down from 55-80), 120% Armor Damage (up from 105%) and costs 1000 Crowns (up from 700)
- **Wonky Bow** now deals 30-45 damage (down from 30-50) a Range of 6 (down from 7), 0% Hitchance bonus (up from -10%) and costs 150 Crowns (up from 100)
- **Woodcutters Axe** now deals 40-65 damage (from 35-70) and no longer has any discount on its weapon skills
- **Zweihander** loses **Split Shield**. It now has 6 Reach (down from 7) and +10% Headshot Chance (up from +5%)

### Armor Condition/Weight/Value changes

Side-by-side comparison between Old and New: https://github.com/Darxo/Hardened/wiki/Vanilla-Hardened-Armor-Changes

**Vanilla:**
- **Adorned Mail Shirt** now has 150 Condition (up from 130), 16 Weight (up from 11) and costs 1050 Crowns (up from 800)
- **Animal Hide Armor** now has 50 Condition (up from 45) and 8 Weight (up from 3)
- **Apron** now has 50 Condition (up from 25), 9 Weight (up from 0) and costs 70 Crowns (up from 55)
- **Assassins Robe** now has 80 Condition (down from 120) and 4 Weight (down from 9)
- **Basic Mail Shirt** now has 130 Condition (up from 115), 15 Weight (up from 11) and costs 600 Crowns (up from 450)
- **Blotched Gambeson** now has 10 Weight (up from 8) and costs 130 Crowns (down from 160)
- **Butcher's Apron** now has 50 Condition (up from 25), 9 Weight (up from 0) and costs 70 Crowns (up from 55)
- **Cloth Sash** now has 3 Weight (up from 0)
- **Cultist Leather Robe** now has 90 Condition (down from 88), 10 Weight (up from 9) and costs 300 Crowns (up from 240)
- **Dark Rugged Surcoat** now has 7 Weight (up from 4) and costs 120 Crowns (up from 100)
- **Dark Thick Tunic** now has 40 Condition (up from 35), 5 Weight (up from 2) and costs 80 Crowns (up from 75)
- **Gambeson** now has 70 Condition (up from 65) and 9 Weight (up from 6)
- **Gladiator Harness** now has 60 Condition (up from 40) and costs 600 Crowns (up from 150)
- **Headsman's Vest** now has 50 Condition (up from 25), 8 Weight (up from 0), and costs 80 Crowns (up from 55)
- **Heavy Iron Armor** now costs 1000 Crowns (up from 700)
- **Hide and Bone Armor** now has 100 Condition (up from 95), 15 Weight (up from 10) and costs 250 Crowns (up from 220)
- **Leather Lamellar Armor** now has 90 Condition (down from 95), 11 Weight (up from 10) and costs 250 Crowns (down from 300)
- **Leather Nomad Robe** now has 70 Condition (up from 65), 8 Weight (up from 7) and costs 150 Crowns (up from 140)
- **Leather Scale Armor** now has 17 Weight (up from 16) and costs 650 Crowns (down from 800)
- **Leather Tunic** now has 5 Weight (up from 0) and costs 50 Crowns (down from 65)
- **Leather Wraps** now has 4 Weight (up from 0) and costs 30 Crowns (down from 40)
- **Light Scale Armor** now costs 1000 Crowns (down from 1300)
- **Linen Tunic** now has 3 Weight (up from 0)
- **Linothorax** now has 80 Condition (up from 75), 9 Weight (up from 7) and costs 200 Crowns (up from 180)
- **Mail Hauberk** now has 170 Condition (up from 150), 19 Weight (up from 18) and costs 1300 Crowns (up from 1000)
- **Mail Shirt** now has 150 Condition (up from 130), 18 Weight (up from 13) and costs 800 Crowns (up from 650)
- **Mail with Lamellar Plating** now has 170 Condition (up from 135), 17 Weight (up from 15) and costs 2500 Crowns (up from 750)
- **Monk's Robe** now has 30 Condition (up from 20), 5 Weight (up from 0) and costs 50 Crowns (up from 45)
- **Noble Tunic** now has 30 Condition (up from 20) and 2 Weight (up from 0)
- **Nomad Robe** now has 4 Weight (up from 2)
- **Occult Robes** now has 80 Condition (up from 75) and costs 300 Crowns (up from 190)
- **Padded Leather** now has 10 Weight (up from 8) and costs 180 Crowns (down from 200)
- **Padded Surcoat** now has 60 Condition (up from 50), 8 Weight (up from 4) and costs 100 Crowns (up from 90)
- **Padded Vest** now has 7 Weight (up from 5) and costs 120 Crowns (down from 140)
- **Patched Mail Shirt** now has 100 Condition (up from 90) and 15 Weight (up from 10)
- **Patchwork Scale Armor** now has 200 Condition (down from 220), 30 Weight (up from 29) and costs 2200 Crowns (up from 2000)
- **Pillaged Heavy Lamellar Armor** now has 250 Condition (down from 255), 40 Weight (up from 42) and costs 2200 Crowns (up from 2750)
- **Plated Nomad Mail** now has 110 Condition (up from 105), 13 Weight (up from 11) and costs 400 Crowns (up from 350)
- **Reinforced Animal Hide Armor** now has 70 Condition (up from 65) and 11 Weight (up from 7)
- **Reinforced Leather Armor** now has 90 Condition (down from 100), 10 Weight (up from 9) and costs 300 Crowns (down from 500)
- **Rugged Surcoat** now has 50 Condition (down from 55), 7 Weight (up from 6) and costs 90 Crowns (down from 100)
- **Rusted Mail Hauberk** now has 150 Condition (up from 140), 19 Weight (up from 18) and costs 1300 Crowns (up from 650)
- **Sackcloth** now has 20 Condition (up from 10), 4 Weight (up from 0) and costs 30 Crowns (up from 20)
- **Scrap Metal Armor** now has 80 Condition (up from 75), 12 Weight (up from 8) and costs 150 Crowns (up from 130)
- **Soldier's Heraldic Bascinet** now has 250 Condition (up from 220), 16 Weight (up from 13) and costs 2000 Crowns (up from 1400)
- **Southern Mail Shirt** now has 13 Weight (up from 11)
- **Stiched Nomad Armor** now has 9 Weight (up from 8)
- **Tattered Sackcloth** now has 10 Condition (up from 5) and 4 Weight (up from 0)
- **Thick Furs** now has 40 Condition (up from 30) and 7 Weight (up from 1)
- **Thick Nomad Robe** now has 6 Weight (up from 5)
- **Thick Tunic** now has 40 Condition (up from 35), 6 Weight (up from 3) and costs 70 Crowns (down from 75)
- **Undertaker's Apron** now has 40 Condition (up from 30), 5 Weight (up from 0) and costs 80 Crowns (up from 65)
- **Wanderer's Coat** now has 70 Condition (up from 65), 8 Weight (up from 5) and costs 150 Crowns (down from 180)
- **BasicMailShirt** now has 130 Condition (up from 115), 15 Weight (up from 12) and costs 600 Crowns (up from 450)
- **Wizard's Robe** now has 30 Condition (up from 20), 1 Weight (up from 0) and costs 150 Crowns (up from 60)
- **Worn Mail Shirt** now has 110 Condition (up from 105), 14 Weight (up from 12) and costs 350 Crowns (down from 400)

**Reforged:**
- **Breastplate** now has 230 Condition (up from 210), 25 Weight (up from 24) and costs 4200 Crowns (up from 3600)
- **Brigandine Armor** now has 150 Condition (down from 230), 14 Weight (down from 26) and costs 3000 Crowns (down from 4600)
- **Brigandine Harness** now has 180 Condition (down from 270), 18 Weight (down from 28) and costs 4000 Crowns (down from 6000)
- **Brigandine Shirt** now has 110 Condition (down from 190), 9 Weight (down from 21) and costs 2000 Crowns (down from 3000)
- **Reinforced Footman Armor** now costs 3500 Crowns (down from 4000)

### Helmet Condition/Weight/Vision/Value changes

Side-by-side comparison between Old and New: https://github.com/Darxo/Hardened/wiki/Hardened-Helmet-Changes

- **Kettle Hat**, **Flat Top Helmet**, **Nasal Helmet**, **Sallet Helmet**, **Scale Helmet**, **Skull Cap with Rondels** and **Skull Cap** no longer appear

**Vanilla:**
- **Adorned Closed Flat Top** now has 260 Condition (up from 250), 17 Weight (up from 15) and costs 2200 Crowns (up from 2000)
- **Adorned Full Helm** now has 20 Weight (up from 18) and costs 3500 Crowns (down from 3700)
- **Aketon Cap** now has 4 Weight (up from 1) and costs 80 Crowns (up from 70)
- **Ancient Honor Guard Helmet** now has 15 Weight (up from 13) and costs 900 Crowns (up from 1000)
- **Ancient Household Helmet** now has 100 Condition (up from 95) and 10 Weight (up from 8)
- **Ancient Legionary Helmet** now has 140 Condition (up from 130), 12 Weight (up from 10) and costs 400 Crowns (down from 600)
- **Assassin's Face Mask** now has 130 Condition (down from 140), 8 Weight (up from 6) and costs 500 Crowns (up from 1800)
- **Assassin's Head Wrap** now has 70 Condition (up from 40), 1 Weight (up from 0), -2 Vision (down from 0) and costs 900 Crowns (up from 60)
- **Barbute Helmet** now has 180 Condition (down from 190) and costs 2500 Crowns (down from 2600)
- **Bascinet with Mail** now has 230 Condition (up from 210), 16 Weight (up from 13) and -2 Vision (down from -1)
- **Bear Headpiece** now has 60 Condition (up from 50), 7 Weight (up from 3), -1 Vision (down from 0) and costs 80 Crowns (down from 100)
- **Beastmaster's Headpiece** now has -1 Vision (down from 0) and costs 500 Crowns (up from 350)
- **Blade Dancer's Head Wrap** now has 70 Condition (up from 60), -2 Vision (down from 0) and costs 900 Crowns (up from 150)
- **Closed Flat Top Helmet** now has 180 Condition (up from 170), 12 Weight (up from 10) and costs 1100 Crowns (up from 1000)
- **Closed Flat Top with Mail** now has 20 Weight (up from 19)
- **Closed Mail Coif** now has 100 Condition (down from 90), 6 Weight (up from 4), -1 Vision (down from 0) and costs 450 Crowns (up from 250)
- **Closed Scrap Metal Helmet** now has 200 Condition (up from 190) and 17 Weight (down from 18)
- **Closed and Padded Flat Top** now has 12 Weight (up from 11)
- **Conic Helmet with Faceguard** now has 280 Condition (down from 290) and 20 Weight (up from 19)
- **Conic Helmet with Closed Mail** now has 260 Condition (down from 265) and 17 Weight (down from 18)
- **Covered Decayed Closed Flat Top with Mail** will no longer appear in the game. Any versions of it will instead change to look like **Decayed Closed Flat Top with Mail**
- **Cowl of Divination** now has 100 Condition (up from 90)
- **Crude Metal Helmet** now has 130 Condition (down from 145) and costs 400 Crowns (down from 550)
- **Cultist Hood** now has 50 Condition (up from 30), 4 Weight (up from 0), -3 Vision (down from -1) and costs 50 Crowns (up from 20)
- **Cultist Leather Hood** now has 80 Condition (up from 60), 7 Weight (up from 3), -3 Vision (down from -2) and costs 90 Crowns (up from 140)
- **Dark Cowl** now has 30 Condition (down from 40), 3 Weight (up from 0), -1 Vision (down from 0) and costs 30 Crowns (up from 100)
- **Decayed Closed Flat Top with Mail** now has 220 Condition (down from 230), 18 Weight (down from 19) and costs 1200 Crowns (down from 1250)
- **Decayed Full Helm** now costs 1250 Crowns (down from 1500)
- **Decayed Great Helm** is now called **Tarnished Full Helm**, has 250 Condition (down from 255), 23 Weight (up from 22) and costs 2500 Crowns (up from 2000)
- **Decorated Full Helm** now has 300 Condition (down from 320), 23 Weight (up from 21) and costs 5000 Crowns (up from 4000)
- **Desert Stalker's Head Wrap** now has 50 Condition (up from 45), 1 Weight (up from 0) and costs 900 Crowns (up from 120)
- **Duelist's Hat** now has 60 Condition (down from 70), 1 Weight (down from 3), -1 Vision (down from 0) and costs 900 Crowns (up from 200)
- **Engineer's Hat** now has 60 Condition (up from 30), 4 Weight (up from 0) and costs 500 Crowns (up from 50)
- **Executioner's Hood** now has 80 Condition (up from 40), 5 Weight (up from 0), -3 Vision (down from -1) and costs 150 Crowns (up from 40)
- **Feathered Hat** now has 40 Condition (up from 30), 5 Weight (up from 0) and costs 50 Crowns (down from 80)
- **Flat Top with Closed Mail** now has 260 Condition (down from 265) and costs 2500 Crowns (down from 2600)
- **Flat Top with Mail** now has 240 Condition (up from 230), 16 Weight (up from 15) and -2 Vision (down from -1)
- **Flat Top with Rusty Mail** now has 240 Condition (down from 245) and costs 1400 Crowns (up from 1250)
- **Full Aketon Cap** now has 60 Condition (up from 50), 6 Weight (up from 2) and -1 Vision (down from 0)
- **Full Leather Cap** now has 60 Condition (up from 45), 6 Weight (up from 3), -1 Vision (down from 0) and costs 100 Crowns (down from 80)
- **Gladiator Helmet** now has 230 Condition (up from 225), -4 Vision (down from -3) and costs 2500 Crowns (up from 2200)
- **Gunner's Hat** now has 70 Condition (up from 30), 4 Weight (up from 0), -1 Vision (down from 0) and costs 500 Crowns (up from 50)
- **Headscarf** now has 2 Weight (up from 0) and costs 20 Crowns (down from 30)
- **Heavy Horned Plate Helmet** now grants +10 Threat and costs 2500 Crowns (up from 1300)
- **Heavy Lamellar Helmet** now has 260 Condition (up from 255) and 18 Weight (up from 17)
- **Heavy Mail Coif** now has 120 Condition (up from 110), 7 Weight (up from 5), -1 Vision (down from 0) and costs 600 Crowns (up from 375)
- **Hood** now has 3 Weight (up from 0), -1 Vision (down from 0) and costs 30 Crowns (down from 40)
- **Hunter's Hat** now has 2 Weight (up from 0)
- **Jester's Hat** now has 40 Condition (up from 30), 6 Weight (up from 0), -1 Vision (down from 0) and costs 40 Crowns (down from 70)
- **Kettle Hat with Closed Mail** now has 18 Weight (up from 17)
- **Kettle Hat with Mail** now has 230 Condition (up from 215), 16 Weight (up from 14), -1 Vision (up from -2) and costs 1700 Crowns (up from 1500)
- **Kettle Hat with Rusty Mail** now has 220 Condition (down from 230), -1 Vision (up from -2) and costs 1700 Crowns (up from 1050)
- **Leather Facewrap** now has 2 Weight (up from 0), -2 Vision (up from -3) and costs 50 Crowns (up from 0)
- **Leather Head Wrap** now has 50 Condition (up from 40), 5 Weight (up from 2), -1 Vision (down from 0) and costs 80 Crowns (up from 60)
- **Leather Headband** now has 20 Condition (down from 30), 2 Weight (up from 0) and costs 20 Crowns (down from 30)
- **Leather Helmet** now has 100 Condition (down from 105), 7 Weight (up from 6) and costs 200 Crowns (down from 320)
- **Mail Coif** now has 6 Weight (up from 4) and costs 350 Crowns (up from 200)
- **Marauder Helmet with Closed Mail** now has 250 Condition (up from 245), -3 Vision (down from -2) and costs 1400 Crowns (up from 1250)
- **Marauder Helmet with Rusty Mail** now has -3 Vision (down from -2) and costs 900 Crowns (up from 700)
- **Masked Kettle Helmet** now has 140 Condition (up from 120), 8 Weight (up from 6), -3 Vision (down from -2) and costs 500 Crowns (down from 550)
- **Mouth Piece** now has 20 Condition (up from 10), 2 Weight (up from 0) and costs 20 Crowns (up from 15)
- **Nasal Helmet With Rusty Mail** now has 130 Condition (down from 140), 10 Weight (down from 9) and costs 400 Crowns (down from 600)
- **Nasal Helmet with Closed Mail** now has 250 Condition (up from 240), 18 Weight (up from 16) and costs 2200 Crowns (up from 2000)
- **Nasal Helmet with Mail** now has 14 Weight (up from 12)
- **Nomad Head Wrap** now has 3 Weight (up from 0), -1 Vision (down from 0) and costs 30 Crowns (down from 40)
- **Nomad Leather Cap** now has 60 Condition (up from 50), 6 Weight (up from 2), -1 Vision (down from 0) and costs 100 Crowns (down from 110)
- **Nomad Light Helmet** now has 60 Condition (down from 70), 5 Weight (up from 3), -1 Vision (down from 0) and costs 120 Crowns (down from 140)
- **Nomad Reinforced Helmet** now has 130 Condition (up from 125) and costs 500 Crowns (up from 450)
- **Nordic Helmet** now has 170 Condition (up from 125), 8 Weight (up from 7), -3 Vision (down from -1) and costs 1500 Crowns (down from 500)
- **Nordic Helmet with Closed Mail** now has 260 Condition (down from 265), 17 Weight (down from 18) and -3 Vision (down from -2)
- **Open Leather Cap** now has 50 Condition (up from 40), 5 Weight (up from 2), -1 Vision (down from 0) and costs 80 Crowns (up from 60)
- **Padded Dented Nasal Helmet** now has 120 Condition (up from 110) and -2 Vision (down from -1)
- **Padded Flat Top Helmet** now has 160 Condition (up from 150), 10 Weight (down from 9) and -2 Vision (down from -1)
- **Padded Kettle hat** now has 130 Condition (down from 140) and costs 500 Crowns (down from 650)
- **Padded Nasal Helmet** now has 120 Condition (down from 130), -2 Vision (down from -1) and costs 350 Crowns (down from 550)
- **Physician's Mask** now has 5 Weight (up from 3), -3 Vision (down from -1) and costs 150 Crowns (down from 170)
- **Rachegeist's Helm** is now called **Rachegeist's Full Helm**. It now has 23 Weight (up from 18) and grants +10 Threat
- **Reinforced Mail Coif** now has 120 Condition (up from 100), 6 Weight (up from 5), -2 Vision (down from -1) and costs 600 Crowns (up from 300)
- **Rusty Mail Coif** now has 8 Weight (up from 4) and costs 200 Crowns (up from 150)
- **Occult Eye Mask** now has 20 Condition (down from 30) and costs 200 Crowns (up from 0)
- **Open Faced Sallet Helmet** now has 7 Weight (up from 5) and costs 2000 Crowns (up from 1200)
- **Southern Head Wrap** now has 3 Weight (up from 0), -1 Vision (down from 0) and costs 30 Crowns (down from 50)
- **Southern Helmet with Coif** now has 180 Condition (down from 200) and -1 Vision (up from -2)
- **Spiked Skull Cap with Mail** now has 130 Condition (up from 125) and 8 Weight (up from 7)
- **Steppe Helmet with Mail** now has 14 Weight (up from 12) and -2 Vision (down from -1)
- **Straw Hat** now has 3 Weight (up from 0), -1 Vision (down from 0) and costs 30 Crowns (down from 60)
- **Temple of Knowledge** now has 3 Weight (up from 0), -1 Vision (down from 0) and costs 200 Crowns (up from 0). It grants +5 Resolve when worn
- **Turban Helmet** now has 280 Condition (down from 290) and costs 3000 Crowns (down from 3200)
- **Undertaker's Hat** now has 50 Condition (up from 40), 3 Weight (up from 0) and -1 Vision (down from 0)
- **Witchhunter's Hat** now has 50 Condition (up from 40), 3 Weight (up from 0), -1 Vision (down from 0) and costs 120 Crowns (up from 100)
- **Wizard's Hat** now has 50 Condition (up from 30), 2 Weight (up from 0), -1 Vision (down from 0) and costs 300 Crowns (up from 30)
- **Wrapped Southern Helmet** now has 100 Condition (down from 105), 6 Weight (up from 5) and costs 450 Crowns (up from 350)
- **Zweihander's Helmet** now has 8 Weight (up from 7), -1 Vision (down from 0) and costs 1500 Crowns (up from 850)

**Reforged:**
- **Closed Bascinet with Mail** now has 230 Condition (down from 260), 14 Weight (down from 17), -2 Vision (down from -3) and costs 2500 Crowns (up from 2400)
- **Conical Billed Helmet** now has 140 Condition (down from 220), 6 Weight (up from 12) and costs 2000 Crowns (down from 2500)
- **Duelist's Helmet** now has 8 Weight (up from 7) and costs 1500 Crowns (down from 2000)
- **Great Helm** now has 370 Condition (up from 360), 27 Weight (up from 26) and costs 5200 Crowns (up from 4500)
- **Half Closed Sallet** now has -3 Vision (up from -2) and costs 3000 Crowns (up from 2400)
- **Half Closed Sallet with Bevor** now has 330 Condition (up from 315), 23 Weight (up from 20) and costs 4800 Crowns (down from 5000)
- **Half Closed Sallet with Mail** now has 280 Condition (down from 290), 16 Weight (down from 18), -3 Vision (up from -2) and costs 4500 Crowns (up from 4000)
- **Hounskull Bascinet with Mail** now has 350 Condition (up from 340), 25 Weight (up from 22) and costs 5000 Crowns (down from 6000)
- **Padded Conical Billed Helmet** now has 140 Condition (down from 245), 6 Weight (up from 14) and costs 2000 Crowns (down from 2900)
- **Padded Sallet Helmet** now has 150 Condition (down from 180), 8 Weight (down from 9) and costs 1250 Crowns (down from 2000)
- **Padded Scale Helmet** now has 110 Condition (down from 115) and costs 350 Crowns (down from 375)
- **Padded Skull Cap** now has 8 Weight (up from 7) and costs 800 Crowns (up from 1200)
- **Padded Skull Cap with Rondels** now has 150 Condition (down from 160) and costs 1250 Crowns (down from 1500)
- **Sallet Helmet with Bevor** now has 270 Condition (down from 275), 16 Weight (down from 17) and costs 4500 Crowns (up from 3500)
- **Sallet Helmet with Mail** now has 180 Condition (down from 240), 11 Weight (down from 14), -1 Vision (down from -2) and costs 2000 Crowns (down from 2500)
- **Skull Cap with Mail** now has 190 Condition (down from 210), 14 Weight (up from 12), -1 Vision (down from -2) and costs 1250 Crowns (down from 2000)
- **Snubnose Bascinet with Mail** now has 350 Condition (up from 330), 25 Weight (up from 21) and costs 5000 Crowns (down from 5500)
- **Visored Bascinet** now has 350 Condition (up from 300), 25 Weight (up from 19) and costs 5000 Crowns (up from 4500)

### Other Item Changes

- Streamline the base value of every named weapons to always be twice that of their base weapon version, if one exists
- Prevent any drug use from incrementing `PotionUsed` (relevant for addict related events) if you have not used any other drug in the last 24 hours
- Items with Condition now have 50% of their value at 0 Condition (up from 0% value), which increases linearly to 100% value as the item gains condition
- Loot from beasts (like webbed valueables, ancient amber, etc.) are no longer affected by situations like **Collector**
- Food now only loses value once half of its shelf life is over
- **Adarga** is now called **Adarga Shield** (just like in Vanilla)
- **Adrenaline Gland** now produces the same inventory sound as **Unhold Heart**
- **Antidote** now costs 100 Crowns (down from 150). Crafting it now costs 40 Crowns (down from 50) and 1 Jagged Fang (down from 2). It is now considered `IsMedical` causing it to be affected by medical-related settlement situations
- **Alp Trophy** now makes NPCs 50% less likely to target you with **Sleep** and **Nightmare**
- **Apothecary\'s Miracle** is now marked as `IsMedical`, causing it to be affected by medical-related settlement situations
- **Bandage** costs 40 Crowns (up from 25). It is now considered `IsMedical` causing it to be affected by medical-related settlement situations
- **Battle Axes** now appear ~twice as often in weapon smiths
- **Buckler** appear less common in big settlements
- **Broken Ritual Armor** now costs 5000 Crowns (up from 1000)
- **Cured Venison** now has a Stacksize of 30 (up from 25) and cost 115 Crowns (up from 95)
- **Decayed Reinforced Mail Hauberk** no longer appears with the Variant 50, which is a skin that looks too similar to **Worn Mail Shirt**
- **Decorated Full Helm** now grants +10 Resolve
- **Dried Lamb** now has a Stacksize of 30 (up from 25) and cost 125 Crowns (up from 105)
- **Fangshire** will no longer spawn at the start of the game
- **Feral Shield** now costs 400 Crowns (up from 50)
- **Fermented Unhold Heart** now has an expiry date of 40 days (up from 20) and has 50 Servings (up from 25)
- **Geist Tear** now costs 800 Crowns (up from 300)
- **Goblin Poison** is now considered a **Tool** and can be equipped in- and used from in the Offhand. It now only applies/uses-up by Weapon Attacks. It no longer has a Action Point discount when used during Round 1. It now costs 300 Crowns (up from 100)
- **Goblin Trophy** now also grant +5 Resolve
- **Gravechill Bomb** now inflicts a stacking 2 turns of **Chilled** instead of **Grave Chill**
- **Heraldic Cape** attachement now has 20 Condition (up from 5), 0 Weight (down from 1), 2000 Value (up from 200) and grants 10 Resolve (up from 5)
- **Hexen Trophy** now makes NPCs 50% less likely to target you with **Charm** and **Hex**. It now grants +5 Resolve (down from +6)
- **Holy Water** now costs 300 Crowns (up from 100) and is now considered `IsMedical` causing it to be affected by medical-related settlement situations
- **Hyena Fur Mantle** now grants 10% more Initiative instead of +15 Initiative
- **Kriegsmesser** now appear ~half as often in weapon smiths
- **Masterfully Cured Ration** now has a Stacksize of 50 (up from 25) and costs 300 Crowns (up from 150)
- **Metal Armor Pieces** (Heavy Gladiator Attackement) now grants -5 Ranged Defense
- **Nachzehrer Trophy** now makes NPCs 50% less likely to target you with **Ghoul Claw** and **Swallow Whole**. It now grants +5 Resolve (up from +4)
- **Named Buckler** gain +5 Base Melee Defense and +5 Base Ranged Defense
- Named Helmets now have a minumum possible weight of 3 (down from 4)
- Named Shields can now roll Weight between 60%-80% (down from 70%-90%). They now always cost 4x as much as their base item
- The Named **Wolf Helmet** now has 120 Condition (down from 140), 6 Weight (down from 8) and -1 Vision (down from 0) and costs 3000 Crowns (up from 2000)
- The Named **Norse Helmet** now has 170 Condition (up from 125), 8 Weight (up from 6) and -3 Vision (down from -1) and costs 3000 Crowns (up from 2000)
- Named **Wolf Helmets** and **Norse Helmets** are now twice as likely to appear as rewards or in shops
- **Orc Trophy** now also grant +5 Resolve
- **Padded Armor Pieces** (Light Gladiator Attackement) now has 50 Condition (down from 60) and 3 Weight (down from 4). It now grants -5 Ranged Defense
- **Paint Set** crafting recipe now produces 3 items (up from 1)
- **Phantom Draught** no longer grants +5 Melee Defense or +10 Ranged Defense. It now grants the **Ethereal** perk
- **Poisoned Oil** now costs 200 Crowns (up from 150)
- **Powder Bag** now costs 2 **Ammunition Supply** each (up from 1) and costs 150 Crowns (up from 50)
- **Reinforced Throwing Net** now has 8 Weight (up from 2)
- **Sergeant's Sash** now only provides the +10 Resolve if its user has the perk **Rally the Troops**
- **Sipar** is now called **Sipar Shield** (just like in Vanilla)
- **Spider Poison** is now considered a **Tool** and can be equipped in- and used from in the Offhand. It now only applies/uses-up by Weapon Attacks. It no longer has a Action Point discount when used during Round 1. It now deals 15 Damage per turn (up from 10). It now costs 300 Crowns (up from 150)
- **Smoked Ham** now has a Stacksize of 30 (up from 25) and cost 115 Crowns (up from 95)
- **Strange Meat** now has a Stacksize of 20 (down from 25) and costs 30 Crowns (down from 50)
- **Strange Mushrooms** now cost 200 Crowns (up from 100)
- **Smoke Bomb** costs 400 Crowns (up from 275). Smoke now lasts 2 Rounds (up from 1)
- **Tarnished Full Helm** now grants +10 Threat (similar to Direwolf Pelt). It now only appears in the Full Helm looking variants
- **Throwing Net** now has 4 Weight (up from 2)
- **Tools and Supplies** are now marked as `IsBuildingSupply`, causing them to be affected by building-supply-related settlement situations
- **Undead Trophy** now also grant +5 Resolve
- **Unhold Fur Cloak** now grants 15 Condition (up from 10)
- **Wardogs** now cost 250 Crowns (up from 200) and the variant with dog armor costs 450 Crowns (up from 400). In Marketplaces, **Wardogs** now have 95 rarity (up from 70) and **Armored Wardogs** now have 99 rarity (up from 80)
- **Warhounds** now cost 400 Crowns (up from 300) and the variant with dog armor costs 600 Crowns (up from 500). In Marketplaces, **Warhounds** now have 95 rarity (up from 70) and **Armored Warhounds** now have 99 rarity (up from 80)
- **Wooden Shields** now cost 160 Crowns (up from 100) and appear less common in marketplaces
- **Worn Mail Shirt** can now appear in the Variant 50, which is a skin that previously was used by **Decayed Reinforced Mail Hauberk**
- Ammo now has weight. All **Quivers** and **Powder Bags** weigh 0 when empty. When full, regular ones weigh 2, **Large Quivers** weigh 5, and **Large Powder Bags** weigh 4.
- The value of almost all other non-named shields is increased by 50%-100%

## Retinue/Follower

- **Agent Follower** no longer reveals Contracts or Situations in all Settlements. She now makes Tavern Rumors 20% cheaper, allows you to take +5 Tavern Rumors per cycle, grants +1 Maximum Contracts in Settlements and makes Civilian Contracts refresh 1 day sooner
- **Alchemist** now costs 3500 Crowns (up from 2500)
- **Blacksmith** now costs 3500 Crowns (up from 3000). He no longer requires you to repair 5 items in a town. Instead he now requires you to use 5 paint or attachements. he grants 50% more Repair Speed (up from 20% more). He no longer grants a tool consumption discount. He now grants +50 storage space for Tools.
- **Bounty Hunter** now costs 2500 Crowns (down from 4000). He now grants +5% for enemies to become champions (up from +3%). He no longer grants Crowns when you kill champions
- **Brigand** no longer reveals Caravans on the world map. Instead you travel 20% faster while following a visible enemy on the world map
- **Drill Sergeant** now provides 2% Experience per level below 11 (down from 4%), just like in Vanilla. He now requires a brother with a permanent injury to be dismissed, just like in Vanilla
- **Lookout** no longer grants 25% more vision or doubles your scouting speed. She now always provides a scouting report for enemies near you, just like "Band of Poachers" origin
- **Minstrel Follower** now costs 500 Crowns (down from 2000) and no longer makes Tavern Rumors more useful. He now requires you to visit 15 Settlements to unlock (instead of all of them)
- **Negotiator** now costs 2500 Crowns (down from 3000) and is completely reworked. He now doubles the additional pay you gain from successfully negotiating additional pay. He also grants 100% faster decay of negative Relation and 15% slower decay of friendly Relation
- **Paymaster Retinue** no longer requires you to have 16 Brothers in order to unlock. He now requires you to have a day expense of at least 500 crowns. He now reduces your Wage by 25% (up from 15%)
- **Quartermaster** now costs 1500 Crowns (down from 3000), requires 2 Caravan Cart Upgrades to unlock and grants 100 Storage for Tools and Medicine (up from 50)
- **Scout** no longer grants 15% more movement speed. He now grants 20% more movement speed while in Forests and Swamp. He also grants 25% Vision while on hills or mountains
- **Surgeon** now also counts Injuries treated by Bandages for its Requirement. He no longer lowers the duration of injuries on your brothers and now costs 3000 Crowns (down from 3500)
- **Trader** now costs 2500 Crowns (down from 3500). He now also makes Trading Goods 100% more common in shop
- The first **Cart Upgrade** now grants 18 Inventory Slots (down from 27)
- The last **Cart Upgrade** now grants 36 Inventory Slots (up from 27)

## Enemies

- [Completely rework the costs, stats, perks, weapons and armor of almost all NPCs](https://docs.google.com/spreadsheets/d/1fOc6TcgiVm9P_iOyVoqwYNoXETsnuc9I_4YbblBHV18/edit?gid=1891685024#gid=1891685024) with the goal of
	- redesigning them with all the Hardened perk changes in mind
	- directly linking their resource cost to their estimated power; even cross-faction
	- making them more distinct and identifiable on the battlefield

### General Changes

- Champions no longer grant additional Resolve to nearby allies
- Introduce a new **Headless** effect. It redirects any attack to hit the body, reduces all other damage targeting the head to 0 (e.g. secondary attack from Split Man), grants immunity to **Distracted**, **Sleep**, **Insect Swarm** and sets the headarmor to 0
	- This effect is given to **Ifrits**, **Spider Eggs**, **Headless Zombies**, **Saplings**, **Lindwurm Tails** and **Kraken Tentacles**
	- **Wiederganger**, which receive this effect, lose **Bite** and gain **Zombie Punch** (which is mostly the same, except without bonus headshot chance)
- Introduce new **Cursed** effect. It allows the character to resurrect even after receiving a fatality. It is given to **Fallen Heroes**
- Introduce new **Bite Reach** effect, which reduces headshot chance by 10%
	- This effect is given to all **Dogs**, **Wolfs** and **Hyenas**
- Weapons in the bags of NPCs will now have randomized Condition, similar to their equipped weapons
- Noble Armies with a Banner are no longer under the effect of **For the Realm**
- The following units now have a 50% chance to spawn with 80% condition on their armor: All Brigands (except Leader and Baron), Barbarians (except Madman), Ancient Auxiliaries, Peasants, Caravan Hands and Caravan Guards
- Skeletons and Zombies no longer have 33% more injury threshold

### Specific Changes

**Undead**
- All **Wiederganger** types take 50% more burning damage to hitpoints. They no longer grant experience after being resurected. They lose **Double Grip** and no longer inflict +5 Fatigue on a hit. They now have a 100% resurrection chance (up from 66%) and resurrect in 1-3 turns (up from 1-2)
- **Armored Wiederganger**, **Fallen Soldiers** and **Fallen Heroes** now have 3 possible damage states at the start of combat (up from 2)
- All **Zombie Orcs** now have a 100% resurrection chance (up from 66%-90%)
- Reanimated Humans how have 120 Hitpoints (down from 130) and 200 Stamina (up from 100)
- All **Skeletons** no longer grant experience after being resurected
- **Alps** now take 50% less piercing damage (from 50% less melee piercing damage and 66% less ranged piercing damage). They no longer take reduced damage from ranged blunt damage. They now take 50% less damage from characters with **Bite Reach** (up from 66% less). They now spawn directly opposite of the player, by default
- **Barrowkin Racial** no longer grants 10% less Melee Damage taken per Attacker Morale State below Steady
- **Ghost Racial** no longer grants +10 Melee Defend and +10 Ranged Defense per tile between the attacker and you. It now grants the **Ethereal** perk. It grants immune to **Chilled** and **Frostbound** and it makes the user ignore movement penalty on any terrain
- **Skeleton Racial** now explicitely causes 100% less **Fatigue** build-up. It now grants 50% less piercing damage (instead of 50% less melee piercing damage and 66% less ranged piercing damage)
- **Decanus Aura** now has a Range of 3 tiles (down from 4). It now makes **Shieldwall** cost -2 Action Points (up from free). It now also causes affected targets to receive 15% less damage from any source
- **Centurion Aura** now has a Range of 4 tiles (down from 6). It now also grants +1 Maximum Action Point to all affected targets
- **Legatus Aura** now has a Range of 5 tiles (down from 8). It no longer grants **Resolve** or a Damage reduction. It now grants +5 **Threat** to all affected targets
- **Flesh Golems** take 50% more burning damage to hitpoints
- **Necromancer** lose 20 natural body armor. **Raise Undead** and **Possess Undead** now cost 15 Fatigue (up from 10)
- Champion **Necromancer** lose **Nine Lives** and **Wither**
- **Necrosavants** now require the target to have red blood in order to leech life from them, instead of being able to leech life from anyone. They lose immunity against poison. They now take 50% more hitpoint damage from fire
- **Necrosavant Lords** now always drop a **Vampire Dust** and a **Jeweled Crown**
- **Phylacteries** (Sunken Library Fight) now remain visible after you discovered them once
- **The Conqueror** now has **Savage Strength**. This has no gameplay impact and is only meant to visualize that he is immune to **Disarm**
- **Ancient Palatini** with polearms can now appear as Champions
- **Fallen Knights** are now called **Fallen Soldiers** and can no longer resurrect, if decapitated
- Champion **Fallen Heroes** now always spawn with full armor condition

**Greenskins:**
- Regular Goblins no longer have a 20% chance to drop a loot item
- Add **Goblin Fighter** (higher tier version of **Goblin Skirmisher**)
- Allow **Champion Goblin Fighter** to spawn with a **Named Buckler**
- Add **Goblin Stalker** (higher tier version of **Goblin Ambusher**)
- **Goblin Racial** now grants 50% increased defenses from equipped shield and allows them to use **Shieldwall** with any shield

**Humans:**
- **Mercenaries** now use Shields that are colored in their respective Banner colors
- **Fast Brigands** now spawn in the Backline
- **Master Archers** are now 50% more attractive (up from 10% more)
- **Brigand Killer** and **Brigand Marauder** can now appear as Champions
- **Noble Fencer** no longer spawn with **Estoc** or its named version

**Barbarian**
- **Barbarian Madman** loses **Executioner**, **Menacing**, **Feral Rage**, **Battle Forged** and **Resilient**. He gains **Fast Adaption**, **Survival Instinct** and **Cleaver Mastery**. He now has 0 Melee Defense (down from 10) and 0 Ranged Defense (down from 10). He now has 320 Body Armor (up from 300) and 310 Head Armor (up from 300)

**Beasts:**
- **Donkeys** now grant 0 XP (down from 50 XP). They can now be rooted, injured, bled and poisoned. Since they are non-combatants this is mostly a cosmetic change
- **Direwolf Bite** costs 10 Fatigue (up from 6)
- **Hexen** lose **Beckon**
- **Hyena Bite** costs 10 Fatigue (up from 6)
- All **Ifrits** can now free themselves from nets and roots. They take no Burning Damage (up from 90% less), full damage from blunt ranged attacks (down from 66% less) and 50% less damage from Piercing Damage (down from 50% less against melee and 66% less against ranged). The damage reduction on Ifrits now also affects the armor damage they receive
- Enraged **Kraken Tentacles** no longer use **Ensnare**
- **Lindwurms Head** and **Tail** no longer share hitpoints and effects but killing the Tail will no longer kill the Head
  - The **Lindwurm Tail** still inherits most of the stats from the head but has 50% less Hitpoints and Resolve and 50% more Melee Defense
  - The **Lindwurm Tail** can now be stunned and netted but those effects are removed whenever the Head moves away
- **Nachzehrer** lose immunity to poison
- The **Unhold Racial** effect now causes Debuffs on Unholds to last -1 Turns
- **Schrats** gain the new perk **Forestbond**, which recovers 3% Hitpoints per adjacent tree obstacle at the start of each turn
- **Spider Eggs** now spawn a spider every 2-3 turns (up from 1-2)
- **Unholds** now have a 1% chance to spawn with a smile (down from 5%)

**Brigands:**
- Tough Brigands and Balanced Brigands no longer share the same names
- Brigand Units now use the following names:
  - Balanced: **Thug** -> **Outlaw** (instead of Pillager) -> **Raider** -> **Highwayman** (instead of Marauder)
  - Tough: **Vandal** (instead of Pillager) -> **Pillager** (instead of Raider) -> **Marauder**
  - Fast: **Scoundrel** (instead of Vandal) -> **Robber** (instead of Outlaw) -> **Killer** (instead of Highwayman)
  - Ranged: **Poacher** -> **Marksman** -> **Sharpshooter**
- The lowest tier of the **Tough Brigand** unit block will no longer spawn
- **Robber Baron** is now called **Brigand Baron**

**Orcs:**
- Add **Orc Grunt** (higher tier version of **Orc Young**)

### Champion Spawnchance Adjustments

- **Ancient Honor Guard** 2% Chance (up from 1%)
- **Ancient Palatini** (Polearm Variant) 2% Chance (up from 1%)
- **Barbarian Chosen** 2% Chance (up from 1%)
- **Bladedancer** 3% Chance (up from 2%)
- **Brigand Leader** 5% Chance (up from 1%)
- **Brigand Killer**: 2% Chance (up from 0%)
- **Brigand Marauder** 2% Chance (up from 0%)
- **Brigand Baron** 10% Chance (up from 1%)
- **Desert Stalker** 3% Chance (up from 2%)
- **Gladiator** 3% Chance (up from 2%)
- **Klagmutter** 0% Chance (down from 10%)
- **Hedge Knight** 3% Chance (up from 2%)
- **Man at Arms** 2% Chance (up from 1%)
- **Master Archer** 3% Chance (up from 2%)
- **Necrosavant Lord** 10% Chance (up from 5%)
- **Noble Anointed Knight** 10% Chance (up from 2%)
- **Noble Fencer** 2% Chance (up from 1%)
- **Nomad Executioner** 3% Chance (up from 2%)
- **Noble Knight** 3% Chance (up from 2%)
- **Nomad Leader** 5% Chance (up from 1%)
- **Officer** 5% Chance (up from 1%)
- **Swordmaster** 3% Chance (up from 2%)

### Dynamic Party Adjustments

- Change the party compositions of many factions
	- reducing on average the amount of different entity types in that party
	- increasing the amount of higher tier units allowed at the same time
- Add **Brigand Highwayman** as new T1 of the BanditLeader Unitblock
- Add **Nomad Outlaw** as the new T1 of the NomadLeader UnitBlock
- Add **Hollenhund** as possible unit for ghost-only parties
- **Gladiators** have a 10% chance to appear in southern Caravans during the later parts of the game
- **Slaves** have a 40% chance to appear in southern Caravans (instead of being almost guaranteed)
- Mercenaries will more gradually appear in caravan parties, instead of suddenly and in great numbers
- **Brigand Killer** can now appear in the Disguised Direwolf contract twist
- Adorned Knights now only bring 1 Squire (down from 2)
- Prevent southern zombie nomad parties from spawning **Hollenhunds**
- Nomad Parties up to a resource value of 450 now spawn less elite units than before and they spawn more elite troops than before past 450 resources
- Lategame **Direwolf**, **Nachzehrer** and **Spider** parties now have a 10% chance to also contain a single **Hexe**
- **Brigand Elites** (**Master Archer**, **Hedge Knights** and **Swordmaster**) now require 400 mininum resources to be able to appear (up from 320). Up to 15% of an army can be filled by them (up from 10%)
- **Men at Arms** are now more common in late game noble armies
- **Noble Knights** and **Anointed Knights** now require a minimum army size of 12 (down from 20) in order to appear. Up to 15% of an army can be filled by them (up from a maximum of 2)
- The minimum resource value to be eligable for spawning of various units has changed the following way:
	- **Noble Knights** now require 500 (up from 350)
	- **Noble Anointed Knights** now require 700 (up from 450)
	- **Noble Marshals** now require 400 (up from 350)
	- **Noble Heralds** now require 500 (up from 350)
	- **Brigand Vandal** now require 120 (down from 140)
	- **Brigand Scoundrel** now require 120 (up from 100)
	- **Brigand Robber** now require 185 (up from 150)
	- **Brigand Killer** now require 250 (up from 225)
	- **Brigand Baron** now require 500 (up from 350)
	- **Necrosavant Lord** now require 600 (up from 290)
	- **Orc Warlords** now require 600 (previously unrestricted)
	- **Wiederganger Orc Warlords** now require 500 (up from 235)

### AI General

- NPC ranged troops now ignore the score from potential scatter targets when picking a ranged target. They also ignore the score penalty from obstacles blocking line of sight (that penalty is already implicitely handled by the predicted hitchance)
- Any faction that receives at least 3 hits from enemies more than they themselves inflicted onto their enemies, will stop playing defensive
- Prevent Ranged NPCs from pushing beyond their frontline while their strategy is defending
- **Nomad Leader**, **Bandit Leader**, **Brigand Baron**, **Militia Captain**, **Seargeant**, **Marshal** and **Officer** are now less likely to flank, engage multiple opponents at once, protect allies or use crowd control skills. They are more likely to stay in formation and allies are more likely to gather around them.
- **Blade Dancer**, **Executioner**, **Gladiators**, **Hedge Knight** and **Oathbringer** are now less likely to flank, protect allies, act defensive or use crowd control skills. Allies are slightly more likely to gather around them. They will never protect allies
- **Noble** and **Militia** Ranged Troops are now 50% less likely to shoot at enemies they could kill and 100% more likely to shoot at enemies they have a good hitchance against
- Ranged Troops from **Brigands**, **Nomads**, **Mercenaries**, **Goblins** and **Golems** Ranged Troops are 33% less likely to shoot at enemies they could kill and ~100% more likely to shoot at enemies they have a good hitchance against
- Ranged **Goblin** Troops are 233% more likely to target enemies that they can deal good hitpoint damage against
- Fast Brigands (Robber, Bandit, Killer) are now much less likely to flank and more likely to stay in formation
- Regular **Nomad** Units now stay 25% less in Formation, are 20% more likely to avoid engaging multiple opponents, are 20% more likely to flank and are 250% more likely to ignore someone who is already engaged in melee
- Ranged NPC are 25% less likely to change positions
- Enemies who prefer to wait, now ignore this preference, when they could engage an enemy within 1 tile
- Improve AI targeting for throwing nets: They value the targets melee defense twice as much and prefer isolated targets
- NPCs now know how to use Bandages
- NPCs are 40% more likely to use Reload Actions
- NPCs are now 50% less likely to use **Rally the Troops**
- NPCs are 50% less likely to target temporarily **Charmed** characters. If those are also stunned, they are instead 90% less likely to target them
- NPCs with **Sergeant** perk are 50% more attractive for other NPCs for target selection purposes
- NPCs are now twice as likely to throw a net or use a throwing pot/bomb while adjacent to an enemy
- NPCs will no longer throw nets while their strategy is defending
- NPCs with **Bolster** are more likely to attack with their polarm as they are surrounded by more allies
- NPCs with **Dismantle** are more likely to target enemies with 100% hitpoints
- NPCs with **Supporter** are 100% more likely to use skills, which would recover Action Points
- NPCs with **Sweeping Strikes** are more likely to use an appropriate attack as they are surrounded by more enemies
- NPCs with **Wear them Down** 20% more likely to target someone who is almost fully fatigued
- NPCs with **Kingfisher** are now 200% more likely to use **Net Pull** at a range of 2 tiles, 100% more likely to use **Throw Net** at a distance of 1 tile and 50% less likely to use **Throw Net** at any other distance
- NPCs with the **Net Pull** skill are now 400% more likely to use it, when possible
- NPCs with **Death Dealer** are 200% more likely to use AoE Attacks
- NPCs with **Exploit Opening** are 10% more likely to attack per stack, and they are 10% less attractive for others, if they have 0 stacks
- NPC with **Fresh and Furious** active are 90% less likely to use **Hand to Hand**
- **Fresh and Furious** now makes a character 10% more likely to be targeted by NPCs, while it is active
- NPCs are 100% more likely to use **Throw Dirt** for every fleeing ally adjacent to the target
- NPCs are 20% more likely to target enemies with **Formidable Approach** if it has been procced against them
- NPCs with **Toolbox** are 20% less likely to throw a piercing weapon at an enemy with **Arrow to the Knee Effect**
- NPCs are 20% more likely to target someone with **Kingfisher** who is currently netting them and 10% more likely to target them, if they are netting anyone
- NPCs are 10% more likely per **Unstoppable** stack on the target, to use a skill which applies staggered on a hit
- NPCs are 50% less likely to attack into an active **Rebuke**
- NPCs are 50% more likely use **Disarm** onto enemies with **Spearwall** or **Riposte**
- NPCs are 1% less likely to use **Break Free** while in Zone of Control per 1% chance to succeed below 100%. And they are 1% more likely to use it per point of Melee Defense
- NPCs are 20% more likely to try to destroy shields of someone with **Phalanx** perk
- NPCs are 50% more likely to try to destroy shields of someone with **One with the Shield** perk
- NPCs are 1% more likely to focus Nachzehrer sitting on consumable corpses for every % of hitpoints missing on them
- NPCs are 200% more likely to target a fleeing character with **Command**
- NPCs are 20% less likely to attack someone with **Feral Rage** who does not yet have full stacks. And another 20% less likely if that target is stunned and 1 stack away from receiving stun immunity
- NPCs with **Toolbox** are 50% more likely to target a staggered enemy with a blunt throwing attack
- NPC are less likely to use **Flaming Arrow** or **Fire Bomb** on enemies who are rooted
- NPCs are 50% more likely to use **Split Shield** when it would destroy a shield on use
- NPCs are 20% more likely to use a throwing spear against shield users and 50% more likely to target shields, that it would destroy on use
- NPCs are 20% more likely to use **Disarm**, **Bearded Blade** or **Knock out** on someone who has **Parry**
- NPCs are 100% more likely to use rotating skills onto allied Nachzehrer if that would put them on top of a corpse; and 50% less likely if that would put them away a corpses. And vice versa with hostile nachzehrers
- NPCs are now 150% more likely to use **Insect Swarm**
- NPCs now take into account all swap-discount perks when considering whether to swap to a (better) melee weapon

### AI Specific

- **Dogs** are much less likely to engage multiple enemies at the same time
- **Goblin-, Brigand-, Nomad- and Mercenary** ranged units now play around 35% more defensive
- **Goblin Overseer** now play 100% more defensive, just like Goblin Shamans
- **Goblin Skirmisher** now prefer to engage more carefully during battle
- **Necrosavants** are a bit more likely to stay on the same tile and attack twice, rather than teleport to a slightly better tile
- **Orc Warlord** are now 50% less likely to flank
- Skeleton Commander now prefer to use wait
- **Swordmaster** are 20% less likely to flank
- **Hollenhunds** are 250% more likely to flank
- **Klagmutter** are 200% more likely to stay in formation and attract allies around them 50% more. Their ideal engagement range is now 4 tiles (up from 3)

## Combat General

- Most tactical maps now take the shape of a hexagon, rather than that of a rectangle
- Completely reimplement deployment of participants and positioning of troops during combat (with the exception of Scenarios)
	- Add two new Formation Roles **Flank** and **Center**
		- Flank: **Wardogs**, **Warhounds**, **Fencer**, **Assassin**, **Hollenhunds**
		- Center: **Brigand Leader**, **Brigand Baron**, **Militia Captain**, **Sergeant**, **Marshal**, **Knight**, **Anointed Knight**, **Nomad Leader**, **Officer**, **Ancient Decanus**, **Ancient Centurion**, **Ancient Legatus**
	- Very large world parties no longer spill into other regions on the battlefield
	- Around ~2 additional world parties can join any type of combat
	- Joining the defender side of a fortified location now mirrors the Fortifications correctly
- Fleeing characters no longer count for surround bonus
- Low Morale no longer reduces the Resolve of the character
- Every Defender of a Location which was fortified now gets a new **Defenders Advantage** effect for that fight, which grants +2 Vision and +10 Resolve
- **Wait** now debuffs the actual Initiative by 25% until the start of that brothers next turn
- Equipped Ammo Items can no longer be dropped to the ground or into an empty inventory slot
- Missing with a ranged attack at a range of 3 tiles now diverts it to a random tile around the target, instead of always hitting directly behind it
- **Swamp** tiles no longer reduce Melee Skill by 25%. Instead they now reduce Initiative by 25%
- The **Hidden** effect (granted by certain tiles) now also provides +10 Ranged Defense and it lists enemies that you are currently revealed to
- Change XPValue of Player Characters to scale faster from regular levels and slower from veteran levels (past 11). This is mainly relevant for morale checks from movement and from a kill/death
- Characters can no longer retreat from the battle when standing on a border tile, if they are engaged in melee
- Fleeing characters who rally, lose 3 Action Points
- Fleeing characters now have +1 Action Point
- Player characters now have +1 Action Point during AutoRetreat
- Armor Penetration is capped at 100%. Any Armor Penetration above 100% has no effect. Reaching 100% Armor Pen still has damage reduction from remaining armor applied
- Fleeing surrounded hostile characters now take 100% more hitpoint damage, after the player has won but chooses to "Run them down"
- No character can receive more than one negative morale check, caused by a fleeing ally, per turn
- Dying or Fleeing characters no longer trigger negative morale checks for their allies if the distance between them is greater than the vision of the receiving ally
- Characters no longer gain +1 additional Resolve against morale checks from fleeing allies, per ally in the battlefield
- Resurrecting Corpses can no longer knock back characters that are rooted or immune to Displacement. Instead they delay their resurrection
- Fire Damage (e.g. Burning Ground, Flaming Arrow, Firelance) now remove all root-like effects from the targets
- Characters which are not visible to the player will no longer produce blood effects, idle sounds or death sounds
- Prevent most skills from playing sounds while their user is hidden
- Completely rework, how Melee Weapons worn by player characters lose Condition on an Attack. As long as the Attack does not ignore armor (like puncture), the weapon will always lose condition, if the Armor on the body part hit has at least 1 Condition remaining after the attack.
- Weapons no longer drop to the ground when their condition goes to 0. Instead they drop when the condition is lowered, while it was at 0 condition. Weapons are now considered *In poor condition*, when they have 0 Condition (down from 12 or less). A weapon that has 0 Condition now deals 50% less damage and its skills cost 50% more Fatigue
- **Dazed** and **Withered** no longer display a custom sprite on the affected character
- Humans who die from a decapitation or head-smashing, no longer produce a death-sound
- The combat map is no longer revealed at the end of a battle
- Tactical Forest Maps no longer randomly spawn **Grassland** tiles (2 AP per move)
- Tactical Swamp Maps no longer randomly spawn **Plashy Grass** tiles (2 AP per move)
- Fighting in the desert during the day now has a 20% chance to spawn a cosmetic Desert-Storm effect
- Ambience effects (e.g. rain, storm) during combat are now seeded using day number and day/night cycle as additional salt

## Crisis

**Undead:**
- Humans now only turn into zombies when the killer is from the Zombie or Undead faction
- Humans now have a resurrect chance of 100 (up from 33) and have a resurrect delay of 1-3 rounds (down from 2-3)

## World Map

### Renown

- Cancelling a contract now inflicts -50 Renown (down from -100)
- Add new additional penalty of -50 Renown when cancelling a contract for which you got paid in advance
- Failing a contract now inflicts -50 Renown (down from -75)
- You now lose 5 Renown every day (up from 3)
- Destroying a Location now grants +15 Renown (up from +10)

### Relation

- Force Attacking an ally on the world map no longer drops their Relation with you to 0 or causes a Morale Reputation hit. Instead it only makes them temporarily your enemy until you cancel the combat dialog or end the fight with them
- Whenever you start combat, lose 5 Relation with all Factions that you fight against
- Killing any character now changes Relation with their faction by -3 (down from -0.5). This action will now print a relation change entry with a reason
- Allies which die (not by your hand) during combat now cause you to lose 0.5 Relation with their faction
- Joining an ongoing battle involving an ally, causes you to gain 3 Relation with them
- Luring enemies into an allied location now causes you to lose 3 Relation with that allied faction
- Cancelling a contract now inflicts -5 Relation (down from -10)
- Cancelling a contract for which you got paid in advance now inflicts and additional -15 Relation (up from -10)
- Factions now offer you 2% worse prices for every point of Relation below 50 with them (up from 0.6%)

### Morale Reputation

- Whenever you start combat against a temporary enemy (e.g. when Force Attacking an ally), lose 2 Morale Reputation

### Player Party Strengh Rework

Player Party Strength (influences NPC world party decisions) is the sum of your strongest brothers. Its calculations is reworked the following way:
- Having less than 3 Brothers no longer grants free Strength
- The maximum limit for Brothers being counted is now equal to your fighting line, instead of being being decided by the respective scenario
- By default each Brother now contributes 12 Strength (up from 10)
- Each Regular Level now increases that amount by 20% (instead of +20)
- Each Veteran Level now increases that amount by 5% (instead of +20)
- Each regular and permanent injury now reduces the strength of that character by a multiplicative 10%

### Settlements

- Vastly improve likelyhood of successuly placing settlements during map generation by having each settlement consider every valid tile, instead of just 3000 random ones
- Settlements which would spawn exactly 1 tile from a coast or ocean will now instead spawn directly next to that coast or ocean
- During Map Generation: **City States** are now placed first, followed by Large Forts and Large Settlements, followed by Medium Forts and Medium Settlements, followed by Small Forts and Small Settlements, followed by any other settlements. As a result, larger settlements are more evenly spread out across the map, while smaller settlements fill the gaps
	- Large Forts and Large Settlements now need a distance of 22 Tiles between each other (up from 12)
	- Medium Forts, Medium Settlements and Small Forts now need a distance of 14 Tiles between each other (up from 12)
	- Small Settlements now need a distance of 10 Tiles between each other (down from 12)
- Resources of Settlements now scale 100% with the WorldDifficulty (up from 50% of it)
- Try out now costs 100% more. You can now dismiss recruits after you tried them out to make room for new recruits
- Armorsmiths will now sometimes sell Named Shields
- Southern Armorsmiths now sometimes sell **Assassins Robes**, **Gladiator Harness** and **Padded Armor Pieces**
- Marketplaces now sell **Crude Javelins** instead of regular **Javelins**
- Small civilian settlements now sell **Old Wooden Shields** and **Lute**
- Settlements with a **Temple** now regularly sell **Holy Water** in the Marketplace
- Tier 3 Settlements now sell **Bread** instead of **Grains**
- Big northern settlements now sometimes sell **Worn Kite Shields** and **Worn Heater Shields** and they rarely sell **Drums**
- **Weaponsmiths** and Armorsmiths now sell **Armor Parts** with a price multiplier of 1.25
- **Kennels** now have a Price Multiplier of 1.25 (up from 0.75)
- **Fletcher** now sell roughly 5 times as many **Throwing Spears** but with a price multiplier of 1.5 (up from 1.0)
- Nets sold by **Fletcher** now have a price multiplier of 2.0 (down from 3.0)
- Any settlement which does not produce any regular item currently will count as producing **Crowns**, so their caravans will transport stacks of crowns instead of transporting nothing
- Discovering a location now also discovers all factions belonging to it for the purpose of the Faction & Relation screen

### Rumors

- Completely rework the Tavern Rumor System
	- The first rumor you get for free in any tavern now never contains useful information
	- Any rumor you pay for now always contains useful information
	- A depleted rumor category now makes other rumor categories more likely, instead of producing useless rumors
	- If all rumor categories are depleted, then you will receive a useless rumor
	- Rework all vanilla rumor types to pick random valid targets, instead of going for the closest ones
	- Buying more rumors while at the maximum for the day no longer wastes crowns
	- Displays how many rumors you received so far
	- You can now get up to 5 **Tavern Rumors** every cycle (up from 4)
	- **Tavern Rumors** now have a linearly scaling cost. Each paid rumor costs an amount based on the standard (vanilla) rumor price, multiplied by the number of the paid rumor you are about to buy
- Add **Nearby Battle** rumor. It gives you information about a random nearby battle within 20 tiles
- Add **Nearby Party** rumor. It gives you information about a random nearby party within 20 tiles
- Add **Undiscovered Settlement** rumor. It gives you information about a random undiscovered settlement within 50 tiles
- **Named Item** rumor now targets locations up to 30 tiles away (up from 20). Add new fallback rumors for any Factions that has otherwise no rumors of this type
- **Nearby Location** rumor now only targets undiscovered locations. It now only targets locations up to 30 tiles away (down from unlimited)
- **Settlement Situation** rumor now only targets settlements up to 50 tiles away (down from unlimited)
- **Legendary Location** rumor now chooses a random legendary location (previously closest) up to 50 tiles away (down from umlimited). It is now 50% less likely to appear compared to every other category

### Attached Locations

- Allow every attached location, which produces something, to be raided. They are lightly defended and drop their produce and a paint item as loot. These locations go into lockdown while their settlement has the **Raided** situation making them unable to be attacked. They drop 1-2 of their produce and a paint
- Allow the following military attached locations to be attacked: **Barracks** (350 Resources), **Militia Barracks** (200 Resources), **Southern Militia Barracks** (350 Resources), **Wooden Watchtower** (210 Resources), **Stone Watchtower** (280 Resources) and **Southern Stone Watchtower** (280 Resources). They drop supplies, paint and may also contain named items
- **
- Trigger **Raided** situation in a settlement when any of its attached locations is destroyed

### Unique Locations

- Completely rework the **Ijirok** bossfight:
	- **Ijirok** loses **Crippling Strikes**, **Dent Armor**, **Return the Favor** and **Steelbrow**. It gains **Rebuke**, **Brace for Impact**, **Decisive** and Immunity to **Chilled** and **Frostbound**
	- **Ijirok** now has 2000 Hitpoints (down from 2200), 600/600 Armor (up from 140/140), 90 Melee Skill (down from 95), 50 Initiative (down from 95), deals 80-100 Damage (down from 100-130) and 100% Armor Damage (up from 75%). It now grants 8000 experience on death (up from 1500)
	- The Ijirok starts the combat now with 3 additional **Hollenhunds**, which skip their first turn
	- **Ijirok** now recovers 5% Hitpoints per turn (down from 6%). It now removes 1 stack of bleed per turn
	- **Spirit Walk** now costs 6 Action Points (up from 3) and it spawns a **Hollenhund** in the old position. It now has a range of 7 (down from unlimited) and can only target tiles that have no enemies within 4 tiles of them
	- **Gore** now has a cooldown of 2 rounds and can no longer be used while engaged in melee. It can only target tiles with at most 3 adjacent hostiles. It now knocks back its targets 2 tiles (up from 1). It now has a range of 7 (up from 6)
	- Add new **Antler Sweep** melee attack which costs 6 AP, has a 2 round cooldown and deals +20 Damage. It hits up to 3 enemies, knocks them back 2 tiles and staggers them (even on a miss)
- Completely rework the **Black Monolith** bossfight:
	- The player now spawns in the center
	- You now always fight against 45 enemies (down from 47)
	- The enemy forces are now split into three equally sized armies and placed with angles of 120° around the player
	- Fleeing from the combat always resets the complete encounter
- The **Rachegeist** in the **Watermill** location now spawns with 2 undead squires by his side
- Unique Locations that are not invisible now always have a VisibilityMult of 1.0, no matter what tile they are standing on, resulting in you always discovering them when they enter your field of view
- Defeating the Ijirok now also drops **Sword Blade** item, which allows you to do the Rachegeist fight without having to kill the Kraken
- The **Ancient Spire** now reveals an area of 3000 (up from 1900)
- The **Ancient Temple** will now reward you with a guaranteed **Mysterious Jug** (+1 Perk Point).
- The **Ancient Temple** now allows you to hire the riddler you meet during that encounter, if you choose the **Help me kick in that gate** option. He is a random cripple with the **Mad** Trait and the **Brain Damage** injury.
- **Black Monolith** now spawns some cosmetic badlands tiles around its location. It can now spawn roaming parties
- The **Stone Pillars** (Kraken) now always requires 3 Hides and 3 Dust, no matter how much you already had in your inventory
- Restrict the allowed Y coordinates for many unique locations to where their allowed tiles usually spawn to speed up map generation
- Most Unique Locations have a `DistanceToOthers` of 10 tiles (down from 15), allowing them to be placed closer to settlements and other locations during map generation. This will improve map generation speed and prevent cases of missing unique locations when too many settlements are generated
- Units from Unique Locations can no longer randomly become champions
- Restrict the Y-position of the **Oracle** unique location to be between 10% and 35% (previously unrestricted)
- **Flesh Cradles** now drop **Strange Meat** on death

### Attackable Locations

- Hostile Locations now hide their Defender Line-Up during night
- Disable the Reforged feature of scouting hidden garrisons by camping near them
- All Undead and Zombie locations can now send out roaming parties
- Hostile Locations will no longer spawn roaming parties or defenders while you are within 2 tiles of it
- At the start of each new campaign ~3 additional **Bandit Hideouts** are spawned in the world
- Fortification Walls are now guaranteed to have an opening in all 6 directions (up from 4)
- Named weapons now have a 40% chance to be the chosen item type for camps (up from 25,9%). Named shields, helmets and armor now have a 20% chance to be chosen (down from 24,7%)
- All non-unique hostile world locations now have standardized resources, influenced by a faction difficulty multipliers. The following resources already include these difficulty multiplier [Visual Overview Here](https://docs.google.com/spreadsheets/d/1fOc6TcgiVm9P_iOyVoqwYNoXETsnuc9I_4YbblBHV18/edit?gid=2122483876#gid=2122483876):
	- **Brigand Hideouts** now have 100 Resources (up from 70)
	- **Brigand Camps** now have 200 Resources (up from 180)
	- **Brigand Forts** now have 250 Resources (down from 300). They can now sometimes drop a smoke pot or a flash pot in place of a regular treasure
	- **Barbarian Shelters** now have 120 Resources (up from 75)
	- **Barbarian Camps** now have 240 Resources (up from 180)
	- **Barbarian Sancutaries** now have 300 Resources (down from 325)
	- **Draugr Barrows** now have 280 Resources (up from 250)
	- **Draugr Crypts** now have 350 Resources (down from 400)
	- **Draugr Fane** now have 420 Resources (down from 600) and a VisibilityMult of 1.5 (up from 1.0)
	- **Goblin Hideouts** now have 120 Resources (up from 70)
	- **Goblin Camps** now have 180 Resources (up from 120)
	- **Goblin Outposts** now have 240 Resources (up from 200)
	- **Goblin Ruins** now have 180 Resources (up from 150)
	- **Goblin Settlements** now have 300 Resources (down from 350)
	- **Nomad Tents** now have 100 Resources (up from 70) and a VisibilityMult of 1.0 (up from 0.8)
	- **Nomad Hidden Camps** now have 200 Resources (up from 180) and a VisibilityMult of 1.0 (up from 0.8)
	- **Nomad Tent Cities** now have 250 Resources (down from 300)
	- **Orc Hideouts** now have 140 Resources (up from 70)
	- **Orc Caves** now have 210 Resources (up from 100) and are guaranteed to drop 1 loot item (up from 50% chance)
	- **Orc Ruins** now have 210 Resources (up from 150)
	- **Orc Camps** now have 280 Resources (up from 140)
	- **Undead Crypts** now have 200 Resources (down from 230). They drop an additional alcoholic beverage and 5-15 Tools (up from 0)
	- **Undead Mass Graves** now have 240 Resources (up from 200)
	- **Undead Buried Castles** now have 300 Resources (down from 350). They now also drop either a Flash Pot, Fire Pot or Smoke Pot. They can now spawn up to 15 tiles from the nearest settlement (down from 20) and can now also spawn on steppe and desert
	- **Undead Ruins** (Zombies) now have 150 Resources (down from 180), if they are generated by the Zombie Faction and 180 Resources, if generated by the Skeleton Faction. They drop 1 Loot item (down from 2-3), 20-100 Crowns (down from 0-200) and 2-10 Tools
	- **Undead Hideouts** now have 100 Resources (up from 80). They now show their banner
	- **Undead Graveyards** now have 150 Resources (up from 130). They drop 1 loot item (up from 0-1), 10-80 Crowns (down from 1-200) and 2-8 Tools
	- **Undead Necromancers Lair** now has 250 Resources (down from 300) and it drops 8-20 Tools (up from 0)
- All Factions which build locations got their spawn behavior and rules tweaked. The most notable changes are:
	- **Brigands** now build up to 12 Locations by default (up from 9). No Brigand Location type can now take up more than 40% of their total locations
	- **Skeletons** now spawn now spawn up to 12 Locations (down from 16) and +6 additional locations during the undead crisis (down from +8). No Undead Location type can now take up more than 50% of their total locations. Skeleton Ruins can now appear in Steppe areas
	- **Nomads** now spawn +0 additional locations during any crisis (up from -2). No Nomad location type can now take up more than 40% of their total locations. Nomad Ruins can now appear in Steppe areas
	- **Zombies** now spawn +6 additional locations during the undead crisis (down from +8). No Zombie location type can now take up more than 40% of their total locations. Higher tier locations now spawn further away from settlements
	- **Barbarians** now spawn up to 9 Locations (up from 8) and spawn -3 additional locations during any crisis (down from -2). No Barbarian location type can now take up more than 60% of their total Locations
	- **Barrowkin** now spawn 0 additional locations during the undead crisis (down from +3). No Barrowkin location type can now take up more than 60% of their total locations. Higher tier locations now spawn further away from settlements. Their locations now spawn roughly 10 tiles further away from settlements
	- **Goblins** now spawn up to 12 locations (down from 13) and +6 additional locations during the Greenskin crisis (down from +8). No Goblin location type can now take up more than 40% of their total locations. Goblin locations can no longer spawn in the snow. Goblin Locations now only spawn either east or west, on the opposite side to where the settlements spawn. Goblins now only spawn either north or south, on the opposite side to where Orcs spawn
	- **Orcs** now spawn up to 12 locations (down from 15). No Orc location type can now take up more than 40% of their total locations. Orc Locations now only spawn either east or west, on the opposite side to where the settlements spawn. Orcs now only spawn either north or south, on the opposite side to where Goblins spawn
- Increase the `BuildCampTries` to 3 (up from 1) increasing the odds of placing camps with stricter tile requirements

### World Parties

- Add many new name combinations for roaming Mercenary Parties
- Introduce a roaming **Bounty Hunter** company. They behave very similar to roaming Mercenary Companies but use different units to fight. They have 25% more Vision. They are twice as likely to work for settlements which are hostile to the player
- **Peasants** have 20% less Vision
- World Parties are no longer stunned, when you cancel the combat dialog with them
- Food Products transported by Caravans now always drop at full stacksize and freshness
- Skip the first tick of every new world combat, causing them to last slightly longer on average
- Caravans from Tier 1 and Tier 2 civilian settlements now transport 2 produces (down from 3)
- Caravans from southern city states now transport 4 produces (up from 3). Those produces now sometimes include tools, medicine or ammunition
- Roaming **Mercenaries** now have 180 Base Resources (up from 150) and their available resources additional varries from 70% to 130%

## Contracts

### General

- Noble Factions can now have up to 3 Contracts at the same time (up from 1)
- Noble Factions now have a 1 day cooldown before spawning a new contract (down from 3)
- Northern Civilian Settlements can now only display at most 1 contract from the Noble Faction which owns them
- Northern Military Settlements can now only display at most 2 contracts from their own faction
- The maximum contract tier is now 1 (down from 3), allowing only 1 skull contracts to appear at the start of the game
	- Completing any ambition increases the maximum contract tier by 1
	- Completing the **Make Nobles Aware** ambition increases the contract tier by 1
- Tier 1 Contracts now add and subtract 20% less Renown
- Tier 3 Contracts now add and subtract 20% more Renown
- Contracts, which spawn party from nearby settlements (e.g. **Defend Settlement**) now mark them with a quest-icon

### Negotiating
- Any Negotiation now builds up between 2 and 21 Annoyance (from 3-6)
- Choosing *"We need to be paid more than this"* now:
  - causes -1.0 Relation with that faction (down from -0.5)
  - grants 10-30% more pay (up from 3%-10%) on a success
- Failing an individual attempt now has a 3% chance per Annoyance (down from 10%)
- Failing the Negotiation and losing the contract now:
  - happens when you reach 21 Annoyance (up from 10)
  - causes -5.0 Relation (down from -2.5)

### Specific Contracts
- Necrosavants in the scripted Ambush from the **Escort Caravan** contract now idle during the first round
- **Escort Caravan** contracts that are declined or which expire now spawn a caravan towards the destination if the town hasn't spawned one in a while
- **Find Location** and **Barbarian King** contracts no longer spawn a hint directly after loading and display the direction information of your last hint in your bullet points
- **Find Location** contract can now also choose **Barrowkin-**, **Brigand-**, **Barbarian-**, **Beast-**, **Goblin-**, **Orc-** and **Nomad** Location as the target (instead of just Skeleton and Zombie locations). It can now target locations which are in undiscovered regions. It can now appear as higher tier versions when targeting locations with lower visibility. It no longer grants +100 Crowns while playing with an **Unexplored Map**. It no longer has a guaranteed minimum pay of 300 Crowns
- **Find Location** and **Return Item** contract now have a 100% base chance to be in the contract pool -1% chance for every 10 Renown you have, down to a minimum of 10%. In Vanilla they have a 80% chance during day 1-3 and 10% afterwards
- During the **Escort Envoy** Contract: You move 20% slower, while the Envoy is in your party. The Envoy has 6 Action Points (down from 9) and the contract grants 50% more Crowns. The envoy now always takes 16 hours at the destination and that number is displayed and counted down in the contract description
- Add new twist to Tier 3 **Return Item** contract (20% chance), where an additional **Hexe** joins the fight on the side of the bandits. Add several new Itemnames for the contract target

## Events

- The Retinue-Slot Event will now trigger shortly after you unlock a new slot and will no longer replace a regular event
- **Caravan Hand expands Cart** can now also trigger after you have already upgraded your cart
- **Civilwar Conscription** now grants +7.5 Relation with the Noble House when you side with them (up from +2.5)
- **Drunkard loses Item** no longer targets named items. It can now also target items that are equipped to a brother. It now has an option where you order the Drunkard to search for the item. This recovers the item, but causes the same mood debuff on the drunkard as if he was flogged
- **Player plays dice** now has 50% less score
- **Infected Wound** now has a cooldown of 14 days (down from 21 days) and is thrice as likely to trigger, if you have no Medicine left
- **Wardogs fight each other** now only triggers, while you have more than 1 dog per 2 brothers (instead of at least 2 dogs in your inventory) and it will count and target any dog you own, even those currently equipped
- **Bird shits on Sellsword** now costs 5 Ammunition for shooting down the bird
- **Drunkard loses Item**, **Bad Omen** and **Player plays Dice** Events now have a cooldown of 21 days (up from 14)
- **Fat guy gets fit** no longer triggers for **Gluttonous** characters
- **Glutton eats Apple** now offers you a choice:
	- **Stop him:** he loses 1.0 mood
	- **Let him eat:** same as vanilla but he also loses **Gluttonous**
- **Civilwar Dead Knight** now grants a random **Full Helm** (instead of an **Decorated Full Helmet**)
- The **Orc Slayer** and **Crusader** (temporary Crisis backgrounds) now share 100% of their experience with your remaining party, when they leave you after the Crisis ended

## Situations

- **Full Nets** causes **Fishermen** and **Daytaler** to not be available for hire
- **Good Harvest** causes **Farmhand**, **Miller** and **Daytaler** to not be available for hire
- **Hunting Season** causes **Hunter**, **Poacher** and **Butcher** to not be available for hire
- **Preparing Feast** causes **Servants** and **Butcher** to not be available for hire
- **Rebuilding Efforts** causes **Masons** and **Lumberjacks** to not be available for hire
- **Rich Veins** causes **Miner** and **Daytaler** to not be available for hire
- **Safe Roads** causes **Caravan Hands** and **Peddler** to not be available for hire

## Difficulty

- **High Starting Funds** now grant 3000 Crowns (up from 2500), 100 Ammo (up from 80), 50 Tools (up from 40) and 50 Medicine (up from 30)
- **Medium Starting Funds** now grant 80 Ammo (up from 40), 40 Tools (up from 20) and 40 Medicine (up from 20)
- **Low Starting Funds** now grant 40 Ammo (up from 20), 20 Tools (up from 10) and 20 Medicine (up from 10)
- **Beginner Combat Difficulty** now grants enemy parties 100% resources (up from 85%)
- **Beginner Combat Difficulty** now causes player characters to receive 15% less hitpoint and armor damage from all sources. It no longer grants a hidden +5% chance to hit and -5% chance to be hit
- **Expert Combat Difficulty** now grants enemy parties 120% resources (up from 115%)
- **Beginner Economic Difficulty** now makes Contracts pay 20% more (up from 10% more)
- **Expert Economic Difficulty** now makes Contracts pay 20% less (down from 10% less) and makes Items sell for 20% less (down from 10% less)

## Scenarios/Origins

- **Beast Hunters** no longer loot 50% more trophies, they no longer have 10% worse prices and they no longer have **Fortified Mind** perk in every perk tree. Instead they will eat undesirable food (e.g. Strange Meat) as if it was normal food
- **Deserters** now start with 0 Renown (down from 150)
- **Gladiators** now has a roster size of 13 (up from 12), a difficulty Rating of 2 (down from 3) and start with 200 Renown (up from 100)
- **Lone Wolf** now has a roster size of 13 (up from 12) and starts with 100 Renown (down from 200)
- **Manhunter** now start with 0 Renown (down from 100)
- **Militia Origin** no longer grants every brother the **Militia Perk Group**
- **Northern Raiders** now start with -100 Renown (down from -50)
- **Rangers** now start with 0 Renown (down from 100)
- **Tutorial** now starts with 0 Renown (down from 100)
- **Trader** has a slightly more accurate description

## Ambitions

- **Battle Standard Ambition** now requires a minimum of 600 Renown in order to appear (up from 0)
- **Sergeant Sash Ambition** now requires a minimum of 1000 Renown in order to appear (up from 0)
- **Trade Ambition** now counts the sum of both transaction (buying and selling) instead of just the higher number of the two
- **Allied Noble Ambition** now also rewards a **Heraldic Cape** attachement on completion

## Tactical Scenarios

- Add **Follow the Tracks** Scenario for practicing a typical early game contract encounter
- Add Scenarios for the following legendary locations, to get a preview or refresher for what to expect in them: **Kraken**, **Ijirok**, **Sunken Library**, **Icy Cave**, **Witch Hut**, **Abandoned Village**, **Artifact Reliquary**, **Goblin City** and **Watermill**

## Other

- Level-Ups for Attribute with 2 stars have -1 to minimum roll and +1 to maximum roll (compared to Vanilla) and are fully randomized in that range (compared to Reforged)
- **Angry** characters are no longer dismissable

## Quality of Life & Polish

### Combat

- Add Setting (on) to for
  - displaying hitchance labels for all targetable primary (targetable) and secondary (if AoE skill) characters whenever you preview an attack skill
  - displaying chance to dodge label on the active entity, whenever you preview movement while in a Zone of Control
- Projectiles which fly into obstacles now play a sound effect and shake the targeted object a bit
- Automatically consume supply items, when looting or buying them
- Add Setting (on) to replace the default Auto-Loot Feature with a smarter system. When the player stash is full, the least valueable items are replaced with the excess loot. The following categories are ignored, when trying to make room: Unique, Precious, Crafting, Food, Tool, Usable
- Improve restore item after battle logic, to also restore items, which were dropped to the ground or picked up by another brother during battle
- Automatically replace broken (shields) or used (nets) equipment after each battle, if you have replacements in your inventory
- Introduce a new **Unworthy** effect which prevents the character from granting experience on death. This is given to all non-player controlled characters who grant 0 XP on death or are allied to the player
- Introduce a new cosmetic **Non-Combatant** effect, given to non-combatant characters, which explains that they do not need to be killed in order to win
- Add Setting (on) to display a glowing red eyes effect on any human-sized character, who is under the effect of **Killing Frenzy**, **Berserking Mushrooms** or has 3 stacks of **Decisive**
- Corpses of resurrecting Zombies and Humans now emit a slight purple particle effect
- Play dodge-animation for many actors when they dodge a ranged attack
- Whenever you preview a movement during combat, briefly highlight adjacent enemies, who would get a zone of control attack against you
- Play flee animation (short white blink) and fleeing sound effect, whenever an actors morale changes from another state to fleeing
- When a Brother dies (without getting struck down), a black skull will raise from his corpse
- Change mouse wheel zoom speed during combat to 0.1 (down from 0.3) and add Mod Setting to customize that mouse wheel zoom speed
- Play bleed animation whenever a bleeding character takes damage from bleeding. The animation intensity scales with the number of bleed stacks
- Loot that is not equippable in battle no longer appears on the ground (e.g. Beast Trophies/Ingredients)
- Add tooltip for the duration of tile effects (smoke, flames, miasma)
- Shorten the headshot chance tooltip line when targeting enemies
- Hovering over the tile of any corpse will now differentiate whether they were *struck down* (= survived with a permanent injury) or *slain* (died permanently)
- Allow moving and zooming the camera during combat while the game is pause
- Reduce scroll speed of combat log to 0.5 (down from 15)
- Display tooltip warning on skills, if they are connected to an item, causing them to be removed, if that item is unequipped
- Increase saturation of ambient light during midnight fights to 70% (up from 50%)
- Colorize corpse name in tile tooltips
- Regular (non-Champion) **Brigand Leader**, **Brigand Barons**, **Nomad Leader** and **Orc Warlords** no longer spawn with a unique name
- Add setting (on) to generate combat logs about chances and rolls for bypassing cover, when aiming at targets that are in cover
- Add setting (on) for showing your uncapped hitchance during combat, when it would exceed the maximum possible hitchance
- Add Setting (on) for displaying skill tags in the descriptions of active skills
- Add setting (on) for displaying combat log entries whenever a Non-Attack skill is used
- Add setting (1 second delay) for preventing the player from accidentally ending their turn shortly after the active entity recovered action points, or the movement was paused because an NPC was discovered
- Improve visibility of Miasma and Burning Ground
- Improve display name and icon of **Skeleton** effect on **Phylacteries**
- Lower saturation of spider corpses
- Spawn an overlay animation when depleting a throwing weapon or a quiver
- **Hand to Hand** and **Zombie Bite** skills will now always be sorted to the front in the UI
- **Knock Back**, **Hook** and **Repel** can no longer be used on enemies which are immune to Displacement or which are Rooted. Using them will now print a combat log with the roll and hitchance of the attack
- **Disarm** can no longer be used on enemies which are immune to disarm, stunned or which have no weapon equipped
- **Fortified Mind** and **Colossus** on all NPCs are now replaced with an equivalent amount of stats
- **Night Effect**, **Double Grip**, **Pattern Recognition**, **Bulwark** and **Man of Steel** no longer display a Mini-Icon
- Increase sprite size of **Crossbow** by 25% to make it more different from **Light Crossbow**
- The **Reload** skill is now always visible, even if your weapon is fully loaded
- All Unhold variants now use their full name in Tooltips and the Combat Dialog
- Add skill descriptions for all skills from the **Lorekeeper**
- Add wiggle animation whenever someone uses **Break Free**
- **Fast Adaption** now shows the amount of stacks in brackets behind the effect name
- Add tooltip about remaining duration of **Arrow to the Knee** effect
- Corpses will now display the round, in which they were created
- Play equip sfx, when NPCs swap weapons during combat
- Move position of **Recover** in the skill bar to the end and improve its tooltip
- Combat Log entries about Armor Items taking damage now also display the armor value before the hit
- Combat Log entries about Hitpoints taking damage now also display the hitpoint value before the hit
- Print combat log for hitpoint damage dealt, when an attack kills the target and include the hitpoints of the target before the kill
- **Fling Back** (used by Unholds) now has an animation delay of 250ms (down from 750ms)
- Improve automatic camera level adjustment, to make sure that you can always look at least 1 level upwards
- Adjust camera level automatically whenever a player character finishes movement
- Add Setting (on) for automatically adjusting the camera level, when previewing movement, to make sure that the targeted tile is visible and no adjacent tile is hidden by a hill. When you stop previewing a movement, reset the camera level to what it was previously
- Add Setting (on) for automatically adjusting the camera level, whenever you preview a skill, so that as many valid targets as possible are visible at the same time. When you stop previewing a skill, reset the camera level to what it was previously
- **Throw Fire Bomb** now only marks tiles for impact, if they would be affected by its fire damage. You can no longer throw it on a tile, if no tiles in the impact zone would be affected
- Display base troop name and icon in champion effect tooltip
- Slightly increase size of regular **Webknechts** and always generate a white mark on their back
- Make **Webknechts** spawned from **Spider Eggs** never spawn with white marks on their back
- Print a combat log whenever **Battle Flow** and **Recover** recover Fatigue
- Display the actual minimum armor penetration damage in attack skills, instead of always showing a 0 there
- Display combat log entry with round number when a new round starts
- Improve description of **Additional Fur Padding**,  **Bone Plating** and **Unhold Fur Cloak** and clarify that they only protect against body attacks
- Slightly improve wording of "weapon skills build up fatigue" tooltip on weapons
- Slightly improve zone of control related tooltips on many skills
- Automatically re-equip the accessory that you had previously equiped after an arena fight
- Reduce pan speed of tactical camera by 20%
- Add unique bleed icons for the first 5 stacks
- Improve smoke tooltip on tiles by linking to smoke effect
- Turn **Decisive** effect icon grey, while a character has 0 stacks
- Improve brightness and contrast of **Hold Steady**,  **Line Breaker**, **Net Pull** and **Onslaught** icons
- Use unique icon for **Sergeant** perk
- Add new icon for **Iron Sights** perk
- Display in the name of **Charmed Effect**, how many turns it has left
- Force the first combat log after starting, resuming or ending a turn, to come with a newline
- Change delay of **Aimed Shot** animation to 800ms (down from 1000ms)
- Play the **Ignite Firelance** animation in the actual direction you aim at
- Idle sounds of enemies during combat now play up to 50% less freqently
- The Retreat tooltip during combat now also lists the Melee Defense bonus your characters receive during Auto-Retreat
- Streamline existing skill-range tooltips and generate streamlined skill-range tooltips on all remaining skills automatically
- Improve tooltip of **Disarmed effect**, **Whip Disarm**, **Goblin Trophy** and **Orc Trophy** using a nested tooltips
- Improve tooltip of **Antidote** and its effects to emphasize that it also grants immunity against **Miasma**
- Create a combat log when **Bolster** triggers at least one morale check
- Lower UI Order of **Gain Ground** and **Passing Step** skills
- **Pummel** now only produces a scream when actually moving a tile after a successful hit
- Remove tooltip in ranged skills on NPCs that mention remaining ammo
- Add Settings to immediately stop the player movement halfway through, when it reveals an enemy (on) or an ally (off)
- Add Setting (on) to prevent combat logs, which are the result of the same skill execution, from producing empty newlines
- Add Setting (off) for preventing tile/enemy tooltips from being generated while it is not your turn
- Play a sound effect and print a combat log whenever your craftable schrat shield recovers condition
- Improve bullet points in rooting effects by linking directly to rooted concept
- **Armored Wiederganger** now display their complete name during battle, instead of just **Wiederganger**
- Add Setting (off) for making the hotkeys for **Wait** fire continuously, instead of only when released
- Improve saturation of tactical hollenhund sprite and make transparency values less random
- Slightly lower sound pitch of barbarian king and barbarian chosen. Slightly increase volume of barbarian king
- Reduce the Attack sfx volume of Wardogs and Warhounds by 20%
- Lower size and alpha value of blizzard special effects
- Change the name of all tactical objects called "Brush" into "Bush"

### World

- List most changes to Relation and Renown during Events and Contracts
- List changes to contract rewards during negotiation
- Display tooltips for the effects for all common settlement Situations
- Items that you bought or sold can now be sold or bought back for the exact same price as long as you didn't leave the town
- Add Setting (on) for displaying and adjusting a Waypoint that indicates, where your character on the world map is currently moving to
- Display terrain type name and day/night status in the subtitle of combat dialog
- Display Noble Faction Banner in the tooltip of Mercenary Parties
- Display contract difficulty tier in the contract details on the world map
- Display location image in combat dialog
- Display a small skull over icons of champions in world party troop composition tooltips
- Add Setting (on) for displaying forbidden destination ports (e.g. when they are hostile to you or the origin port)
- Add setting (off) for skipping the confirmation dialog when dismissing a freshly hired recruit (0 days with the company)
- Add setting (off) for triggering an autosave after every combat
- Distance text in rumors and contracts now display the tile distance range in brackets
- Display the current XP Multiplier of the viewed character when hovering over the Experience bar
- World Parties with champions will display an orange skull on top of their socket
- Hostile Locations now display a tooltip line if they hide defender
- Display Base Chances for special perk groups and hint towards additional conditions that influence their appearance
- Play unique sound effect, when crafting potions, elixirs, oils or antidote in the taxidermist
- Display duplicate Situations in towns
- Display all enemy NPCs in the combat dialog with a scroll wheel
- Display participating brothers in arena contract dialog
- Display quest state for goblin city in its tooltip
- Display global champion chance in daytime tooltip
- List nested tooltip for reward item in several ambitions
- **Frenzied Hyenas**, **Frenzied Direwolfs**, **Medium Nachzehrer** and **Large Nachzehrer** now use unique names on the world map and are no longer merged under one name
- **Frenzied Hyenas** and **Frenzied Direwolfs** are now visually 10% larger
- Add new orientation icons for **Frenzied Hyena**, **Frenzied Direwolf**, **Fallen Hero**, **Fallen Betrayer** and **Rachegeist**
- While playing the **Cultist Origin**, display in backgrounds tooltip whether they are convertable to a cultist
- Any location that you discover now removes fog of war from the tile it is sitting on
- Add option in arena contract dialog to "think it over", if too few, or the wrong brothers were selected for the fight
- Relation changes that come with a reason now also show the value in brackets, that you gained or lost from this action
- Subsequent relation changes with the same value and same reason will be combined into a single line with a multiplier in brackets
- Faction Relation tooltips now show whether you are Allied or Hostile with that faction
- Faction Relation tooltips now show price multiplier from relation
- Change mouse wheel zoom speed on the world map to 0.4 (up from 0.3) and add Mod Setting to customize the mouse wheel zoom speed on the world map
- Increase Alpha value of world party label background to 150 (up from 102)
- Change name color of permanently hostile world enemies to use the same one, that temporary hostile enemies use, to improve readability
- Add new orange world party name color for factions that have between 20 and 30 relation with the player
- Add Setting (on) for displaying the exact Relation whenever its indirect term appears anywhere
- Add Setting (on) for displaying the exact Morale Reputation whenever its indirect term appears anywhere
- Add Setting (on) for displaying the exact Renown whenever its indirect term appears anywhere
- Add Setting (on) to display the AI intent of world parties (attacking/fleeing)
- Add Setting (on) to grey-out inactive attached locations
- Add Setting (on) for displaying the accurate day ranges in brackets for estimated contract/situation durations and the time you last visited a settlement
- Peasants and Caravans on the world map display a banner
- Display reason when the owner-faction of a faction loses relation with you, because you lost relation with that child-faction
- Add tooltip for undesirable food (e.g. Strange Meat) explaining that their are eaten last
- Add Setting (on) for displaying non-settlement location names and numerals while they are within your vision (Lairs, Unique Locations, Attached Locations)
- Add sound effect when expanding or collapsing the contract details
- Display placeholder in Faction & Relation screen for any civilian faction that you have not yet discovered
- Display Factions in the Faction & Relation screen, even if they have 50 Relation with you
- Brothers that "die" outside of combat (e.g. Events) will now always transfer their equipment into your stash
- List the effects of camping in the camping tooltip
- Reduce lag when opening Taxidermist or crafting in Taxidermist, when many blueprints are avaiable or the player inventory is large
- Display the Player Strength in the roster tooltip
- Attached Locations now list the items they produce in their tooltip
- Add sound effect when unlocking a perk
- Play a sound effect after finishing to load a campaign
- Destroyed attached locations now display their original name, instead of just being called "Ruins"
- Add Setting (on) for marking named/legendary helmets/armor or armor with attachments as to-be-repaired whenever it enters your inventory
- Add Setting (on) to display food duration (in days), repair cost and minimum medicine cost in brackets behind those supply values
- Add 0.8 second delay, before you can click the buttons in event screens to prevent accidental missclicks
- The Player Banner is no longer hidden while camping
- Add Concept and Tooltip for Day-Night Cycle, when hovering over the day-night disk
- Slightly Lower the volume of the annoying kid sfx in towns
- Remove redundant reward text in **Allied Civlians** ambition

### Misc

- Add calculation breakdown for many attribute tooltips in the character screen, listing all skills which influence that attribute
- Save last campaign settings persistently across game sessions
- Reduce the height of "autosave" and "quicksave" savegame entries in the main menu by around 25%
- Add setting (on) for displaying silhouettes of items from the bagslots on the character
- Increase size and spacing of all colored instances of the minus-sign in tooltips, to be in line with the size of the plus sign
- Display relative XP in Character Screen instead of absolute values
- List total XP in experience tooltip
- Allow the Retinue Hiring Screen to be opened, while not having a Retinue Slot unlocked yet
- Supplies (Crowns, Tools, Medicine, Ammo) are now consumed instantly after buying, looting
- Display current and maximum amount of servings in tooltips of food items
- Quiver and Weapons that contain Ammo now display the supply cost for replacing ammunition in them
- Add new Concepts for **Armor Penetration**, **Critical Damage**, **Displacement**, **Hitchance**, **Level Up**, **Mood**, **Rally**, **Readiness**, **Recently**, **Stunned**, **Talent**, **Threat** and **Weight** and and apply these Concepts to existing weapons, items, perks skills
- Add setting (on) to show the absolute mood value instead of a percentage in the mood tooltip
- List the exact mood changes in brackets in the mood tooltip
- Add settings for **Encumbrance** (on) and **Ammo Warning** (on) for displaying mini icon on top of individual characters in the character screen, when those effects are active
- Display required ammo type in tooltip of **Ammo Warning**
- **Throwing Weapon** and **Throwing** are now called **Throwable**
- **Musical Instrument** are now called **Instrument**
- Slightly move the dismiss button downwards
- Improve the Vanilla Concepts **Chance to hit head**, **Vision**, **Renown**, **Fatigue**, **Stamina**, **Initiative**, **Resolve**, **Melee Skill**, **Ranged Skill**, **Morale** and **Morale Check** and add nested tooltip for all morale states (except **Steady**)
- Write campaign seed in the log when starting a new campaign
- Improve the Reforged Concept for **Turn** and **Zone of Control**/**Engaged in Melee**
- Display amount of Overdoses (`PotionsUsed`) in the background tooltip, if > 0
- Improve Goblin Poison, Spider Poison item, skill and effect tooltips
- Display item type names for Ammunition, Accessories, Consumables, Food and Quest Items in the item tooltips
- Improve tooltips of **Battleforged**, **Steelbrow** and **Crippling Strikes** perks and **Chop**, **Bandage Ally** and **Use Antidote** skills
- Clarify in **Rebuke** perk description that it does not stack with other effects that grant counter attacks
- Improve artwork for **Nimble** perk and remove effective hitpoint calculation from its tooltip
- Improve artwork for **Tattered Sackcloth** item to make it stand out more from **Sackcloth**
- Reduce scroll speed of origin selection to 0.5 (down from 5)
- All effects of the difficulty settings are now listed as tooltips before world generation
- Shorten **Reach** tooltip line on weapons
- Add Setting (1.0) for the size of a glow, that is displayed at the top or bottom edge of scrollable lists, while there is more content to scroll to in that direction

## Mods

This section talks about adjustments made to other optional mods, when present alongside Hardened. It can be ignored if you don't use those mods

### Crock Pot

- **Burning Torch** (granted by **Ignite Torch**) now also grants Immune to **Chilled** and **Frostbound**
- Regular **Caves** now have 180 Resources (up from 140)
- **Caves** with larger beasts (Lindwurms, Unholds) now have 240 Resources (up from 210)
- **Witch Huts** now have 280 Resources (up from 210)
- Tier 2 **Return Item** contracts with the Necromancer twist now spawn a **Hooded Man** (instead of a **Necromancer**)

### Dynamic Spawns

- Streamline dynamic party size calculation resulting in overall smaller average party sizes during the mid game
  - Parties will now always spawn units until they hit an `IdealSize` value that is determined through `::Hardened.util.genericGenerateIdealSize`
  - After the `IdealSize` is hit, parties will now always upgrade units, until there is nothing more to upgrade
- Add `::DynamicSpawns.Class.Party.removeSpawnable(_id, _all = true)` for removing spawnables from a party during party generation

## Fixes

### Vanilla

- Vanilla Enemies that have no head are no longer decapitatable or smashable
- Add setting (on) to improve positional sound during combat
- Always reveal the user of a skill to the target of the skill
- Always reveal the user of a skill to the player, if they target a tile that is visible to the player
- Parties on the world map are no longer hidden after loading a game, while the game is still paused
- Spiders will now give up when their team has given up even if there are still eggs on the battlefield
- Remove the hidden "25% more injury threshold" for all characters when receiving a head hit
- You can no longer do two Arenas during the same day
- Negative changes to faction relation are no longer rounded up and positive changes are no longer rounded down
- The bagslots on the player paperdoll are now centred correctly on characters who have 1 or 3 bagslots
- Retreating NPCs, that are fleeing and in Zone of Control will now seek the border correctly, if possible
- Remove the requirement for the player to be on a road in order to receive crisis news events. This prevents Events from stop appearing when you are away from a road for a longer time
- Fix available fatigue changing, when a character gains- or loses Stamina during combat (e.g. through an injury)
- Fix "Minimum Damage" (appears on one-handed hammer attacks) not being mitigated by Melee-, Ranged- and Hitpoint Damage Mitigation
- Fix **Battle Standard** resolve effect not updating on allies when equipping or unequipping it
- Fix Ranged AI ignoring hitchance and expected damage, when calculating the best target to attack
- Fix projectile decals on the ground from  projectiles going east-to-west not being flipped correctly
- Reroll tactical map seed when Attached Locations are rebuilt
- **Repel** can no longer push someone back in a 90° angle
- Economic Difficulty now affects all prices instead of just some of them
- Other Actors moving in or out of the range of someone with **Lone Wolf** now cause that effect to update instantly
- Allow cut, copy and mark operations in input fields that are full. Limit Ctrl-Combinations, Delete and Arrow Key presses in input fields to one per press
- Items that you drop during battle are now correctly re-equipped afterwards
- Improve knock back logic for **Spiked Impaler** to behave like the Knock Back skill from shields
- Newly spawned faction parties no longer teleport a few tiles towards their destination during the first tick
- Hitpoint and Armor damage base damage rolls for attacks are no longer separate. The same base damage roll is now used for both damage types
- Hitpoints recovery on brothers is now more accurate (camping recovery fix)
- Fix AI Combat being cancelled when loading an autosave from before attacking them
- Fix sound effect for the first round triggering too early during the loading screen of a battle
- Fix current preview not being fully cancelled when ending the turn before stopping preview
- Fix duplicate sound effect when moving an equipped item to the bag slow via a right click
- Fix **Swallow Whole** setting morale of fleeing characters to breaking
- Fix fleeing enemies in Zone of Control sometimes not breaking themselves free from roots
- Fix Armor Damage on Weapon tooltips sometimes being off by 1%
- Fix noble troops spawning for a settlement faction, failing to spawn tabards during combat and glitching out
- Fix rare cases of contracts triggering start function multiple times
- Fix undead (skeleton) faction spawning zombie locations (it is the job of the zombie faction to spawn their own locations)
- Fix poisons inflicted by coated weapons not playing a sound effect
- Fix Goblin Settlements not respecting the distance to other locations when spawning
- Fix overlay icon y-offset on hills which are currently cut-off because of a low camera level
- Fix **Blacksmith Follower** increasing the odds of looting weapons from NPCs
- Fix some positional effects (e.g. Lone Wolf or Entrenched) visually persisting outside of combat
- **Knock Back** now displays its hitchance bonus correctly in the preview
- Fix Armor Items and Accessories not being swappable during Tactical Scenarios
- Fix enemies in Tactical Scenarios sometimes playing too defensive
- Fix hitfactor tooltips displaying hitchance related entries for Non-Attacks
- Fix covering tiles being highlighted when aiming with Non-Attacks
- Fix tile preview for many ranged Non-Attack skills not being accurate when the targeted tile level is different by more than 1 level
- Fix shields sometimes showing up as damaged even if they have more than 50% condition
- Fix UI Scale in the options being able to be set to a value that can brick your UI
- Fix world map zoom sometimes zooming too far during lag
- Fix tactical map zoom/pan sometimes zooming/panning too far during lag
- Fix **Dodge** defenses sometimes not updating immediately after receiving an initiative buff/debuff
- Fix Quivers needing to re-use the same ID to be correctly identified as ammo
- Fix **Overwhelmed Effect** being removed at the start of a new round
- Fix **Necrosavants** sometimes walking instead of teleporting
- Fix rare situation in which town screens won't open correctly
- Fix incomplete null check in `generic_item`
- Fix some parties, spawned by contracts, continue being ignored by NPCs after the contract has been cancelled
- Fix ironman autosaves after battle not saving autolooted items
- Fix shieldwall animation still showing up on NPCs who lost the shieldwall effect offscreen
- Fix spearwall animation showing up on NPCs who lost the spearwall effect offscreen
- Fix barbarian **Drum** being double grippable and not blocking offhand correctly despite being a two-handed weapon
- Fix **Headhunter** and **Fast Adaption** sometimes not triggering correctly from zone of control attacks
- Fix keyboard inputs for camera movement in combat not being combinable
- Fix rare cases of caravans despawning when loading a save
- Fix rare end-of-combat freeze, when clicking "It's over"
- Fix world parties able to join the same fight multiple times
- Fix newly added effects triggering an overlay animation and initial effect, even if they are removed immediately (e.g. due to an existing immunity)
- Fix skills being removed during onUpdate, onAfterUpdate or onSkillsUpdated sometimes still applying their effect until the next update triggers
- Fix the same Human being able to play the same sound effect twice in a row
- Fix destroyed locations being able to generate defenders
- Fix Non-Scaled Experience gained (e.g. via Event or Dismissing Brothers) still being scaled by XP effects on the receiving character
- Fix **Goblin Wolfrider** having no `ShakeLayer` for `BodyPart.All` defined
- Fix **Wolf**, spawned by a dying **Goblin Wolfrider**, sometimes having an action in the round it spawned
- Fix **Drums of War** (from Barbarian Drummer) spawning 2 overlay icons on each target
- Two entities can no longer accidentally get teleported (e.g. via Knockback) onto the same tile
- Every accessory now plays a default sound when moved around in the inventory
- Fix downwards offset for accessory and ammo items images on paperdoll
- Fix Roads spawning directly on the map border
- Fix Settlements with water access sometimes not generating a port
- Fix missing-sprite errors when `onUpdateInjuryLayer` of an actor is called before it is fully initialized
- Fix rare division by 0 bug when `actor::updateOverlay()` is called before the actor is fully initialized
- Fix Armor Damage combat logs being generated for non-visible actors
- Change the inventory icon of the **Witchhunter's Hat** to look exactly like the sprite on the brother
- Characters under berserker mushroom effect no longer yell when they use ranged attacks
- Prevent the same random human name (e.g. for Leader or Knight) to be generated in succession
- **Line Breaker**, **Swallow Whole**, **Throw Net** and Throw Pot/Flask skills are no longer considered an Attack
- Setting a faction as a temporary enemy now instantly updates the name labels of all their world parties accordingly
- Fix `ai_sleep` not passing its skill when calling `queryTargetValue`
- Make **Swallow Whole**, **Hex** and **Charm**  call and consider `queryTargetValue`
- Rewrite `queryActorTurnsNearTarget` from `behavior.nut`, making it more accurate by considering current action points
- Remove a duplicate loading screen

### Reforged

- Fix various compatibility Issues when trying to start or end Tactical Scenarios
- **Calculated Strikes** now works against stunned enemies
- The perks **Strengh in Numbers** and **Dynamic Duo** now instantly update the actors stats, if another actor moves adjacent to or away from them
- Improve **Shieldwall effect** when viewed as a nested tooltip
- Fix **Sergeant** perk not showing any perk description
- Fix Item Swaps sometimes requiring a different amount of Action Points than advertised at first
- **Net Pull** is no longer considered an Attack
- Fix **Frostbound** being permanently removed if a character entered combat with a temporary immunity to chilled
- Fix **Frostbound** still affecting characters who gain immunity to chill during combat
- Fix crash when trying to sling the same type of pot multiple times with the same character
- Change the icon of **Sapling Harvest** to that of the sapling overlay icon
- Mention in **Professional**, that it will never roll **Dagger Group**
- Disable incompatible Reforged Settings **Auto-Negotiate Attempts** and **Skip Contracts To**

### MSU

- Fix **End Turn** button not showing the up-to-date keybind combinations in its tooltip
- Fix keybind for ending the current turn not including the vanilla keybind "F" by default
- Fix vanilla keybinds for ending turn still being active
- Improve `skill::verifyTargetAndRange` by checking for visibility if the skill owner is the active entity
- Fix Weapon Types not breaking into new lines correctly

### Other Mods

- Fix(Combat Simulator) Tactical Scenarios not starting correctly
- Fix(Dynamic Spawns) Unit order in UnitBlocks not taking subparties into account
- Fix(Swifter) image of active entity in the turn sequence bar vanishing on higher combat speed
- Fix(Extra Keybinds) Log Error, during ExtraKeybinds_onQueryEntityItemSwaps

## For Modders

This section can be skipped by any regular user. It is only meant as an overview about the extend of new functions and members added by this mod

- Add `location::HD_onGetLocalCombatProperties(_combatInfo)`, which is called at the end of the `getLocalCombatProperties` for the location whose part of it
- Rewrite `::World.State.showCombatDialog` by using `getLocalCombatProperties` as the one source of truth for compiling the dialog information
- Add `settlement::m.HD_OwnContractChance` and `settlement::m.HD_OwnContractChance` for determining seeded chances whether available contracts from the pool are actually displayed to the player
- Add `settlement::m.HD_OwnContractsMax` and `settlement::m.HD_ForeignContractsMax` restricting how many contracts from those pools can be displayed at the same time in a settlement
- Add skill::HD_onGetTargetingTooltipAsUser` and `skill::HD_onGetTargetingTooltipAsTarget` for adding targeting related tooltips that are not related to hitchance
- Prevent multiple calls of getLocalCombatProperties from filling `PartiesInCombat` multiple times. It is now only set by `startCombat`
- Add `contract::HD_getDifficultyImage()` for fetching the difficulty icon representing this contracts difficulty
- Add `actor.HD_inflictFatigue(_amount, _printLog = true)` for inflicting fatigue damage to a target
- Add `contract.HD_getDifficultyTier()` and `contract.HD_setDifficultyTier()` for the difficulty tier (amount of skulls) of a contract
- Add `HD_IsMobilitySkill = false` member for `skill` which can be used to declare a skill as a `Mobility` skill requiring to not be rooted to be used
- Add `actor::HD_getInitiativeModifierFromFatigue()`
- Add `HD_hide(_defaultValue)` for MSU Settings, which hides settings introduced by other mods and causes them to instead return the passed default value
- Add `weapon::HD_getWeaponTypesAsArray()` which returns an array of all individual weapon types on the weapon, excluding `None`
- Add `item::HD_addConnectedBuff(_skill)` for adding connected buffs to an item, which will survive Item Refreshes
- Add `item::HD_refreshItem()` for refreshing (unequipping and re-equipping) an item, without removing connected buffs
- Trigger up to 5 additional `skill_container::update()´, if any skill was marked as `IsGarbage` during any of those updates
- Add `skill::m.HD_PreventedByProperties = []`, which can be used to define keys of boolean values from `::Const.CharacterProperties`. If any of those is `true`, then this skill will be prevented from being added to this character and deleted, if already present
- Add `skill::m.HD_IsBleed = false`, which needs to be set to `true` for any skill that identifies as a bleed. This flag is turned on for `bleeding_effect` and `rf_sanguine_curse_effect`
- Add `actor::HD_isBleeding()`, which checks for the existence on any skill on the actor with `HD_IsBleed == true`
- Add `skill::m.HD_IsPoison = false`, which needs to be set to `true` for any skill that identifies as a poison. This flag is turned on for `goblin_poison_effect` and `spider_poison_effect`
- Add `actor::HD_isPoisoned()`, which checks for the existence on any skill on the actor with `HD_IsPoison == true`
- Support `::Hardened.Private.LastSpawnedActor` which is a WeakTableRef to the last entity, that was spawned during combat using `spawnEntity`
- Add `::Hardened.util.getAllTilesHalfMoon`, which can be used to fetch all tiles belonging to a moon-shaped attack pattern
- Add `::Const.CharacterProperties.HD_ImmuneToChilled = false`, which makes a character immune to **Chilled** and **Frostbound**
- Add `skill::HD_generateHitInfo` for generating a standardized ready-to-use HitInfo instance for applying non-attack damage with skills
- Add **MV_HitChanceMax** character property which can be used to do incremental changes to the hitchance cap
- Add `skill::HD_isUsableOnForFree()` for checking if a skill can be used on something, ignoring cost and cooldowns
- Change Ranged Ambition to check for the existence of ranged mastery perk instead of `IsSpecialized` flags
- **Bow Mastery** no longer sets `IsSpecializedInBows = true`. The shooting range for bow skills is now granted directly by bow mastery
- Support squirrel tag `[wbr][/wbr]` which translate into the html tag `<wbr>`
- Add `shield::HD_hasCompanyColors()` which returns true, if this shield has the colors of a mercenary company
- Add `actor::HD_isUnarmed()`, which returns true, if the actor has no mainhand item equipped or is currently disarmed
- Add `location::isSouthern()` which tries to determine, if this location is southern or northern
- Add `attached_location::m.GoesIntoLockdown = false` which can be set to true to prevent this location from being attacked while its settlement has the **Raided** situation
- Add `faction::HD_getHighestUIBanner()` for getting the UI banner of the owner of the faction, if there is one, or that of the faction otherwise
- Add `character_background::HD_getNamePlural()` for getting the `getNameOnly` in a simple auto-generated plural form
- Have every faction start as undiscovered when starting a new scenario
- Add `location::getFactions()` for returning an array of all factionIDs, who this location belongs to. This is similar to the settlements::getFactions() function
- Add `injury::HD_isAffectedByInjuries(_properties)` which combines all injury immunity checks and returns true or false
- Add `skill::HD_getAllTargets()` which returns an array of all tiles that can be currently targeted by that skill
- Add `HD_UsableInZoneOfControl = true` member for `skill.nut` which can be set to `false` to make an active skill unusable while engaged in melee and adding boilerplate tooltips for that
- Add `actor::HD_isInZoneOfControl()` which returns `true`, if that actor is currently engaged in melee
- Add `::Tactical.TurnSequenceBar.HD_protectTurnEnd()` for briefly preventing the player from ending the current turn, if the setting is enabled
- Add shared boilerplate code for location build actions into `faction_action`
- Add `actor.m.ChestConditionRoll = null` and `actor.m.HelmetConditionRoll = null` which can be assigned WeightedContainer to define armor condition percentages of the assigned armors
- Add `::Hardened.util.registerScenario(_script)` for registering new custom tactical scenarios inheriting from `scenario_hd_template`
- Add `::Hardened.util.enforceFlexSpawnable(_party, _spawnableIdArray, _maximumAmount)` for enforcing a maximum shared amount of existing spawnables during party generation
- Add `weapon::HD_getDropChance()` which can be overwritten to assign custom and dynamic drop chances for weapons
- Add `::Hardened.util.findUnusedMercenaryName()` which returns a name from `::Const.Strings.MercenaryCompanyNames` which not used by any world party, while replacing %randomname% with a random character name
- Add `::Const.World.HD_InventoryUpgradeSlots` array, that defines how many inventory slots each upgrade of the cart grants to the player
- Add `item_container::HD_removeItemAnywhere(_item)` function that unequips an item from this item container, no matter if it is in the bag, or directly equipped
- Add `asset_manager::HD_getAllItems()` function which returns an array with all items that are in the player inventory or equipped to any brother
- Add `asset_manager::HD_removeItemAnywhere(_item)` function which removes an item from the player inventory or unequip it from any brother
- Add `faction_action::HD_ScoreOverwrite = null` which can be adjusted to overwrite the Score for this action (if it rolled a score > 0)
- Add `settlement::HD_getBuildings()` which returns an array of all settlement buildings
- Add `building::HD_onUpdateOtherShopList(_id, _list)` event which triggers after the shoplist of a town building is generated
- Add `::Hardened.util.getAllWorldEntities()` which returns an array of all world entity (locations, and parties alike)
- Add `world_behavior::HD_onRemoved()` Event, which triggers just before that order is removed by `world_controller::popOrder`
- `skill::RF_isNewSkillUseOrEntity` will now always return `true`
- Add `::Hardened.Global.WeaponSpecFatigueMult = 0.8` which can be used to adjust the fatigue discount, granted by all weapon masteries
- Add `HD_AttacksPerUse = 2` and `HD_DamageTotalMult = 0.5` for `cascade_skill` and `hail_skill` to manipulate, how often and how hard the three headed flail hits per skill use
- The default amount of `money_item` now defaults to 200 (up from 0), allowing it to be used for example as produce
- Add new `Clarifications` unified perk description effect type, which can be used to give additional context or clarify frequently asked questions about a perk interaction
- Add `actor::isHuman()` check
- Add `ammo::HD_onReload(_reloadedItem)` event which triggers whenever that ammo item is used to reload something
- Add `actor::HD_onStartFleeing` event, that is fired, whenever the morale state of that actor is changed from a different state to fleeing
- Add `HD_ConditionMultMin` and `HD_ConditionMultMax` for `named_weapon` to control the range in which the condition rolls
- Add `CostMultPerRegularLevel = 1.1` and `CostMultPerVeteranLevel = 1.03` for `character_background`
- Add `actor::HD_onFleeing` event, which is always triggered, when that actor changes from another morale state into fleeing during a checkMorale call
- Add `::Hardened.util.findUnusedMercenaryBanner` for finding a banner that is currently neither used by the player nor by any mercenary party on the world map
- Weapons now pass down their Armor Penetration values into their attack skills. If you want to design attack skills with different Armor Penetration, you need to change those inside of onAnySkillUsed
- "Free" skills, that are not triggered by another skill, (e.g. Zone of Control attacks) now increment the `::Const.SkillCounter`
- Add `::Const.Difficulty.StartingResources` with entries for each difficulty setting for the starting resources on a new campaign
- Add `HD_MinConditionForPlayerDrop`, `HD_ConditionThresholdForDrop`, `HD_MinConditionForDrop` and `HD_BaseDropChance` to control drop behavior of helmets and body armors
- Automatically include `_config.nut` file, if it exists in the data folder for quickly applying personalized squirrel changes. This file is loaded during `::Hooks.QueueBucket.Late`
- Add `::Hardened.Global.FactionDifficulty` table with resource multipliers for all notable factions in the game, which can be modified
- `ContractScalingBase = 1.0` and `WorldScalingBase = 1.0` are now multiplicatively with Day/Renown scaling (instead of additively)
- Reroll named loot whenever an attached location is set active again
- Add `attached_location.m.IsRaidable` which makes the attached location attackable, causes it to spawn defenders and makes it spawn a defender tooltip
- Add `skill.m.HD_IsUnique = false`, which can be flipped to `true` to prevent skills from being added to an entity, if the same skill is already present
- Trigger `onSpawned` for `attached_location` whenever it is assigned to a settlement
- Add `faction::HD_PricePctPerPositiveRelation = 0.003` for controlling how much prices improve when gaining Relation
- Add `faction::HD_PricePctPerNegativeRelation = -0.02` for controlling how much prices worsen when losing Relation
- Add `faction::HD_NeutralRelation = 50` for deciding what the point of reference for relation pricing is
- Add `weapon::HD_BaseDropChance = 60` for controlling the chance that weapons, worn by NPCs, drop
- Add `::MSU.Text.colorNeutral` for coloring a text blue
- Add `player::HD_XPValueBase = 50`, `player::HD_XPValuePerRegularLevel = 50` and `player::HD_XPValuePerVeteranLevel = 10` to allow more granular changes to the getXPValue return value
- Add `HD_ConditionThresholdForDrop = 0.0` for shields to define their minimum relative condition required to be eligible for dropping when worn by enemies
- Add `HD_BaseDropChance = 50` for shields to define their random drop chance when worn by enemies
- Add `HD_BaseDropChance = 100` for accessories to define their random drop chance when worn by enemies
- Add `getTooltipWithoutChildren()` for `item.nut`, which calls `getTooltip()` of it but removes all children entries from it
- Add `HD_onAfterUnEquip()` for `item.nut` which is always triggered following the `onUnequip()` event after the item connection has been severed
- Add `HD_ConditionValueThreshold = 0.0` for `item.nut`, which can be adjusted to define a minimum value of the item disregarding current condition
- Add `HD_DamagedConditionChance = 50` and `HD_DamagedConditionMin = 0.4` in `building.nut` which can adjust the chance and condition of damaged market items
- Completely rewrite/overwrite `fillStash` from `building.nut`, making it more moddable:
	- Add `getShopAmountMax()` function for `item.nut`, which can be used to define custom maximas for items being generated for shops
	- Add `getRarityMult(_settlement=null)` for `item.nut`, which can be used to define a custom item-specific rarity multiplier for item generation for shops
	- Add new `HD_IsBuildingSupply = false` for `item.nut` that can be used to mark items as "BuildingSupply". `isBuildingSupply()` can be used to check for this value
	- Add new `HD_IsMedical = false` for `item.nut` that can be used to mark items as "Medicine". `isMedical()` can be used to check for this value
	- Add new `HD_IsMineral = false` for `item.nut` that can be used to mark items as "Mineral". `isMineral()` can be used to check for this value
- Completely rewrite `getBuyPrice` and `getSellPrice` from `item.nut` making it much more compatible and reducing duplicate code
	- Add `getBaseBuyPrice()` for `item.nut`, which returns `::Const.World.Assets.BaseBuyPrice` or any custom alternative value, depending on the item
	- Add `getBaseSellPrice()` for `item.nut`, which returns `::Const.World.Assets.BaseSellPrice` or `::Const.World.Assets.BaseLootSellPrice` or any custom alternative value, depending on the item
	- Add `isBuildingPresent(_settlement)` for `item.nut`, which returns `true`, if there is a building in this town present, that produces this item or makes it otherwise more common
- Add `getProduceList()` for `attached_location.nut` which returns an array of produces produced by this attached location
- Add new `::Math.clamp(_integerValue, _min, _max)` and `::Math.clampf(_floatValue, _min, _max)` functions
- Add simple cooldown framework for skills. E.g. set `this.m.HD_Cooldown = 2` to only allow a skill to be used once every two rounds
- Set `IsNew` to `false` when deserializing injuries
- Add new `::Hardened.Temp.RootSkillCounter = null` variable, which will contain the SkillContainer of the root skill in a delayed skill chain, or `null` while not inside a skill execution
- Entities which have `this.m.IsActingEachTurn = false` (e.g. Donkeys, Phylactery, Spider Eggs) will now trigger `onRoundEnd` after every other entity has triggered it and trigger `onRoundStart` before every other entity has triggered it
- `IsSpecializedInShields` is no longer set to `true` by **Shield Expert**
- `IsTurnStarted` in `actor.nut` and `agent.nut` is no longer set to `false` when a character ends their turn. It is now only set to `false` at the start of a new round
- Introduce new `setWeight` and `getWeight` function for `item.nut` to make code around itemweight more readable. They work on the same underlying StaminaModifier but in a reversed way
- Add `setSkillsIsUsable` for skill.nut, which toggles `IsUsable` of all skills on the actor matching a certain condition
- `onMovementStep` now calls `onUpdateVisibility` for the entity after the `onMovementStep` skill event happened instead of before, allowing you to better implement effects, where vision depend on positioning
- Add new `AffectedBodyPart` member for `injury.nut` (temporary injuries) which specifies which bodypart that injury belongs to. It defaults to -1 and is adjusted depending on the vanilla injury lists
- Add new `IsAlwaysShowingScoutingReport = false` flag for asset_manager. When `true` you will always see defender line-up, even during night, similar to the "Band of Poachers" origin
- Make `getSurroundedCount` function from `actor.nut` more moddable. The new `countsAsSurrounding` function from `actor.nut` controls, what counts as surrounding (ignoring distance). The new `__calculateSurroundedCount` returns the actual number of surrounding enemies, without any clamping or `StartSurroundCountAt`
- Add new `TerrainTypeVisionMult = [1.0, ...]` array for asset_manager. This can be adjusted similar to the existing `TerrainTypeSpeedMult` array to change vision depending on tile type
- Add new `::Const.World.Assets.TryoutCostPct` value for controlling how much of the hire cost is translated into becoming the try out cost
- Add two new events `onReallyBeforeSkillExecuted` and `onReallyAfterSkillExecuted` for `skill.nut` which guarantee to only trigger when a skill is actually onUsed
- Add two new events `onBeforeShieldDamageReceived` and `onAfterShieldDamageReceived` for `skill.nut`
- Add new `getQueryTargetMultAsUser` and `getQueryTargetMultAsTarget` ai related getter for `skill.nut`
- Add new `isHybridWeapon` helper function for `weapon.nut`
- Parties that are spawned without a banner will be assigned the banner of the faction who owns their faction (mostly relevant for civilian factions)
- Add new `LastSpawnedParty` member for `faction.nut` which always contains the last party spawned by that faction
- Add new `HD_getOwner` function for factions, which returns the owner of this factions first settlement
- Add new `::Hardened.TileReservation` with `function isReserved( _tileID )` which can be used to check whether a targeted tile is about to be filled with an entity from a vanilla `teleport` call
- Add new `IsHidingIconMini` flag for skills (`false` by default), that can be used by modder to force-hide the mini icon
- Add new `onSpawned` event for skills that can be used in place of `onCombatStarted` to more consistently configure entities/skills even if they spawn mid battle
- Add new `isActiveEntity` function for `actor.nut`, which is a more accurate version of MSU's `::Tactical.TurnSequenceBar.isActiveEntity`, as it also returns `true` during the start of that actors turn
- Add new `::Hardened.getFunctionCaller` global function which returns the name of the caller of the function you were in when you called getFunctionCaller
- Add new `::Hardened.mockFunction` global function allowing you to mod vanilla functions in a precise way
- Supplies (Money, Tools, Medicine, Ammunition) are now droppable
- Add new `isNamed` function for `item.nut`
- `IsUsable` in `skill.nut` is now a softreset property. So you can turn it off during `onUpdate` without needing to worry about turning it on again
- Add new `MaximumRumors` member in `tavern_building.nut`, which can be used to change the maximum amount of rumors every cycle
- Add new `isLootAssignedToPlayer(_killer)` function in `actor.nut`, which can be used during custom implementations or adjustments of `getLootForTile` function
- The existing vanilla function `getRumorPrice()` from `tavern_building` is now fully supported and used everywhere
- Add new `HD_IgnoreForCrowded = false` flag for skills. When true, then `Crowded` is never active for them
- Add `MinResurrectDelay` and `MaxResurrectDelay` for zombies
- Add `ResurrectionChance`, `MinResurrectDelay` and `MaxResurrectDelay` for humans
- `getActionPointCost` no longer returns negative values. Instead it returns 0 in those cases
- Print debugLog when entities resume their turn
- Add new `HD_LastsForTurns = null` member for `skill.nut` that can be assigned a number to give effects a turn-based duration
- Add new `HD_LastsForRounds = null` member for `skill.nut` that can be assigned a number to give effects a round-based duration
- Add new `HD_scheduleResurrection(_rounds, _corpse)` for `tactical_entity_manager`, which can be used to schedule a resurrection and spawn a corresponding purpose particle effect on the corpse
- Add `HD_getShelfLifeMult()` function for `food_item.nut` which returns the price multiplier derived from this items shelf life
- Add `HD_MaxAmount = 25` member for `food_item.nut` which defines the maximum amount of stacks this item can have. It is currently only supported within `randomizeAmount` and `getValue` from the same class
- The amount of shield paint used by the player is now counted in the statistics flag `PaintUsedOnShields`
- The amount of helmet paint used by the player is now counted in the statistics flag `PaintUsedOnHelmets`
- The amount of Injuries Treated with Bandages is now counted under the statistics flag `InjuriesTreatedWithBandage`
- The amount of armor attachments used by the player is now counted in the statistics flag `ArmorAttachementsApplie`
- Weapons, Body Armor and Helmet `Condition` is now always set to `ConditionMax` at the end of the `create` function
- Add new `HD_RecoveredHitpointPct = 0.15` member for `unhold_racial` allowing you to set a variable pct of hitpoints recovered per turn
- NPCs now have 2 bag slots by default (down from 4)
- Add `HD_getBrush` function for `item.nut` which returns the brushname representing that item currently. Or `null`, if the item is not represented by a brush
- Add `::Hardened.util.intToHex(_unsigned)`, which returns a hexstring representation of the passed number
- Add `onBeforeStart(_screen)` function for `contract.nut` which is called directly before the `start()` function of any of its screen is called
- Add `::Hardened.util.findTileToKnockBackTo(_userTile, _targetTile, _knockBackDistance = 1)`, which is a centralized implementation of the knock back logic that also allows to knock someone back multiple times
- Add `findTileToKnockBackTo(userTile, _targetTile)` to `skill.nut` which points towards `::Hardened.util.findTileToKnockBackTo`. This already exists for certain vanilla skills. Now every skill has access to that implemented function
- Add `::Hardened.util.isOnSameAxis(_startTile, _targetTile)`, which returns `true`, if both tiles are on the same hexagonal axis
- Add `actor::getParty()` which returns a reference to the world party that this entitiy belongs to, or `null`, if no world party could be found
- Add `HD_KnockBackDistance` = 1` for `skill.nut`, which determines how many tiles they would knock a target back
- All corpses now have a new `HD_FatalityType` member, which contains the fatalityType that this corpse was created with
- `::Const.Combat.WeaponSpecFatigueMult` is now always `1.0`
- The large quiver variants now use the following new unique ids: `ammo.powder_large`, `ammo.arrows_large` and `ammo.bolts_large`
- `getQueryTargetValueMult` is now also called on the score for non-Attacks, but only after their target is already chosen
- Add `HD_CanSpawnParties = true` for `location.nut`, which causes locations to be ignored for spawning regular roaming parties
- Add `HD_MinPlayerDistanceForSpawn = 0` for `location.nut`, which prevents hostile locations from spawning regular roaming parties if the player is within this many tiles of them
- Add various new helper functions for ranged ammo-using weapons to `weapon.nut`. See `ranged_weapon_hooks.nut` for the details
- Add `HD_RequiredAmmoType = ::Const.Items.AmmoType.None` for `weapon.nut` which determines, which type of ammo a weapon uses
- Add `HD_StartsBattleLoaded = false` for `weapon.nut` which determines, whether this weapon will be reloaded for free at the start of each battle (only works if the correct ammo is equipped)
- Add new `HD_IsSortedBeforeMainhand = false` member for `skill.nut`. If `true`, then active skills will be sorted in front of mainhand skills
- Rewrite the `onExecute` of `build_unique_locations_action` with a moddable `DistanceToOthers` as well as `minY` and `maxY` values.
- Force Trigger a skill_container::update() whenever any actor waits or ends their turn after all their other skill turn-end events have happened
- Add ::Hardened.Global.getWorldContractMult() which returns a multiplier representing the quality (risk + reward) of contracts you receive
	- Add `::Hardened.Const.ContractScalingPerReputation = 0.0005` which defines how much harder/more lucrative contracts become for each of your Renown points
	- Add `::Hardened.Const.ContractScalingMax = 10.00` which defines the maximum possible contract quality multiplier
- Add ::Hardened.Global.getWorldDifficultyMult() which returns a multiplier representing how difficult the world has become
	- Add `::Hardened.Const.WorldScalingPerDay = 0.01` which defines how much harder any passed day will make the that difficulty
	- Add `::Hardened.Const.WorldScalingMax = 4.00` which defines the maximum possible difficulty multiplier

### New Character Properties

- `CanExertZoneOfControl` (`true` by default) can be set to `false` to force an entity to no longer exert zone of control
- `HeadshotReceivedChance` is a modifier for the incoming headshot chance
- `HeadshotReceivedChanceMult` is a multiplier for the incoming headshot chance
- `ReachAdvantageMult` is a multiplier for melee skill during reach advantage
- `ReachAdvantageBonus` is a flat bonus for melee skill during reach advantage
- `ShieldDamageMult = 1.0` multiplies shield damage dealt via active skills
- `ShieldDamageReceivedMult = 1.0` multiplies incoming shield damage up to a minimum of 1
- `WeightStaminaMult` is an array of multipliers, mirroring `::Const.ItemSlotSpaces`, which control how much the Weight of each Itemslot affects this characters Stamina
- `WeightInitiativeMult` is an array of multipliers, mirroring `::Const.ItemSlotSpaces`, which control how much the Weight of each Itemslot affects this characters Initiative
- `HitpointRecoveryMult` multiplies to anything that would add a flat amount of hitpoints to the character
- `ShowFrenzyEyes = false` displays red eyes on human-like characters
- `BagSlots = 2`, can be changed by skills to add or remove bag slots in a compatible way. Existing sources of extra bag slots are changed accordingly

# Requirements

- Reforged 0.9.4 or newer

# Known Issues:

- Map Seeds for Vanilla or Reforged are unlikely to work the same under Hardened
- Injuries now heal at the start of the day and wages are paid at the start of the day; instead of during midday
- Hitchances of Lunge-Like attacks can be inaccurate as the act of moving next to your target can enable/disable various effects
- Oathtaker on existing saves (outside of the Oathtaker Origin), which gained an Oath while playing regular Reforged are stuck with that oath after adding Hardened
- Stunning with a Lute no longer grants the Lute Achievement
- Brigand Killer spawning as "Disguised Bandits" in that contract twist, blow the cover when looking at their tooltip
- The first time you open a combat dialog each session: the list of enemies will be very briefly be rendered very small

# Compatibility

## General

- Is safe to remove from- and add to any savegame
- Removing or adding this mod will not update existing perk trees.
	- Only after some days you will encounter brothers with the changed perk trees
	- Perk Groups may not be identified correctly on old brothers after adding or removing this mod. This is just visual
- New perks introduced by this mod are refunded and removed from your perk tree, when you remove Hardened mod and re-learned when you add Hardened back in (if you have the available perk points)

## With other Mods

- **Elite Few**: Hardlock, when trying to negotiate for better pay in contracts

# License

This mod is licensed under the **Zero-Money License**, which is a custom license based on the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International (CC BY-NC-SA 4.0) License with additional restrictions, see LICENSE.txt.

## Key Differences from CC BY-NC-SA 4.0:

- **No Donations:** Explicitly prohibits soliciting or accepting any form of financial contributions related to the mod.




