return {
	tooltips = {
		type = "combo",
		name = "Tooltips",
		tooltips = { short = "Tooltip length when hovering" },
		values = { "long", "short", "none" },
		valueTooltips = {
			{ long = "When hovering over menu options, display a detailed tooltip", short = "Display detailed tooltip" },
			{ short = "Shorten tooltip" }
		},
		default = "long"
	},

	bookmarkList = {
		type = "bool",
		name = "Bookmark List",
		tooltips = { short = "Lists all bookmarks of a level" },
		default = true,
		off = false
	}
}
