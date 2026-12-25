// Feat: every scrollable list displays a glow at its top/bottom edge, while there is more content to scroll to in that direction

// Hidden content of up to this many pixels is ignored, so that rounding errors don't cause a glow
Hardened.ScrollGlowThreshold = 4;

// Returns the configured size of the glow in rem. A size of 0 means, that the feature is turned off
Hardened.getScrollGlowSize = function()
{
	// Some lists already exist before MSU has sent the settings to JS. MSU.getSettingValue would throw an error during that time
	if (Screens.ModSettingsScreen.mModSettings[Hardened.ID] === undefined) return 0;

	return MSU.getSettingValue(Hardened.ID, "ScrollGlowSize");
};

Hardened.updateScrollGlow = function( _list )
{
	var container = _list.children('.aciSb_cnt')[0];
	var scrollbar = _list.children('.aciSb_bar_v')[0];
	if (container === undefined || scrollbar === undefined) return;

	var glows = _list.children('.HD-scroll-glow');
	var glowSize = Hardened.getScrollGlowSize();
	if (glowSize <= 0)
	{
		glows.removeClass('is-active');
		return;
	}

	// This function is called very often, so we only touch the style, when the setting has changed
	if (_list.data('HD_scrollGlowSize') !== glowSize)
	{
		_list.data('HD_scrollGlowSize', glowSize);
		glows.css('height', glowSize + 'rem');
	}

	// Vanilla hides the scrollbar via opacity, while the combat log is collapsed. We don't want a glow in that case either
	var isScrollbarHidden = scrollbar.style.opacity === '0';
	var hiddenAbove = container.scrollTop;
	var hiddenBelow = container.scrollHeight - container.clientHeight - container.scrollTop;

	glows.filter('.is-top').toggleClass('is-active', !isScrollbarHidden && hiddenAbove > Hardened.ScrollGlowThreshold);
	glows.filter('.is-bottom').toggleClass('is-active', !isScrollbarHidden && hiddenBelow > Hardened.ScrollGlowThreshold);
};

// We hook the internal _aciScrollBar, because the public aciScrollBar has a "defaults" property, which would be lost by replacing it
Hardened.Hooks._aciScrollBar = $.fn._aciScrollBar;
$.fn._aciScrollBar = function( _options, _data )
{
	var ret = Hardened.Hooks._aciScrollBar.apply(this, arguments);

	var self = this;
	var hasGlow = this.children('.HD-scroll-glow').length !== 0;
	var hasScrollbar = this.data('customUi.aciScrollBar') === true;	// Is set to false by the plugin, when the scrollbar is destroyed

	if (hasScrollbar && !hasGlow)
	{
		this.append('<div class="HD-scroll-glow is-top"/>');
		this.append('<div class="HD-scroll-glow is-bottom"/>');

		// These events are triggered by the plugin: "scroll" after each scrolling and "update" roughly every 200ms
		this.bind('scroll.HD_scrollGlow update.HD_scrollGlow', function()
		{
			Hardened.updateScrollGlow(self);
		});
		Hardened.updateScrollGlow(this);
	}
	else if (!hasScrollbar && hasGlow)
	{
		this.unbind('.HD_scrollGlow');
		this.children('.HD-scroll-glow').remove();
		this.removeData('HD_scrollGlowSize');
	}

	return ret;
};
