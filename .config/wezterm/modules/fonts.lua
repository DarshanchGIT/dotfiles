local wezterm = require("wezterm")

local M = {}

function M.apply(config)
	config.font = wezterm.font_with_fallback({
		"JetBrainsMono Nerd Font",
		"Symbols Nerd Font Mono",
	})

	config.font_size = 13
end

return M