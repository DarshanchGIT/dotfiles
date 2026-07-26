local wezterm = require("wezterm")

local M = {}

function M.apply(config)
    wezterm.on("format-tab-title", function(tab)
        return {
            { Text = " 󰉋 " .. tab.active_pane.title .. " " },
        }
    end)
end

return M