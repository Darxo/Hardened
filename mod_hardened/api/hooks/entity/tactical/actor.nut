::Hardened.HooksMod.hook("scripts/entity/tactical/actor", function(q) {
	// Public
	q.m.GrantsXPOnDeath <- true;	// After initialisation this should ideally only ever be set in one direction (to false)
	q.m.HD_StaminaMin <- 15;	// This actor can never have less than this amount of Stamina

	q.m.ChanceForNoChest <- 0;		// Value between 1 and 100 determining the chance for this actor to get no Body Armor assigned from ChestWeightedContainer
	q.m.ChestWeightedContainer <- null;		// If defined, the Body Armor worn by this actor will by assigned by this weighted container
	q.m.ChestConditionRoll <- null;		// If defined, the Body Armor worn, will get its condition pct set by this weighted container
	q.m.ChanceForNoHelmet <- 0;		// Value between 1 and 100 determining the chance for this actor to get no Helmet assigned from ChestWeightedContainer
	q.m.HelmetWeightedContainer <- null;	// If defined, the Helmet worn by this actor will by assigned by this weighted container
	q.m.HelmetConditionRoll <- null;		// If defined, the Helmet worn, will get its condition pct set by this weighted container
	q.m.ChanceForNoWeapon <- 0;		// Value between 1 and 100 determining the chance for this actor to get no Weapon assigned from WeaponWeightContainer
	q.m.WeaponWeightContainer <- null;		// If defined, the Weapon worn by this actor will by assigned by this weighted container
	q.m.ChanceForNoOffhand <- 0;		// Value between 1 and 100 determining the chance for this actor to get no Offhand assigned from OffhandWeightContainer
	q.m.OffhandWeightContainer <- null;		// If defined, the Offhand worn by this actor will by assigned by this weighted container

	// Private
	q.m.HD_recoveredHitpointsOverflow <- 0.0;	// float between 0.0 and 1.0. Is not deserialized, meaning that we lose a tiny bit hitpoint recovery when saving/loading often
	q.m.HD_ChanceToBeHit <- null;	// Contains an unsigned integer with the % chance that we will hit this entity when we are previewing a skill; null, if no hitchance should be displayed
	q.m.HD_WasInit <- false;	// Is set to true after onInit ran and can be used to prevent certain code execution from happening too early

	q.getTooltip = @(__original) { function getTooltip( _targetedWithSkill = null )
	{
		local ret = __original(_targetedWithSkill);

		local activeEntity = ::Tactical.TurnSequenceBar.getActiveEntity();
		if (::MSU.isKindOf(_targetedWithSkill, "skill"))
		{
			_targetedWithSkill.getContainer().HD_onGetTargetingTooltipAsUser(_targetedWithSkill, this, ret);
			this.getSkills().HD_onGetTargetingTooltipAsTarget(_targetedWithSkill, activeEntity, ret);
		}

		return ret;
	}}.getTooltip;

	q.checkMorale = @(__original) function( _change, _difficulty, _type = ::Const.MoraleCheckType.Default, _showIconBeforeMoraleIcon = "", _noNewLine = false )
	{
		local oldMoraleState = this.getMoraleState();
		local ret = __original(_change, _difficulty, _type, _showIconBeforeMoraleIcon, _noNewLine);
		if (oldMoraleState != ::Const.MoraleState.Fleeing && this.getMoraleState() == ::Const.MoraleState.Fleeing)
		{
			this.HD_onStartFleeing();
		}

		return ret;
	}

	// Overwrite, because we re-implement the Reforged logic
	q.getSurroundedCount = @() function()
	{
		local tile = this.getTile();
		local count = -1;	// In Vanilla, the surrounded count always starts at -1, as in: we ignore the first adjacent enemy

		count += this.__calculateSurroundedCount();
		count -= this.getCurrentProperties().StartSurroundCountAt;

		return ::Math.max(0, count);
	}

	q.isTurnDone = @(__original) function()
	{
		if (this.getCurrentProperties().IsStunned) return true;		// Stun no longer sets the Action Points to 0 so we now need to adjust this function to always return true for stunned characters
		return __original();
	}

	q.onMovementFinish = @(__original) function ( _tile )
	{
		this.getSkills().update();	// This will allow skills to influence the vision of this entity, before updateVisibility with the destination tile is called
		__original(_tile);
		this.__possiblyChangedTileSituation();
	}

	q.onMovementFinish = @(__original) function ( _tile )
	{
		if (!::Tactical.State.m.HD_IsUsingHexagonLayout)
		{
			return __original(_tile);
		}

		// We prevent the hard-coded vanilla morale loss when entering supposed flee tiles at the border, so that we can re-implement them more moddable
		local mockObject = ::Hardened.mockFunction(this, "checkMorale", function( _change, _difficulty, _type = ::Const.MoraleCheckType.Default, _showIconBeforeMoraleIcon = "", _noNewLine = false ) {
			if (_difficulty == -1000)
			{
				return { done = true, value = false };
			}
		});

		__original(_tile);

		mockObject.cleanup();

		if (this.getMoraleState() > ::Const.MoraleState.Breaking && ::Hardened.Tactical.MapInfo.isFleeTile(_tile))
		{
			local change = this.getMoraleState() - ::Const.MoraleState.Breaking;
			this.checkMorale(-change, -1000);
		}
	}

	q.hasZoneOfControl = @(__original) function()
	{
		return __original() && this.getCurrentProperties().CanExertZoneOfControl;
	}

	q.makeMiniboss = @(__original) function()
	{
		this.getSprite("miniboss").setBrush("bust_miniboss");	// Feat: we assign generic bust_miniboss here. That way we can save one line in every miniboss implementation
		return __original();
	}

	q.onInit = @(__original) function()
	{
		__original();

		this.getSkills().add(::new("scripts/skills/special/hd_bag_item_manager"));
	}

	q.onTurnEnd = @(__original) function()
	{
		__original();
		this.m.IsTurnStarted = true;
		// Vanilla sets this to false here, which is misleading and annyoing for modder and effect implementations
		// Someone who ended their turn still has had their turn started this round
		// Vanilla already resets this at the start of each round to false
	}

	q.setHitpoints = @(__original) function( _newHitpoints )
	{
		// We redirect any positive changes to the hitpoints to use recoverHitpoints and therefor be affected by the new 'HitpointRecoveryMult' property
		if (_newHitpoints > this.getHitpoints())
		{
			if (this.getHitpoints() < 0)
			{
				// Negative hitpoints will happen during a "Nine Lives" trigger; therefor we must first set the Hitpoints to 0, before we recover actual hitpoints
				__original(0);
			}
			local currentHitpoints = ::Math.max(0, this.getHitpoints());
			this.__recoverHitpointsSwitcheroo(_newHitpoints - currentHitpoints);
		}
		else
		{
			__original(_newHitpoints);
		}
	}

	q.setMoraleState = @(__original) function( _newState )
	{
		local oldMoraleState = this.getMoraleState();
		__original(_newState);
		if (oldMoraleState != ::Const.MoraleState.Fleeing && this.getMoraleState() == ::Const.MoraleState.Fleeing)
		{
			this.HD_onStartFleeing();
		}
	}

// New Getter
	// Return the Party instance, that this entity belongs to
	// @return world_party instance, if this entity belongs to one
	// @return null if this entity does not belong to a world party or that party became null for whatever reason
	q.getParty <- function()
	{
		local worldTroop = this.getWorldTroop();
		if (::MSU.isNull(worldTroop)) return null;
		if (!("Party" in worldTroop)) return null;
		if (::MSU.isNull(worldTroop.Party)) return null;

		return worldTroop.Party;
	}

	// Return the Stamina of this character utilizing the new Hardened formula
	// @return Stamina (Maximum Fatigue) of this character
	q.getStamina <- function()
	{
		local stamina = this.getCurrentProperties().getStamina();
		stamina += this.getStaminaModifierFromWeight();	// Stamina modifiers from weight are now applied AFTER the StaminaMult from effects (injuries, perks) is applied
		// New: We now introduce a minimum Stamina value. At worst a character should still be able to throw a fist or move one tile
		// We need to return a float value, because vanilla does not check against division by 0 in their getFatigueScoreMult function. The only way it doesnt crash is if the 0 is a float value
		return ::Math.maxf(stamina, this.m.HD_StaminaMin);
	}

	// Calculate the total Stamina Modifier from the Weight of all equipped gear
	q.getStaminaModifierFromWeight <- function()
	{
		local staminaModifier = 0;
		foreach (index, _ in ::Const.ItemSlotSpaces) // index corresponds to a valid slot in ::Const.ItemSlot
		{
			local mult = this.m.CurrentProperties.WeightStaminaMult[index];
			foreach (item in this.getItems().getAllItemsAtSlot(index))
			{
				staminaModifier -= item.getWeight() * mult;
			}
		}
		return ::Math.round(staminaModifier);
	}

	// Calculate the total Initiative Modifier from the Weight of all equipped gear
	q.getInitiativeModifierFromWeight <- function()
	{
		local initiativeModifier = 0;
		foreach (itemSlot, _ in ::Const.ItemSlotSpaces)
		{
			local mult = this.m.CurrentProperties.WeightInitiativeMult[itemSlot];
			foreach (item in this.getItems().getAllItemsAtSlot(itemSlot))
			{
				initiativeModifier -= item.getWeight() * mult;
			}
		}
		return ::Math.round(initiativeModifier);
	}

	q.HD_getInitiativeModifierFromFatigue <- function()
	{
		return -1.0 * this.getFatigue() * this.getCurrentProperties().FatigueToInitiativeRate;
	}

	/// Utility function similar to the MSU function ::Tactical.TurnSequenceBar.isActiveEntity except that it first checks whether we are even in combat
	/// @return true if it is currently this entities turn
	/// @return false otherwise
	q.isActiveEntity <- function()
	{
		if (!::Tactical.isActive()) return false;

		// This is a similar implementation to what MSU does, except that we ignore IsLocked, by accessing the active entity directly
		// MSUs implementation has the issue, that it returns false during the start of the active entities turn,
		//	causing buffs, which rely on it being the active entity, to not apply immediately
		if (::Tactical.TurnSequenceBar.m.CurrentEntities.len() == 0) return false;

		return (this.getID() == ::Tactical.TurnSequenceBar.m.CurrentEntities[0].getID());
	}

	/// Determine, whether this actor is currently "engaged in melee" or "in an enemies Zone of Control"
	/// This is very similar to MSU's actor::isEngagedInMelee, except that we also check for the smoke effect
	q.HD_isEngagedInMelee <- function()
	{
		if (!this.isPlacedOnMap()) return false;

		if (!this.getTile().hasZoneOfControlOtherThan(this.getAlliedFactions()))
		{
			return false;
		}

		if (this.getTile().Properties.Effect != null && this.getTile().Properties.Effect.Type == "smoke")
		{
			return false;
		}

		return true;
	}

	q.setPreviewSkillID = @(__original) function( _skillId )
	{
		__original(_skillId);

		// Feat: whenever the player previews a skill, we calculate the chance to hit every targetable entity with it
		// When the player stops previewing, we reset the calculated hitchances from all entities
		this.HD_toggleHitchanceOverlay(_skillId);

		if (_skillId != "" && ::Settings.getGameplaySettings().AdjustCameraLevel && ::Hardened.Mod.ModSettings.getSetting("AutoCameraLevelSkillUse").getValue())
		{
			foreach (skill in this.getSkills().m.Skills)
			{
				if (skill.getID() != _skillId) continue;

				if (::Hardened.Camera.PreviousCameraLevel == null)
				{
					::Hardened.Camera.PreviousCameraLevel = ::Tactical.getCamera().Level;
				}

				::Tactical.getCamera().Level = ::Hardened.Camera.getBestLevelForTargeting(skill);
				break;
			}
		}
	}

// New functions
	/// Check how each skill on this actor influences _propertyName, given various _customOptions, create tooltips about the breakdown and add them to _tooltip
	q.HD_addPropertyBreakdown <- function( _tooltip, _propertyName, _customOptions = {} )
	{
		local options = {
			BaseIcon = null,	// If not null, then we produce an extra base value for this property, using this stored icon
			IsMult = false,
			IsPct = false,
			IsActor = false,	// If true, then we look for _propertyName in the actor belonging to those properties
			IsFunc = false,		// If true, then _propertyName is a function and we call it without arguments
			Index = null,	// If not null, then _propertyName is an array
			Prefix = "",
			Suffix = "",		// If not null, then this text is put after the property value in the tooltip
			ID = 150,		// Starting ID for bullet points
		};
		::MSU.Table.merge(options, _customOptions);		// overwrite defaults with passed options

		local bulletPointID = options.ID;

		local propertySources = [];
		{	// Fetch Property Sources
			local current = this.getBaseProperties().getClone();

			this.getSkills().m.IsUpdating = true;
			for (local state = 1; state <= 3; ++state)
			{
				foreach (skill in this.getSkills().m.Skills)
				{
					local oldProperty;
					{
						// Switcheroo of CurrentProperties so that function calls, which work off of that, return the correct value
						local oldCurrentProperties = this.m.CurrentProperties;
						this.m.CurrentProperties = current;
						oldProperty = options.IsActor ? this[_propertyName] : current[_propertyName];
						if (options.Index != null) oldProperty = oldProperty[options.Index];
						if (options.IsFunc) oldProperty = oldProperty();
						this.m.CurrentProperties = oldCurrentProperties;
					}

					// Feat: properties that are marked to produce a single base-like value, will do so with the very first property that was ever fetched and then exit the function
					if (options.BaseIcon != null)
					{
						local propertyText = ::MSU.Text.colorizeValue(oldProperty, {AddSign = (options.Prefix != "Base: ")});
						if (options.IsMult) propertyText = ::MSU.Text.colorizeMultWithText(oldProperty);
						if (options.IsPct) propertyText = ::MSU.Text.colorizePct(oldProperty);
						propertyText = options.Prefix + propertyText + options.Suffix;

						// Hard-Coded nested tooltip support just for the Weight and Readiness keyword
						// Todo: find a better way to implement nested tooltips here
						propertyText = ::MSU.String.replace(propertyText, "Weight", ::Reforged.Mod.Tooltips.parseString("[$ $|Concept.Weight]"));
						propertyText = ::MSU.String.replace(propertyText, "Readiness", ::Reforged.Mod.Tooltips.parseString("[$ $|Concept.Readiness]"));

						_tooltip.push({
							id = ++bulletPointID,
							type = "text",
							icon = options.BaseIcon,
							text = propertyText,
						});
						return;
					}

					switch (state)
					{
						case 1:
							skill.onUpdate(current);
							break;
						case 2:
							skill.onAfterUpdate(current);
							break;
						case 3:
							skill.getContainer().onSkillsUpdated();		// Reforged Event, which might also introduce stat changes
							break;
					}

					local newProperty;
					{
						// Switcheroo of CurrentProperties so that function calls, which work off of that, return the correct value
						local oldCurrentProperties = this.m.CurrentProperties;
						this.m.CurrentProperties = current;
						newProperty = options.IsActor ? this[_propertyName] : current[_propertyName];
						if (options.Index != null) newProperty = newProperty[options.Index];
						if (options.IsFunc) newProperty = newProperty();
						this.m.CurrentProperties = oldCurrentProperties;
					}

					local propertyDifference =  newProperty - oldProperty;
					if (propertyDifference == 0) continue;

					if (options.IsMult) propertyDifference = newProperty / oldProperty;

					propertySources.push({
						Skill = skill,
						Difference = propertyDifference,
					});
				}
			}
			this.getSkills().m.IsUpdating = false;
		}
		if (propertySources.len() == 0) return;
		// Add tooltips for the changes
		foreach (entry in propertySources)
		{
			local nestedIcon = "";
			if (entry.Skill.getID() == "items.generic")	// For bonus gained from items, we save the item reference instead
			{
				nestedIcon = ::Reforged.NestedTooltips.getNestedItemImage(entry.Skill.getItem(), "entityId:" + this.getID());
			}
			else
			{
				nestedIcon = ::Reforged.NestedTooltips.getNestedSkillImage(entry.Skill, "entityId:" + this.getID());
			}

			local propertyText = ::MSU.Text.colorizeValue(entry.Difference, {AddSign = true});
			if (options.IsMult) propertyText = ::MSU.Text.colorizeMultWithText(entry.Difference);
			if (options.IsPct) propertyText = ::MSU.Text.colorizePct(entry.Difference);

			_tooltip.push({
				id = bulletPointID++,
				type = "text",
				icon = ::Reforged.Mod.Tooltips.parseString(nestedIcon),
				text = options.Prefix + propertyText + options.Suffix,
			});
		}

		_tooltip.push({
			id = bulletPointID++,
			type = "text",
			text = "rf_divider",
		});
	}

	/*
	Try to recover up to _amount Action Points
	@param _printLog if true, print a combat log entry stating how many Action Points were recovered
	@param _canExceedMaximum if true, then the maximum Action Points can be exceeded.
		Note: This only makes sense if you also increase the maximum action points with that same skill, otherwise they can clamped again during the next onUpdate loop
	@return actual amount of ActionPoints recovered
	*/
	q.recoverActionPoints <- function( _amount, _printLog = true, _canExceedMaximum = false )
	{
		if (_amount <= 0) return 0;

		local oldActionPoints = this.getActionPoints();

		if (_canExceedMaximum)
		{
			this.setActionPoints(this.getActionPoints() + _amount);
		}
		else
		{
			this.setActionPoints(::Math.min(this.getActionPointsMax(), this.getActionPoints() + _amount));
		}

		local recoveredActionPoints = this.getActionPoints() - oldActionPoints;
		if (recoveredActionPoints > 0 && this.isPlacedOnMap())
		{
			if (this.isPlayerControlled())
			{
				::Tactical.TurnSequenceBar.HD_protectTurnEnd();
			}

			if (this.getTile().IsVisibleForPlayer)
			{
				if (_printLog) ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this) + " recovers " + ::MSU.Text.colorPositive(recoveredActionPoints) + " Action Points");
			}
		}

		return recoveredActionPoints;
	}

	/// Try to recover up to _amount Fatigue
	/// @param _amount unsigned value of fatigue that will then be subtracted from the current fatigue value
	/// @param _printLog if true, print a combat log entry stating how much Fatigue was recovered
	/// @return actual amount of Fatigue recovered
	q.HD_recoverFatigue <- function( _amount, _printLog = true )
	{
		if (_amount <= 0) return 0;

		local oldFatigue = this.getFatigue();

		this.setFatigue(::Math.clamp(this.getFatigue() - _amount, 0, this.getFatigueMax()));

		local recoveredFatigue = oldFatigue - this.getFatigue();
		if (recoveredFatigue > 0 && this.isPlacedOnMap())
		{
			if (this.getTile().IsVisibleForPlayer)
			{
				if (_printLog) ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this) + " recovers " + ::MSU.Text.colorPositive(recoveredFatigue) + " Fatigue");
			}
		}

		return recoveredFatigue;
	}

	/// Try to build up fatigue on this actor
	/// Will apply FatigueEffectMult of the target but ignore FatigueReceivedPerHitMult and FatigueLossOnAnyAttackMult
	/// @param _amount unsigned value of fatigue that will then be added to the current fatigue value
	/// @param _printLog if true, print a combat log entry stating how much Fatigue was recovered
	/// @return actual amount of Fatigue built up
	q.HD_inflictFatigue <- function( _amount, _printLog = true )
	{
		if (_amount <= 0) return 0;

		local oldFatigue = this.getFatigue();

		local properties = this.getCurrentProperties();
		_amount *= properties.FatigueEffectMult;

		this.setFatigue(::Math.clamp(this.getFatigue() + _amount, 0, this.getFatigueMax()));

		local inflictedFatigue = this.getFatigue() - oldFatigue;
		if (inflictedFatigue > 0 && this.isPlacedOnMap())
		{
			if (this.getTile().IsVisibleForPlayer)
			{
				if (_printLog) ::Tactical.EventLog.log(::Const.UI.getColorizedEntityName(this) + " builds up " + ::MSU.Text.colorNegative(inflictedFatigue) + " Fatigue");
			}
		}

		return inflictedFatigue;
	}

	// Get the usable fatigue, that this brother has, for using skills and such
	q.HD_getUsableFatigue <- function()
	{
		return this.getFatigueMax() - this.getFatigue();
	}

	// Try to adjust the current fatigue of this brother so that he has _usableFatigue usable fatigue
	q.HD_setUsableFatigue <- function( _usableFatigue )
	{
		this.setFatigue(this.getFatigueMax() - _usableFatigue);
	}

	q.HD_getChanceToBeHit <- function()
	{
		return this.m.HD_ChanceToBeHit;
	}

	// Determine, whether this actor is currently unarmed. This is defined as them having
	// @return true, if this actor has currently no weapon "at hand" and must rely on their natural weapons (e.g. fists)
	//
	q.HD_isUnarmed <- function()
	{
		return this.getMainhandItem() == null || this.isDisarmed();
	}

	// Determine, whether this actor is currently bleeding
	q.HD_isBleeding <- function()
	{
		foreach (skill in this.getSkills().m.Skills)
		{
			if (skill.m.HD_IsBleed) return true;
		}

		return false;
	}

	// Determine, whether this actor is currently poisoned
	q.HD_isPoisoned <- function()
	{
		foreach (skill in this.getSkills().m.Skills)
		{
			if (skill.m.HD_IsPoison) return true;
		}

		return false;
	}

	// This is called whenever an actors Morale is changed to Fleeing, if they were not previously fleeing before
	// This only covers changes from the functions checkMorale or setMoraleState
	q.HD_onStartFleeing <- function()
	{
	}

	// Toggle the Hitchance Overlay on- or off, depending on whether _skillId is "" or an actual skillId
	q.HD_toggleHitchanceOverlay <- function( _skillId )
	{
		if (!::Hardened.Mod.ModSettings.getSetting("DisplayHitchanceOverlays").getValue()) return;

		::Hardened.Private.IsPreviewingAttackWithHitChance = false;
		if (_skillId == "")	// We stop previewing a skill
		{
			// We turn off the ChanceToBeHit of all actors on the battlefield
			foreach (actor in ::Tactical.Entities.getAllInstancesAsArray())
			{
				actor.m.HD_ChanceToBeHit = null;
			}
		}
		else
		{
			// Todo: make sub function?
			foreach (skill in this.getSkills().m.Skills)
			{
				if (skill.getID() != _skillId) continue;
				// We found the skill to be highlighted!

				if (!skill.isAttack()) return;	// Non-Attacks have no hitchance to display
				if (!skill.isUsingHitchance()) return;

				::Hardened.Private.IsPreviewingAttackWithHitChance = true;
				foreach (tile in skill.HD_getAllTargets())
				{
					if (!skill.isUsableOn(tile)) continue;

					if (tile.IsOccupiedByActor)
					{
						local target = tile.getEntity();
						target.m.HD_ChanceToBeHit = skill.getHitchance(target);
					}

					this.HD_showHitchanceTargetSelected(skill, tile);
				}

				break;
			}
		}

		::Tactical.State.m.TacticalScreen.getOrientationOverlayModule().HD_fullUpdateHitchanceOverlays();
	}

	// Call this.onTargetSelected, but intercept any overlay highlighting and instead assign all targets
	q.HD_showHitchanceTargetSelected <- function( _skill, _tile )
	{
		local mockObject = ::Hardened.mockFunction(::Tactical.getHighlighter(), "addOverlayIcon", function( _icon, _tile, _x, _y ) {
			if (_icon == ::Const.Tactical.Settings.AreaOfEffectIcon)
			{
				if (_tile.IsOccupiedByActor)
				{
					local target = _tile.getEntity();

					if (!target.isHiddenToPlayer())
					{
						target.m.HD_ChanceToBeHit = _skill.getHitchance(target);
					}
				}
				return { value = null };	// We don't want to call the original
			}
		});

		_skill.onTargetSelected(_tile);

		mockObject.cleanup();
	}

	// Recover hitpoints up to the maximum and return the amount of hitpoints that were recovered
	// _hitpoints are being scaled by the character property 'HitpointRecoveryMult'
	// @return amount of hitpoints recovered
	q.recoverHitpoints <- function( _hitpointsToRecover, _printLog = false )
	{
		if (_hitpointsToRecover <= 0.0) return 0;
		if (this.getHitpoints() == this.getHitpointsMax()) return 0;

		_hitpointsToRecover = _hitpointsToRecover * this.getCurrentProperties().HitpointRecoveryMult;
		_hitpointsToRecover += this.m.HD_recoveredHitpointsOverflow;

		local flooredRecoveredHitpoints = ::Math.floor(_hitpointsToRecover);
		this.m.HD_recoveredHitpointsOverflow = _hitpointsToRecover - flooredRecoveredHitpoints;

		// Never recover more hitpoints than the maximum hitpoints
		flooredRecoveredHitpoints = ::Math.min(flooredRecoveredHitpoints, this.getHitpointsMax() - this.getHitpoints());

		this.m.Hitpoints = this.getHitpoints() + flooredRecoveredHitpoints;

		if (_printLog && ::MSU.Utils.hasState("tactical_state") && flooredRecoveredHitpoints > 0 && this.isPlacedOnMap() && !this.isHiddenToPlayer())
		{
			::Tactical.EventLog.logEx(::Const.UI.getColorizedEntityName(this) + " recovers " + ::MSU.Text.colorPositive(flooredRecoveredHitpoints) + " Hitpoints");
		}

		this.onUpdateInjuryLayer();

		return flooredRecoveredHitpoints;
	}

	// Helper function for figuring out, whether an _entity counts as surrounding for us
	// This does not check for the distance between both entities, so that needs to be checked beforehand
	// @param _entity is the actor that is potentially surrounding us. That actor is expected to be placed on map
	// Important: _entity as well as ourselves must be placed on map. Otherwise this function will throw an error
	q.countsAsSurrounding <- function( _entity )
	{
		if (::Math.abs(this.getTile().Level - _entity.getTile().Level) > 1) return false;

		if (_entity.isAlliedWith(this)) return false;
		if (_entity.isNonCombatant()) return false;
		if (_entity.getCurrentProperties().IsStunned) return false;
		if (_entity.getMoraleState() == ::Const.MoraleState.Fleeing) return false;	// This condition is new, compared to vanilla
		if (_entity.isArmedWithRangedWeapon()) return false;

		return true;
	}

	// We are an NPC that is deemed to belong to a certain player-possible banner (most likely because we are a mercenary company too)
	// This function will find that bannerID by all means necessary and if it can't it will return -1
	// @return unsigned integer bannerID if a banner could be found
	// @return -1 if no banner was found
	q.findAppropriateBannerID <- function()
	{
		/*
		1. this is part of a world party, which uses a mercenary banner
			-> we use that merc banner
		2. this is hostile to the player and at least one of the hostile banners from this combat is a mercenary one
			-> we color our shield in a random hostile player banner from the combat properties
		3. this is part of a world party, which uses a non-mercenary banner
			-> we generate a random unused merc banner and add it to the combat properties
			- Then we return that color
		*/

		// First we check, if this actor belongs to a world party
		local party = this.getParty();
		if (party != null)	// We belong to a world party
		{
			local bannerID = party.getBannerID();
			if (bannerID != -1)		// If that world party has a usable banner
			{
				return bannerID;
			}
		}

		// Is there a mercenary banner present in the combat properties, that we can apply?
		local stratProps = ::Tactical.State.getStrategicProperties();
		if (stratProps != null)
		{
			local bannerPool = this.isAlliedWithPlayer() ? stratProps.AllyBanners : stratProps.EnemyBanners;
			foreach (banner in bannerPool)
			{
				if (banner == ::World.Assets.getBanner()) continue;	// The Banner used by the Player is reserved

				local stringIndex = banner.find("banner_");		// Only Player Banner start with this string
				try {	// Non-player banner used here will throw errors
					return banner.slice(stringIndex + 7).tointeger();	// +7 because "banner_" are 7 characters and we wanna point to the first character after this
				}
				catch (err) {}	// Do nothing
			}

			// We pick a random unused merc banner, add it to the combat properties and return it
			local unusedBanner = ::Hardened.util.findUnusedMercenaryBanner();
			bannerPool.push(unusedBanner);
			unusedBanner = ::MSU.String.replace(unusedBanner, "banner_", "");
			return unusedBanner.tointeger();
		}

		return -1;	// We didn't find a good candidate
	}

	// Try to paint each shield equipped to this actor in the colors of its appropriate banner
	// The banner is fetched via the new findAppropriateBannerID function by "all means necessary"
	q.paintShieldsInCompanyColors <- function()
	{
		foreach (offhandItem in this.getItems().getAllItemsAtSlot(::Const.ItemSlot.Offhand))
		{
			if (offhandItem.isItemType(::Const.Items.ItemType.Shield))
			{
				offhandItem.paintInCompanyColors(this.findAppropriateBannerID());
			}
		}
	}

// Private Functions
	// Helper function to calculate the amount of surrounding characters in a more moddable way
	q.__calculateSurroundedCount <- function()
	{
		if (!this.isPlacedOnMap()) return 0;

		local count = 0;

		// Copy of the Vanilla surround calculation
		foreach (nextTile in ::MSU.Tile.getNeighbors(this.getTile()))
		{
			if (nextTile.IsOccupiedByActor && this.countsAsSurrounding(nextTile.getEntity()))
			{
				++count;
			}
		}

		return count;
	}

	// only meant for converting instances of vanilla hitpoint recovery to utilize our new system
	q.__recoverHitpointsSwitcheroo <- function( _hitpointsToRecover )
	{
		if (!::MSU.Utils.hasState("tactical_state"))	// Outside of battle we can't generate combat logs so there are no logs we need to prevent from showing
		{
			this.recoverHitpoints(_hitpointsToRecover);
			return;
		}

		this.recoverHitpoints(_hitpointsToRecover, true);

		// We do a switcheroo on the log function from the combat log to prevent the very next attempt of Vanilla to produce their own combat log for hitpoints recovered
		// That is important because with the new HitpointRecoveryMult property that log can be wrong
		// Instead we print our or own correct combat log
		local combatLog = ::Tactical.State.m.TacticalScreen.m.TopbarEventLog;
		local oldLog = combatLog.log;
		combatLog.log = function( _text )
		{
			if (_text.find(" heals for " + _hitpointsToRecover + " points") != null)	// The format used by every vanilla hitpoint recovery log
			{
				// do nothing - The very next time, that Vanilla wants to print a combat log containing _hitpointsToRecover, we prevent that
			}
			else
			{
				oldLog(_text);
			}

			combatLog.log = oldLog;	// Revert the vanilla log function to what it was before
		}
	}

	// This actor has possibly changed the tile situation on the battlefield, by spawning in or moving, so we check who we need to update because of this fact
	q.__possiblyChangedTileSituation <- function()
	{
		foreach (actor in ::Tactical.Entities.getAllInstancesAsArray())
		{
			if (this.getID() == actor.getID()) continue;	// This update would be redundant so we skip it for performance reasons
			if (actor.getCurrentProperties().UpdateWhenTileOccupationChanges)
			{
				actor.getSkills().update();	// This will allow certain skills to react to the movement of other characters on the battlefield
			}
		}
	}
});

::Hardened.HooksMod.hookTree("scripts/entity/tactical/actor", function(q) {
	q.generateCorpse = @(__original) function( _tile, _fatalityType, _killer )
	{
		local ret = __original(_tile, _fatalityType, _killer);
		ret.HD_FatalityType = _fatalityType;
		return ret;
	}

	q.onInit = @(__original) function()
	{
		__original();

		// Feat: we fully fill Action Points and Hitpoints after everything has been initialized. That way we can save two lines in every NPC implementation
		if (!::MSU.isKindOf(this, "player"))	// The player gets these stat adjustments applied in a different way
		{
			local b = this.getBaseProperties();
			this.m.ActionPoints = b.ActionPoints;
			this.m.Hitpoints = b.Hitpoints;
			this.m.CurrentProperties = clone b;	// Feat: we initialize the CurrentProperties once. That way we can save one line in every NPC implementation
		}

		this.m.HD_WasInit = true;
	}

	// For Vanilla you'd hook onActorKilled on player.nut. But Reforged moved the exp calculation over into the onDeath of actor.nut
	// Reforged adds its XP at the start of onDeath via hookTree, so in order to still be earlier, we need to do the same
	q.onDeath = @(__original) function( _killer, _skill, _tile, _fatalityType )
	{
		local oldGlobalXPMult = ::Const.Combat.GlobalXPMult;
		if (!this.m.GrantsXPOnDeath) ::Const.Combat.GlobalXPMult = 0;

		__original(_killer, _skill, _tile, _fatalityType);

		::Const.Combat.GlobalXPMult = oldGlobalXPMult;
	}

	// Assign all regular Equipment that this character brings into battle BEFORE any other assign equipment logic runs
	//	That way custom-gear code can react to these basic assignments
	q.assignRandomEquipment = @(__original) function()
	{
		if (this.m.ChestWeightedContainer != null && this.getItems().hasEmptySlot(::Const.ItemSlot.Body))
		{
			if (::Math.rand(1, 100) > this.m.ChanceForNoChest)
			{
				local chest = ::new(this.m.ChestWeightedContainer.roll());
				if (this.m.ChestConditionRoll != null) chest.setArmor(::Math.round(chest.getArmorMax() * this.m.ChestConditionRoll.roll()));
				this.getItems().equip(chest);
			}
		}

		if (this.m.HelmetWeightedContainer != null && this.getItems().hasEmptySlot(::Const.ItemSlot.Head))
		{
			if (::Math.rand(1, 100) > this.m.ChanceForNoHelmet)
			{
				local helmet = ::new(this.m.HelmetWeightedContainer.roll());
				if (this.m.HelmetConditionRoll != null) helmet.setArmor(::Math.round(helmet.getArmorMax() * this.m.HelmetConditionRoll.roll()));
				this.getItems().equip(helmet);
			}
		}

		// We assume that the offhand is always empty if the mainhand is empty
		if (this.m.WeaponWeightContainer != null && this.getItems().hasEmptySlot(::Const.ItemSlot.Mainhand))
		{
			if (::Math.rand(1, 100) > this.m.ChanceForNoWeapon)
			{
				this.getItems().equip(::new(this.m.WeaponWeightContainer.roll()));
			}
		}

		if (this.m.OffhandWeightContainer != null && this.getItems().hasEmptySlot(::Const.ItemSlot.Offhand))
		{
			if (::Math.rand(1, 100) > this.m.ChanceForNoOffhand)
			{
				this.getItems().equip(::new(this.m.OffhandWeightContainer.roll()));
			}
		}

		__original();
	}

// Reforged Functions
	q.onSpawned = @(__original) function()
	{
		__original();
		this.__possiblyChangedTileSituation();
	}
});
