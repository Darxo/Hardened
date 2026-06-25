::MSU.Table.merge(::Hardened.Global, {
// Combat
	Rumors = {
		// Rumor Type enumeration
		DefaultScore = 120,
		Type = {},
		TypeScore = {},

		/// @_score how likely is this type of rumor drawn compared to all others? A type with a score of 0 will never be drawn
		registerRumorType = function ( _name, _score = null )
		{
			if (_score == null) _score = ::Hardened.Global.Rumors.DefaultScore;

			::Hardened.Global.Rumors.Type[_name] <- _name;
			::Hardened.Global.Rumors.TypeScore[_name] <- _score;
		},
	},
});

::Hardened.Global.Rumors.registerRumorType("None", 0);
::Hardened.Global.Rumors.registerRumorType("Fluff", 0);
::Hardened.Global.Rumors.registerRumorType("DestroyedAttachedLocation");
::Hardened.Global.Rumors.registerRumorType("Footprints");
::Hardened.Global.Rumors.registerRumorType("LegendaryLocation");
::Hardened.Global.Rumors.registerRumorType("NamedItem");
::Hardened.Global.Rumors.registerRumorType("NearbyBattle");
::Hardened.Global.Rumors.registerRumorType("NearbyLocation");
::Hardened.Global.Rumors.registerRumorType("NearbyParty");
::Hardened.Global.Rumors.registerRumorType("NearbySettlementContracts");
::Hardened.Global.Rumors.registerRumorType("NearbySettlementSituation");
::Hardened.Global.Rumors.registerRumorType("NearbyUndiscoveredSettlement");
