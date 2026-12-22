::Hardened.HooksMod.hook("scripts/states/world_state", function(q) {
	// Private
	q.m.HD_WaypointReference <- null;	// WeakReference to the waypoint, that displays our current destination
	q.m.HD_BrushRefresher <- null;		// Reference to the brush refresher dummy entity
	q.m.HD_NearbyLocations <- [];	// Array of "nearby" locations for the purpose of calculating, whether to show their names. They are updated once per hour
	q.m.HD_LocationTypesToDisplay <- 0;		// combined types of all locations, whose name and optionally numeral we wanna display when they are in range

	// Temp
	q.m.HD_IsGeneratingCombatProperties <- [];		// Indicator for locations, which other location might have already been fetched by getLocalCombatProperties

	q.startNewCampaign = @(__original) function()
	{
		// Feat: print seed of a new campaign in the log to potentially improve debugging
		::logInfo("Hardened: Starting new campaign with seed " + this.m.CampaignSettings.Seed);

		__original();

		this.m.HD_BrushRefresher = ::Hardened.Global.createBrushRefresher();
	}

	q.enterLocation = @(__original) function( _location )
	{
		// Feat: Turn location into a temporary enemey, if we ForceAttacking a "raidable" location while within engagement distance
		// Engaging raidable locations over longer distances is realized in onMouseInput()
		// Vanilla only allows attacking of hostile locations and will automatically open the combat dialog when we try to enter a hostile location
		local targetingAlliedRaidableLocation = _location.isAttackable() && _location.isLocationType(::Const.World.LocationType.AttachedLocation) && _location.isRaidable() && _location.isAlliedWithPlayer();
		if (this.m.IsForcingAttack && targetingAlliedRaidableLocation && ::World.Contracts.getActiveContract() == null)
		{
			local faction = ::World.FactionManager.getFaction(_location.getFaction());
			faction.setIsTemporaryEnemy(true);
		}

		return __original(_location);
	}

	q.startCombat = @(__original) { function startCombat( _pos )
	{
		local ret = __original(_pos);	// autosave(); happens in here
		if (!ret) return ret;

		// We need to call RootState.get to get access to ::Tactical.State, because at this point that global variable is not yet set
		local tacticalState = ::RootState.get("TacticalFromWorldState");

		local stratProps = tacticalState.getStrategicProperties();

		// Feat: Whenever you start any battle,
		//	you gain a relationship hit against any faction that you fight against with the reason "Attacked them"
		//	you gain a morale reputation hit, if you fight against temporary enemies
		local currentContract = ::World.Contracts.getActiveContract();
		foreach (party in stratProps.Parties)
		{
			local faction = ::World.FactionManager.getFaction(party.getFaction());
			if (faction == null) continue;	// The first three entries in the this.m.Factions array are always null
			if (currentContract != null && faction.getID() == currentContract.getFaction()) continue;	// Some contracts force you to fight against their own (deserter twist), we dont want those cases to cause non-scripted relation damage

			if (party.isLocation())
			{
				foreach (otherParty in stratProps.Parties)
				{
					if (party.isAlliedWith(otherParty)) continue;

					// Feat: add new relation penalty when fighting alongside allied locations
					faction.addPlayerRelation(::Const.World.Assets.HD_RelationLuredEnemiesToThem, "Has lured enemies to them");
					break;
				}
			}

			if (party.isAlliedWithPlayer())
			{
				if (party.isInCombat())
				{
					// Feat: add new relation bonus when joining allies in active battles
					faction.addPlayerRelation(::Const.World.Assets.HD_RelationCameToTheirHelp, "Has come to their help");
				}
			}
			else
			{
				faction.addPlayerRelation(::Const.World.Assets.HD_RelationAttackedThem, "Attacked them");
			}

			if (faction.isTemporaryEnemy())
			{
				// Similar to what vanilla subtracts, when you attack a party
				::World.Assets.addMoralReputation(::Const.World.Assets.HD_MoraleReputationAttackedThem);
			}
		}

		// We need to do this here, so that we get the accurate isInCombat states, before those are aborted
		::Hardened.Deployment.DeploymentManager.init(stratProps);

		// Vanilla Fix: Prevent world combat from being cancelled, before the autosave happens
		// Vanilla triggers the autosave() during startCombat, but after getLocalCombatProperties (where vanilla calls abortCombatWithParty)
		// We move the abortCombatWithParty call to the end of startCombat
		foreach (party in stratProps.Parties)
		{
			::World.Combat.abortCombatWithParty(party);
		}

		return ret;
	}}.startCombat;

	q.startScriptedCombat = @(__original) { function startScriptedCombat( _properties = null, _isPlayerInitiated = true, _isCombatantsVisible = true, _allowFormationPicking = true )
	{
		local combatProperties = this.m.CombatProperties;	// Vanilla sets them to null at the end of the second call, so we need to fetch this early

		local ret = __original(_properties, _isPlayerInitiated, _isCombatantsVisible, _allowFormationPicking);
		if (!ret) return ret;

		// Vanilla calls this function twice for every scripted combat. Once to trigger the combat dialog and then later to actually start the combat
		// We are only interested in the second call, when _properties is null
		if (_properties != null) return ret;

		::Hardened.Deployment.DeploymentManager.init(combatProperties);

		return ret;
	}}.startScriptedCombat;

	q.getLocalCombatProperties = @(__original) { function getLocalCombatProperties( _pos, _ignoreNoEnemies = false )
	{
		// Vanilla Fix: prevent getLocalCombatProperties filling up PartiesInCombat potentially too many times
		// Vanilla fills this array whenever anything calls getLocalCombatProperties but it only ever clears it when a combat finishes
		// That causes multiple calls to getLocalCombatProperties to fill it up a lot
		this.m.PartiesInCombat = [];
		// We point HD_IsGeneratingCombatProperties to the array of PartiesInCombat during this function call only
		this.m.HD_IsGeneratingCombatProperties = this.m.PartiesInCombat;

		// Vanilla Fix: Prevent world combat from being cancelled, before the autosave happens
		// Switcheroo, to prevent vanilla from cancelling auto-combat from nearby parties, while collecting the combat properties
		// This cancellation should not be happening inside this getter function. Instead we move it into the `startCombat` function
		// Currently getLocalCombatProperties happens before autosave. As a result, when you load this autosave, those nearby parties won't be in an autobattle anymore
		// This changes the engagement, should you decide to engage again. And if you decide to not engage, then those parties might choose to not fight anymore
		local oldAbortCombatWithParty = ::World.Combat.abortCombatWithParty;
		::World.Combat.get().abortCombatWithParty = function(_) {};

		local ret = __original(_pos, _ignoreNoEnemies);

		::World.Combat.get().abortCombatWithParty = oldAbortCombatWithParty;

		this.m.HD_IsGeneratingCombatProperties = [];
		return ret;
	}}.getLocalCombatProperties;

	q.updateCursorAndTooltip = @(__original) { function updateCursorAndTooltip()
	{
		if (this.m.IsForcingAttack)
		{
			local entities = ::World.getAllEntitiesAndOneLocationAtPos(::World.getCamera().screenToWorld(::Cursor.getX(), ::Cursor.getY()), 1.0)
			foreach (entity in entities)
			{
				if (entity.getID() == this.m.Player.getID()) continue;
				if (!entity.isDiscovered()) continue;
				if (!entity.isLocation()) continue;		// Vanilla already covers parties, so we only focus on allied locations, which vanilla never accounted for
				if (!entity.isAlliedWithPlayer()) continue;
				if (!entity.isAttackable()) continue;

				if (World.Contracts.getActiveContract() == null)
				{
					::Cursor.m.HD_CursorOverwrite = ::Const.UI.Cursor.Attack;
				}
				else
				{
					::Cursor.m.HD_CursorOverwrite = ::Const.UI.Cursor.Denied;
				}
				break;
			}
		}

		__original();

		::Cursor.m.HD_CursorOverwrite = null;
	}}.updateCursorAndTooltip;

	q.updateTopbarAssets = @(__original) function()		// In Vanilla this triggers once per hour
	{
		__original();

		// Every hour we delete the old NearbyLocation array and gather it again
		this.m.HD_NearbyLocations = [];

		local player = this.getPlayer();
		local interestedTypes = ::Const.World.LocationType.Lair | ::Const.World.LocationType.Unique | ::Const.World.LocationType.AttachedLocation;
		foreach (location in ::World.EntityManager.getLocations())
		{
			if (!location.isLocationType(interestedTypes)) continue;
			if (!location.isVisibleToEntity(player, player.getVisionRadius() + 500)) continue;	// We add a

			this.m.HD_NearbyLocations.push(::MSU.asWeakTableRef(location));
		}
	}

	q.saveCampaign = @(__original) function( _campaignFileName, _campaignLabel = null )
	{
		if (::Hardened.Debug.ActiveMocks.len() > 0)
		{
			::logWarning("Hardened: Saving while some mock are still active...");
			::Hardened.Debug.printActiveMocks();
		}

		if (!::MSU.isNull(this.m.HD_WaypointReference)) this.m.HD_WaypointReference.die();

		// Remove the brush refresher entity to remain compatible with Reforged as it serves no purpose in base Reforged
		if (!::MSU.isNull(this.m.HD_BrushRefresher)) this.m.HD_BrushRefresher.die();

		__original(_campaignFileName, _campaignLabel);

		this.m.HD_BrushRefresher = ::Hardened.Global.createBrushRefresher();
	}

	q.loadCampaign = @(__original) function( _campaignFileName )
	{
		__original(_campaignFileName);

		this.HD_safeUpdatePlayerVision();
		this.m.HD_BrushRefresher = ::Hardened.Global.createBrushRefresher();

		// Feat: play new-round sfx whenever the loading of a campaign finishes
		::Sound.play(::MSU.Array.rand(::Const.Sound.NewRound));
	}

	q.onCombatFinished = @(__original) function()
	{
		// We prevent restoreEquipment from happening during onCombatFinished, because by then, none of the ground items have been looted yet
		// So our improved restoreEquipment function would not yet be able to restore all equipment to their previous places correctly
		local oldRestoreEquipment = ::Settings.getGameplaySettings().RestoreEquipment;
		::Settings.getGameplaySettings().RestoreEquipment = false;
		__original();
		::Settings.getGameplaySettings().RestoreEquipment = oldRestoreEquipment;
	}

	q.onInit = @(__original) function()
	{
		__original();
		this.m.HD_LocationTypesToDisplay = 0;
		if (::Hardened.Mod.ModSettings.getSetting("DisplayCampLocationsNames").getValue()) this.m.HD_LocationTypesToDisplay += ::Const.World.LocationType.Lair;
		if (::Hardened.Mod.ModSettings.getSetting("DisplayUniqueLocationsNames").getValue()) this.m.HD_LocationTypesToDisplay += ::Const.World.LocationType.Unique;
		if (::Hardened.Mod.ModSettings.getSetting("DisplayAttachedLocationNames").getValue()) this.m.HD_LocationTypesToDisplay += ::Const.World.LocationType.AttachedLocation;
	}

	q.onMouseInput = @(__original) function( _mouse )
	{
		if (this.isInLoadingScreen()) return __original(_mouse);

		if (_mouse.getID() == 6) ::Cursor.setPosition(_mouse.getX(), _mouse.getY());

		if (this.m.MenuStack.hasBacksteps()) return __original(_mouse);

		if (_mouse.getID() == 7)
		{
			local mouseWheelZoomMultiplier = ::Hardened.Mod.ModSettings.getSetting("WorldMouseWheelZoomMultiplier").getValue();
			if (_mouse.getState() == 3)	// Zoom Out
			{
				::World.getCamera().zoomBy(-1.0 * mouseWheelZoomMultiplier);
				return true;
			}
			else if (_mouse.getState() == 4)	// Zoom In
			{
				::World.getCamera().zoomBy(mouseWheelZoomMultiplier);
				return true;
			}
		}

		local oldAutoEnterLocation = this.m.AutoEnterLocation;

		local ret = __original(_mouse);

		if (this.m.IsForcingAttack && !::MSU.isNull(this.m.AutoEnterLocation) && !::MSU.isEqual(oldAutoEnterLocation, this.m.AutoEnterLocation))
		{
			local targetingAlliedRaidableLocation = this.m.AutoEnterLocation.isAttackable() && this.m.AutoEnterLocation.isLocationType(::Const.World.LocationType.AttachedLocation) && this.m.AutoEnterLocation.isRaidable() && this.m.AutoEnterLocation.isAlliedWithPlayer();

			if (targetingAlliedRaidableLocation)
			{
				// this.m.AutoAttack does not check for isParty, so we can re-use that vanilla framework to trigger a raid on an allied location from afar
				this.m.AutoAttack = ::MSU.asWeakTableRef(this.m.AutoEnterLocation);
				this.m.AutoEnterLocation = null;
			}
		}

		return ret;
	}

	q.onUpdate = @(__original) function()
	{
		__original();
		this.updateWaypoint();

		if (!this.isPaused())
		{
			this.updateLocationNames();
		}
	}

	// This Switcheroo Hook is tricky because Locations will spawn their entire defender lineup during this function if they haven't before.
	// And that will cause potentially cause several random Math.minf and Math.max calls
	// But that is ok, because what we are doing is very harmless to those calls. We only change the content of EngageEnemyNumbers and restore it afterwards
	q.showCombatDialog = @(__original) function( _isPlayerInitiated = true, _isCombatantsVisible = true, _allowFormationPicking = true, _properties = null, _pos = null )
	{
		local oldEngageEnemyNumbers = clone ::Const.Strings.EngageEnemyNumbers;

		// We must retrieve the original enemy troop amount, that we want to display the amount for
		// The only time that number is ever passed outside of 'getTroopComposition' is, when it's divided by 14 and passed to minf. So that's where we fetch it from
		// We decide that this is also the place, where we change, which string is shown to the player for this enemy amount, by changing the values of every single EngageEnemyNumbers entry to that
		local mockObjectMinf = ::Hardened.mockFunction(::Math, "minf", function( _first, _second ) {
			if (_first == 1.0 && _second > 0)
			{
				local originalEnemyNumber = ::Math.round(_second * 14.0);	// the 14.0 is hard-coded and needs to be adjusted if vanilla changes it
				local newText = ::Hardened.Numerals.getNumeralString(originalEnemyNumber, false);
				foreach (index, entry in ::Const.Strings.EngageEnemyNumbers)
				{
					::Const.Strings.EngageEnemyNumbers[index] = newText;
				}
			}
		});

		local ret = __original(_isPlayerInitiated, _isCombatantsVisible, _allowFormationPicking, _properties, _pos);

		local oldEngageEnemyNumbers = ::Const.Strings.EngageEnemyNumbers = oldEngageEnemyNumbers;
		mockObjectMinf.cleanup();

		return ret;
	}

	// Cheese Fix: Prevent Perma-Stunning World Parties
	q.stunPartiesNearPlayer = @(__original) function( _isMinor = false )
	{
		if (::Hardened.getFunctionCaller(1) == "combat_dialog_module_onCancelPressed")	// 0 = "pop"
		{
			return;	// Cancelling the combat menu no longer stuns nearby parties
		}

		__original(_isMinor);
	}

	q.onSerialize = @(__original) function( _out )
	{
		::World.EntityManager.m.HD_BountyHunterManager.onSerialize();

		__original(_out);
	}

// New Functions
	// Update the vision of the player party so every nearby entity that it can see, are shown
	// We make sure that during this update tick, none of those entities will move
	q.HD_safeUpdatePlayerVision <- function()
	{
		// We need to call a world update once, so that the day time is set correctly. Otherwise the player would have no vision penalty for this first frame during night
		::World.update();	// Function from the .exe, so implementation is unknown

		// Force Update all parties on near the player once so that their VisibilityMult correctly reflects things like Terrain or Invisibility (Alps)
		this.getPlayer().setAttackable(false);	// We don't want to immediately get attacked during the loading screen. Todo: though eventually we want that to be a possability to retain the engagement state after loading
		foreach (worldParty in ::World.getAllEntitiesAtPos(this.getPlayer().getPos(), 2000))
		{
			if (!::MSU.isKindOf(worldParty, "party")) continue;

			// Switcheroo of the stun timer so that previously stunned world entities remain stunned
			local oldStun = worldParty.m.StunTime;
			worldParty.stun(1);	// We briefly stun all surrounding characters so that they don't move during that one onUpdate call
			worldParty.onUpdate();
			worldParty.updatePlayerRelation();
			worldParty.m.StunTime = oldStun;
		}
		this.getPlayer().setAttackable(true);

		// These two lines in combination will force reveal all enemies that the player should be able to see. They fix the bug where you don't see enemies when loading a game
		::World.setPlayerPos(this.getPlayer().getPos());
		::World.setPlayerVisionRadius(this.getPlayer().getVisionRadius());

		// We update nearby location names once after loading a game, after the player vision has been correctly adjusted including day/night time
		this.updateLocationNames();
	}

	q.updateLocationNames <- function()
	{
		local player = this.getPlayer();
		foreach (nearbyLocation in this.m.HD_NearbyLocations)
		{
			if (::MSU.isNull(nearbyLocation)) continue;	// Locations destroyed by the player would otherwise cause logerrors

			if (nearbyLocation.isLocationType(this.m.HD_LocationTypesToDisplay) && player.isAbleToSee(nearbyLocation))
			{
				nearbyLocation.setShowName(true);
			}
			else
			{
				nearbyLocation.setShowName(false);
			}
		}
	}

	q.updateWaypoint <- function()
	{
		if (!::Hardened.Mod.ModSettings.getSetting("DisplayWaypoint").getValue()) return;

		local playerPath = ::World.State.getPlayer().m.Path;
		local playerDestination = ::World.State.getPlayer().m.Destination;

		if (::MSU.isNull(this.m.HD_WaypointReference))
		{
			if (playerPath == null && playerDestination == null) return;

			local waypoint = ::World.spawnEntity("scripts/entity/world/hd_waypoint", ::World.State.getPlayer().getTile().Coords);
			waypoint.init(::World.Assets.getBanner());
			this.m.HD_WaypointReference = ::MSU.asWeakTableRef(waypoint);

			if (playerPath != null)	// The path is always the more accurate one of the two
			{
				waypoint.setPos(::World.tileToWorld(playerPath.getLast()));
			}
			else
			{
				waypoint.setPos(playerDestination);
			}
		}
		else
		{
			local playerPath = this.getPlayer().getPath();
			local playerDestination = this.getPlayer().m.Destination;
			if (playerPath == null && playerDestination == null)
			{
				this.m.HD_WaypointReference.die();
				return;
			}

			if (!::MSU.isIn("getSprite", this.m.HD_WaypointReference, true))
			{
				::logWarning("Hardened: getSprite is not even in this.m.HD_WaypointReference. This should not happen. Further Update skipped");
				return;
			}
			local waypointSprite = this.m.HD_WaypointReference.getSprite("waypoint");
			if (waypointSprite == null)
			{
				::logWarning("Hardened: waypointSprite == null. This should not happen. Further Update skipped");
				return;
			}

			waypointSprite.Scale = ::Hardened.Mod.ModSettings.getSetting("WaypointSize").getValue();
			if (::Hardened.Mod.ModSettings.getSetting("IsWaypointScaling").getValue()) waypointSprite.Scale *= ::World.getCamera().Zoom;

			if (playerPath != null)	// The path is always the more accurate one of the two
			{
				this.m.HD_WaypointReference.setPos(::World.tileToWorld(playerPath.getLast()));
			}
			else if (playerDestination != null)
			{
				this.m.HD_WaypointReference.setPos(playerDestination);
			}
		}
	}
});
