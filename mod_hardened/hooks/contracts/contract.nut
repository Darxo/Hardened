::Hardened.HooksMod.hook("scripts/contracts/contract", function(q) {
	// Private
	// Contains the amount of crowns we were promised in the previous screen
	q.m.HD_Advance <- null;
	q.m.HD_Completion <- null;
	q.m.HD_PerHead <- null;
	q.m.HD_UnitsSpawnedSelectionFlag <- "HD_UnitsSpawnedSelectionFlag";

	// Add a Target as a dummy member to make hooks targeting this variable easier to create
	q.m.Target <- null;

	q.clear = @(__original) function()
	{
		__original();
		this.m.HD_Advance = null;
		this.m.HD_Completion = null;
		this.m.HD_PerHead = null;
	}

	q.cancel = @(__original) function()
	{
		__original();

		// Feat: breaking a contract where you took advanced pay, now inflicts a second renown penalty, similar to the relation penalty
		if (this.m.Faction != 0 && this.m.Payment.Advance != 0)
		{
			::World.Assets.addBusinessReputation(::Const.World.Assets.HD_ReputationOnContractCancelAdvance);
		}
	}

	q.onBeforeStart = @(__original) function( _screen )
	{
		__original(_screen);

		// We don't show negotiation changes during the first screen as it had not yet had a chance to go collect the previous values
		if (this.m.HD_Advance == null) return;	// If any of the three member is null, all are null

		// Feat: display changes to negotiated payment
		if (this.m.HD_Advance != this.m.Payment.getInAdvance())
		{
			local difference = this.m.Payment.getInAdvance() - this.m.HD_Advance;
			_screen.List.push({
				id = 20,
				icon = "ui/icons/asset_money.png",
				text = "You negotiated " + ::MSU.Text.colorizeValue(difference, {AddSign = true, HD_UseEventColors = true}) + " Crowns in Advance",
			});
		}

		if (this.m.HD_Completion != this.m.Payment.getOnCompletion())
		{
			local difference = this.m.Payment.getOnCompletion() - this.m.HD_Completion;
			_screen.List.push({
				id = 21,
				icon = "ui/icons/asset_money.png",
				text = "You negotiated " + ::MSU.Text.colorizeValue(difference, {AddSign = true, HD_UseEventColors = true}) + " Crowns for Completion",
			});
		}

		if (this.m.HD_PerHead != this.m.Payment.getPerCount())
		{
			local difference = this.m.Payment.getPerCount() - this.m.HD_PerHead;
			_screen.List.push({
				id = 22,
				icon = "ui/icons/asset_money.png",
				text = "You negotiated " + ::MSU.Text.colorizeValue(difference, {AddSign = true, HD_UseEventColors = true}) + " Crowns per Head",
			});
		}
	}

	q.processInput = @(__original) function( _option )
	{
		this.m.HD_Advance = this.m.Payment.getInAdvance();
		this.m.HD_Completion = this.m.Payment.getOnCompletion();
		this.m.HD_PerHead = this.m.Payment.getPerCount();

		return __original(_option);
	}

	q.setScreen = @(__original) function( _screen, _restartIfAlreadyActive = true )
	{
		if (::Hardened.getFunctionCaller() != "processInput")
		{
			// Vanilla Fix: setting the screen repeatidly to the same screenID will trigger its start function multiple times
			// This can happen naturally, when two different screens have the same ID, or during negotiations, when we randomly stay on the same page
			// But it can also happen artificially, when contracts call setScreen during an update loop
			// We want to fix only the latter causing a Hardened issue, where the Success screen would award the player the payout multiple times, because it would be postponed
			_restartIfAlreadyActive = false;
		}

		return __original(_screen, _restartIfAlreadyActive);
	}

	q.spawnEnemyPartyAtBase = @(__original) { function spawnEnemyPartyAtBase( _factionType, _resources )
	{
		local ret = __original(_factionType, _resources);

		// Feat: Automatically mark quest targets for contracts using this function to spawn them
		// In Vanilla that is only used by defend_settlement_bandits_contract and defend_settlement_greenskins_contract
		ret.getSprite("selection").Visible = true;
		ret.getFlags().set(this.m.HD_UnitsSpawnedSelectionFlag, true);

		return ret;
	}}.spawnEnemyPartyAtBase;
});

::Hardened.HooksMod.hookTree("scripts/contracts/contract", function(q) {
	/*
	We have a feature, where Renown/Reputation/Relation changes will be pushed as list-items into the currently viewed Contract/Event screen
	Problem:
	- Many vanilla Contracts hand out those values during the getResult() of the only option. So for those we can't display them automatically
	Possible Soluition:
	1. Adjust all those vanilla contracts manually and move those changes forward
	2. Move those List-Items showing the changes into the next screen shown. If that was the last screen, we generate a new dummy screen to display them
	3. When only one option is available, we execute it during start(), so that all its changes (which would be applied anyways) are triggered earlier
		- However here we must ignore a handful of function calls, which mess up the contract screen, when called too early
	Goal (Option 3):
	- All screens with an ID from ScreensToPostpone and only 1 option will be hooked (see HD_hookPreponedScreen) so that
		- The getResult of their only option is called during the start() function of that screen
		- During that preponed call, every function from HD_PreponedFunctions is mocked so it doesnt execute. Instead we record each call (target, name and arguments) in the order it happened
		- The recorded calls and the return value are stored on the shown screen
		- When the option is pressed, we replay all recorded calls in their original order and return the stored result
		- If the early call never happened (e.g. during deserialization), pressing the option behaves exactly like vanilla
	Note:
	- Initiatilly we didn't check for the "Success*", but there are just too many events with just one option and the weirdest function calls, that we can't catch or where debugging is very annoying.
		- For example the Bandit Camp twitch with the Robber Baron likes to bug out
	*/

	// Private
	q.m.ScreensToPostpone <- [	// Screen IDs start with these phrases, will be postponed, if they contain only one option
		"CounterOffer",		// Only used for Return Item Contract in vanilla
		"Success",
		"Negotiation.Fail",
	];

	// Vanilla functions which screw with our preponing action, when called too early. They are mocked during the early getResult and replayed when the option is pressed
	// Name: name of the function we want to mock and not execute early
	// getTarget: returns the object containing that function. It is called anew every time, because stored references go stale (e.g. after loading another save)
	//		We return a strongref to the Contracts object, as the weakref ::World.Contracts sometimes became null during the mockFunction calls
	q.m.HD_PreponedFunctions <- [
		{ Name = "finishActiveContract", getTarget = @( _contract ) ::World.State.m.Contracts },
		{ Name = "removeContract",       getTarget = @( _contract ) ::World.State.m.Contracts },
		{ Name = "startScriptedCombat",  getTarget = @( _contract ) ::World.State.m.Contracts },
		{ Name = "showActiveContract",   getTarget = @( _contract ) ::World.State.m.Contracts },
		{ Name = "setScreen",            getTarget = @( _contract ) _contract },
	];

	q.createScreens = @(__original) function()
	{
		__original();
		foreach (screen in this.m.Screens)
		{
			this.scaleRenownToContractTier(screen);

			if (screen.Options.len() != 1) continue;

			local skipScreen = true;	// by default we dont hook contract screens
			foreach (screenId in this.m.ScreensToPostpone)
			{
				if (screen.ID.find(screenId) == null) continue;	// screenId is not part of the screen.ID string, so we keep looking
				// We found a match! screen is something we want to hook and postpone

				skipScreen = false;
				break;
			}
			if (skipScreen) continue;

			if ("HD_screen_hooked" in screen) continue;

			screen.HD_screen_hooked <- true;	// Otherwise we accidentally hook negotiation and intro contract screens multiple times

			this.HD_hookPreponedScreen(screen);
		}
	}

// New Functions
	// Create a mock behavior for mockFunction, which does not execute the mocked function, but records each call to it in _calls instead
	/// @param _calls array, into which every intercepted call is pushed as a table { Target, Name, Args }
	/// @param _target the object containing the mocked function. It is used as the execution context, when the call is replayed later
	/// @param _name name of the mocked function
	/// @return function which can be passed as _mockedBehavior to ::Hardened.mockFunction
	q.HD_createCallRecorder <- function( _calls, _target, _name )
	{
		return function( ... ) {
			_calls.push({ Target = _target, Name = _name, Args = vargv });
			return { value = null };	// no 'done': keep recording every call until cleanup
		};
	}

	// Hook _screen so that the getResult of its only option is executed early during start(), while every function from HD_PreponedFunctions is mocked and its calls are recorded
	// Pressing the option then replays those calls in their original order and returns the stored result. If the early call was skipped (e.g. during deserialization), it behaves like vanilla
	/// @param _screen the contract screen we want to hook. It must have exactly one option
	q.HD_hookPreponedScreen <- function( _screen )
	{
		local originalGetResult = _screen.Options[0].getResult;

		local oldStart = "start" in _screen ? _screen.start : function() {};
		_screen.start <- function()
		{
			oldStart();
			if (::MSU.Serialization.IsLoading) return;

			local contract = this.Contract;
			local calls = [];
			local mocks = [];
			foreach (entry in contract.m.HD_PreponedFunctions)
			{
				local target = entry.getTarget(contract);
				mocks.push(::Hardened.mockFunction(target, entry.Name, contract.HD_createCallRecorder(calls, target, entry.Name)));
			}

			local result = originalGetResult();

			foreach (mock in mocks) mock.cleanup();

			// Stored on the shown screen (a clone), so nothing leaks to the next screen or contract
			this.HD_Prepone <- { Result = result, Calls = calls };
		}

		_screen.Options[0].getResult = function()
		{
			local activeScreen = this.Contract.getActiveScreen();
			if (::MSU.Serialization.IsLoading || activeScreen == null || !("HD_Prepone" in activeScreen))
			{
				return originalGetResult();		// the early run never happened: behave like vanilla
			}

			local prepone = activeScreen.HD_Prepone;
			delete activeScreen.HD_Prepone;		// use it exactly once

			foreach (call in prepone.Calls)		// same order as originally called
			{
				local args = [call.Target];
				args.extend(call.Args);
				call.Target[call.Name].acall(args);
			}

			return prepone.Result;
		}
	}

	/// Hook the getResult functions of all options in the passed screen and scale the renown you receive or lose during them
	q.scaleRenownToContractTier <- function( _screen )
	{
		foreach (option in _screen.Options)
		{
			local oldGetResult = option.getResult;
			option.getResult = function()
			{
				// Feat: scale busines reputation depending on the tier of the current contract
				local oldBusinessReputationRate = ::World.Assets.m.BusinessReputationRate;
				::World.Assets.m.BusinessReputationRate = 0.6 + (this.Contract.HD_getDifficultyTier() * 0.2);
				local ret = oldGetResult();
				::World.Assets.m.BusinessReputationRate = oldBusinessReputationRate;
				return ret;
			}
		}
	}

	q.onClear = @(__original) { function onClear()
	{
		__original();

		if (!::MSU.isNull(this.m.Target))
		{
			// Vanilla Fix: Make contract target attackable by AI again when the contract is abandoned
			// Many vanilla contracts forget to do this (e.g. roaming_beasts_contract or return_item_contract)
			this.m.Target.setAttackableByAI(true);
		}
	}}.onClear;

	q.onDeserialize = @(__original) { function onDeserialize( _in )
	{
		__original(_in);

		foreach (entityId in this.m.UnitsSpawned)
		{
			local entity = ::World.getEntityByID(entityId);
			// Feat: Mark serialized quest targets again, if we marked them before
			if (entity != null && entity.getFlags().has(this.m.HD_UnitsSpawnedSelectionFlag))
			{
				entity.getSprite("selection").Visible = true;
			}
		}
	}}.onDeserialize;
});
