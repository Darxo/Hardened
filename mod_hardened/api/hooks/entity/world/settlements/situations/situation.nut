::Hardened.HooksMod.hook("scripts/entity/world/settlements/situations/situation", function(q) {
// New Functions
	// Keep in mind, that situations without an expiration date, have a getValidUntil() of 0, which causes this function to return negative values
	q.HD_getRemainingDuration <- function()
	{
		return this.getValidUntil() - ::Time.getVirtualTimeF();
	}
});
