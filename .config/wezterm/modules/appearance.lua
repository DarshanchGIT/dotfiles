local wezterm = require("wezterm")

local M = {}

function M.apply(config)
    ----------------------------------------------------------------------
    -- Theme
    ----------------------------------------------------------------------
    config.color_scheme = "Catppuccin Mocha"

    ----------------------------------------------------------------------
    -- Background
    ----------------------------------------------------------------------
    config.background = {{
        source = {
            File = wezterm.config_dir .. "/assets/invincible.png"
        }
    }, {
        source = {
            Color = "#000000"
        },
        width = "100%",
        height = "100%",
        opacity = 0.28
    }}

    ----------------------------------------------------------------------
    -- Window
    ----------------------------------------------------------------------
    config.win32_system_backdrop = "Acrylic"

    config.initial_cols = 140
    config.initial_rows = 36

    config.window_padding = {
        left = 10,
        right = 10,
        top = 10,
        bottom = 10
    }

    config.window_frame = {
        font_size = 11
    }

    config.window_close_confirmation = "NeverPrompt"

    ----------------------------------------------------------------------
    -- Tab Bar
    ----------------------------------------------------------------------
    config.use_fancy_tab_bar = false
    config.hide_tab_bar_if_only_one_tab = true
    config.show_tabs_in_tab_bar = true
    config.show_new_tab_button_in_tab_bar = false
    config.show_tab_index_in_tab_bar = false
    config.tab_max_width = 28

    config.colors = {
        tab_bar = {
            background = "#11111b",

            active_tab = {
                bg_color = "#cba6f7",
                fg_color = "#11111b",
                intensity = "Bold"
            },

            inactive_tab = {
                bg_color = "#313244",
                fg_color = "#cdd6f4"
            },

            inactive_tab_hover = {
                bg_color = "#45475a",
                fg_color = "#ffffff"
            },

            new_tab = {
                bg_color = "#11111b",
                fg_color = "#89b4fa"
            },

            new_tab_hover = {
                bg_color = "#45475a",
                fg_color = "#ffffff"
            }
        }
    }

    ----------------------------------------------------------------------
    -- Cursor
    ----------------------------------------------------------------------
    config.default_cursor_style = "BlinkingBar"
    config.cursor_blink_rate = 600

    ----------------------------------------------------------------------
    -- Performance
    ----------------------------------------------------------------------
    config.front_end = "WebGpu"
    config.max_fps = 120

    ----------------------------------------------------------------------
    -- Scrollback
    ----------------------------------------------------------------------
    config.scrollback_lines = 10000

    ----------------------------------------------------------------------
    -- Bell
    ----------------------------------------------------------------------
    config.audible_bell = "Disabled"
end

return M
