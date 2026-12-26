::Reforged.TacticalTooltip.getReachElement = function( _actor )
{
	local reachImg = "[img]gfx/ui/icons/rf_reach.png[/img]";
	local currentProperties = _actor.getCurrentProperties();
	if (currentProperties.IsAffectedByReach)
	{
		return format("<span class='rf_tacticalTooltipReach'>%s %i %s</span>", reachImg, currentProperties.getReach(), ::Reforged.Mod.Tooltips.parseString("[Reach|Concept.Reach]"));
	}
	else
	{
		return format("<span class='rf_tacticalTooltipReach'>%s Unaffected</span>", reachImg);
	}
}

// Our hook of XBBCODE.process (js) turns the minus sign of colored negative numbers into an en dash with non-breaking spaces around it
// Those spaces take up too much room in the actor tooltip. So we already insert the en dash here, without spaces, which the js side then ignores
local replaceMinusSigns = function( _text )
{
	return ::MSU.String.replace(_text, "]-", "]–", true);
}

local oldGetVisionElement = ::Reforged.TacticalTooltip.getVisionElement;
::Reforged.TacticalTooltip.getVisionElement = function( _actor )
{
	return replaceMinusSigns(oldGetVisionElement(_actor));
}

local oldGetTooltipAttributesSmall = ::Reforged.TacticalTooltip.getTooltipAttributesSmall;
::Reforged.TacticalTooltip.getTooltipAttributesSmall = function( _actor, _startID )
{
	local ret = oldGetTooltipAttributesSmall(_actor, _startID);
	ret.text = replaceMinusSigns(ret.text);
	return ret;
}
