::Hardened.HooksMod.hook("scripts/entity/world/settlements/buildings/tavern_building", function(q) {
	// Public
	q.m.HD_MaximumRumors <- 3;	// The player can only receive this many paid rumors per day. In Vanilla this is 3, but hard-coded via magic numbers
	q.m.HD_RumorBasePrice <- 20;	// Base cost for rumors

	// Overwrite, because we utilize our new rumor_manager to generate the rumors and make the vanilla tavern rumor system more moddable in general
	/// @param _isPaidFor if false, then we received this rumor for free. If true, then we intend to pay for it
	q.getRumor = @() function( _isPaidFor = false )
	{
		if (this.m.RumorsGiven >= this.HD_getMaximumRumors())
		{
			if (this.m.LastRumor != "")
			{
				return this.m.LastRumor;
			}
			else if (_isPaidFor)
			{
				return "The patrons raise their cups to you, but it seems there is nothing more to be learned by talking to them tonight.";
			}
			else
			{
				return "The patrons talk about this and that.";
			}
		}

		if (_isPaidFor)
		{
			if (!this.HD_hasEnoughMoney())
			{
				return null;
			}

			::World.Assets.addMoney(-1 * this.getRumorPrice());
			++this.m.RumorsGiven;
			::Sound.play(::MSU.Array.rand(this.Const.Sound.TavernRumor));
			this.HD_onPaidForNewRumor();
		}
		else if (this.m.LastRumor != "")
		{
			return this.m.LastRumor;
		}

		local rumorText = this.HD_generateTavernRumorText(_isPaidFor);

		// Vanilla Fix: We move this after the "return this.m.LastRumor", to prevent revisiting of taverns to reset the last rumor time
		this.m.LastRumorTime = ::Time.getVirtualTimeF();
		this.m.LastRumor = rumorText;

		return rumorText;
	}

	// Overwrite, to make this function more moddable by using a local HD_RumorBasePrice variable
	q.getRumorPrice = @() function()
	{
		return ::Math.round(this.m.HD_RumorBasePrice * this.m.Settlement.getBuyPriceMult());
	}

// New Functions
	q.HD_getMaximumRumors <- function()
	{
		return this.m.HD_MaximumRumors;
	}

	// Translate the current this.m.RumorsGiven into a value, that works within the vanilla hard-coded boundaries
	q.HD_onPaidForNewRumor <- function()
	{
		if (!this.m.Settlement.isMilitary())
		{
			::World.FactionManager.getFaction(this.m.Settlement.getFactions()[0]).addPlayerRelation(0.1);
		}
	}

	q.HD_generateTavernRumorText <- function( _isPaidFor )
	{
		local rumorText = "";
		if (_isPaidFor)
		{
			rumorText += ::MSU.Array.rand(::Const.Strings.PayTavernRumorsIntro);
		}
		else
		{
			rumorText += "The patrons talk about this and that.";
		}

		rumorText += "\n\n[color=#bcad8c]\"";

		if (_isPaidFor)
		{
			// Feat: all paid rumors are never fluff
			rumorText += ::World.HD_RumorManager.generateRandomRumor();
		}
		else
		{
			// Feat: the first, free rumor you gain is always fluff
			rumorText += ::World.HD_RumorManager.generateRumorByType(::Hardened.Global.Rumors.Type.Fluff);
		}


		rumorText += "\"[/color]\n\n";

		return rumorText;
	}

	q.HD_hasEnoughMoney <- function()
	{
		return ::World.Assets.getMoney() >= this.getRumorPrice();
	}
});
