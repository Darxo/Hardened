this.hd_rumor_manager <- {
	m = {
	// Public

	// Private
		LastRumors = [],	// Array of tables containing information about the last rumors

		RegisteredRumors = [],	// Array of all rumor.nut objects that are registered

		LastRumorID = "",

		SpecialEvents = [],
		ActiveEvent = null,
		Thread = null,
		VictoryScreen = null,
		DefeatScreen = null,
		ForceScreen = null,
		IsEventShown = false
	},

	// Todo: Duplicate Protection

	function create()
	{
		foreach (scriptFile in ::IO.enumerateFiles("scripts/mods/mod_hardened/rumors/rumors"))
		{
			this.m.RegisteredRumors.push(::new(scriptFile));
		}
	}

	/// @return null, if no rumor could be generated
	/// @return string containing fully generated rumor
	function generateRandomRumor()
	{
		local rumor = this.__generateRandomRumor();

		if (rumor == null)
		{
			rumor = this.generateFallBackRumor();
		}

		return rumor;
	}

	/// @return rumor text, of the randomly rolled, valid rumor
	/// @return null, if there was no valid rumor in the pool
	function __generateRandomRumor()
	{
		local validRumors = {};
		local rumorTypeContainer = ::MSU.Class.WeightedContainer();
		foreach (rumor in this.getValidRumors())
		{
			if (::Hardened.Global.Rumors.TypeScore[rumor.m.Type] == 0) continue;

			if (!(rumor.m.Type in validRumors))
			{
				validRumors[rumor.m.Type] <- [];
				rumorTypeContainer.add(rumor.m.Type, ::Hardened.Global.Rumors.TypeScore[rumor.m.Type]);
			}

			validRumors[rumor.m.Type].push(rumor);
		}
		if (rumorTypeContainer.len() == 0) return null;
		local chosenRumorType = rumorTypeContainer.roll();

		local rumorScriptContainer = ::MSU.Class.WeightedContainer();
		foreach (rumor in validRumors[chosenRumorType])
		{
			rumorScriptContainer.add(rumor, rumor.getScore());
		}
		if (rumorScriptContainer.len() == 0) return null;
		local chosenRumor = rumorScriptContainer.roll();

		local ret = chosenRumor.generateRawRumorText();
		return chosenRumor.buildText(ret);
	}

	// Generate a fallback rumor text if none of the other methods
	function generateFallBackRumor()
	{
		local fallBack = this.generateRumorByType(::Hardened.Global.Rumors.Type.Fluff);
		if (fallBack == null) return "Could not generate any fallback rumor!";
		return fallBack;
	}

	function generateRumorByID( _rumorID )
	{
		foreach (rumor in this.m.RegisteredRumors)
		{
			if (rumor.getID() == _rumorID)
			{
				return rumor.generateRawRumorText();
			}
		}

		return null;
	}

	function generateRumorByType( _rumorType )
	{
		local rumorScriptContainer = ::MSU.Class.WeightedContainer();
		foreach (rumor in this.getValidRumors(_rumorType))
		{
			rumorScriptContainer.add(rumor, rumor.getScore());
		}
		if (rumorScriptContainer.len() == 0) return null;

		local chosenRumor = rumorScriptContainer.roll();
		local rawText = chosenRumor.generateRawRumorText();
		return chosenRumor.buildText(rawText);
	}

	function getRumorByID( _rumorID )
	{
		foreach (rumor in this.m.RegisteredRumors)
		{
			if (rumor.m.ID == _rumorID) return rumor;
		}

		return null;
	}

// Private Functions
	// Initialize all rumors and determine and return all rumor scripts which are currently able to produce rumors
	function getValidRumors( _type = null )
	{
		local validRumors = [];
		foreach (rumor in this.m.RegisteredRumors)
		{
			if (_type != null && _type != rumor.m.Type) continue;

			rumor.init();
			if (!rumor.canGenerateRumor()) continue;
			validRumors.push(rumor);
		}
		return validRumors;
	}

	function clear()
	{
	}

	function onSerialize( _out )
	{
	}

	function onDeserialize( _in )
	{
	}
};
