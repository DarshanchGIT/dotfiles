local wezterm = require("wezterm")

local config = wezterm.config_builder()

-- Make module loading relative to this config directory
package.path = package.path
  .. ";"
  .. wezterm.config_dir .. "/?.lua;"
  .. wezterm.config_dir .. "/?/init.lua"

require("modules.launch").apply(config)
require("modules.fonts").apply(config)
require("modules.appearance").apply(config)
require("modules.keys").apply(config)
require("modules.tabs").apply(config)

return config