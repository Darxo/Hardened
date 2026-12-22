// Namespace for debugging functions
// Nothing in here affects gameplay.
// Its functions only observe, record and report (e.g. into the log), to help find bugs during development
// Other parts of the mod do call into it, so removing this namespace also means removing those calls

::Hardened.Debug.ActiveMocks <- {};		// mockID -> { FunctionName, Context, CreationTime }
::Hardened.Debug.MockIDCounter <- 0;

{	// Public
	/// Print every mock that has not been cleaned up yet
	/// @return amount of currently active mocks
	::Hardened.Debug.printActiveMocks <- function()
	{
		::logWarning("Hardened: There are " + ::Hardened.Debug.ActiveMocks.len() + " active mocks. In total there were " + ::Hardened.Debug.MockIDCounter + " mocks in this session.");
		local now = ::Time.getRealTimeF();
		foreach (id, info in ::Hardened.Debug.ActiveMocks)
		{
			local name = ::Hardened.Debug.getObjectName(info.Context) + "." + info.FunctionName;
			::logInfo("Hardened: Mock #" + id + " of '" + name + "' was never cleaned up (active for " + (now - info.CreationTime) + "s)");
		}
		return ::Hardened.Debug.ActiveMocks.len();
	}
}

{	// Private
	/// Find a readable name for _object. Slow, so only use it when printing
	/// @return the ClassName of script instances, the global name of root table objects (e.g. "::Math"), otherwise the type of _object
	::Hardened.Debug.getObjectName <- function( _object )
	{
		if ((typeof _object == "table" || typeof _object == "instance") && "ClassName" in _object) return _object.ClassName;

		foreach (key, value in ::getroottable())
		{
			if (value == _object) return "::" + key;
		}

		return typeof _object;
	}
}
