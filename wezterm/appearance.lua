local wezterm = require 'wezterm'
local M = {}

function M.apply(config)
    config.color_scheme = 'Tokyo Night'

    config.font = wezterm.font('MesloLGM Nerd Font')
    config.font_size = 12.5

    config.window_background_opacity = 0.95
    config.win32_system_backdrop = 'Acrylic'

    config.window_decorations = 'TITLE | RESIZE'

    config.default_cursor_style = 'BlinkingBar'
    config.cursor_blink_rate = 600

    -- Pane borders
    config.colors = {
        split = '#565f89',
    }

    config.inactive_pane_hsb = {
        saturation = 0.8,
        brightness = 0.5
    }

    -- Tab bar
    config.use_fancy_tab_bar = false
    config.hide_tab_bar_if_only_one_tab = false
    config.tab_bar_at_bottom = false

    config.colors.tab_bar = {
        background = '#1a1b26',

        active_tab = {
            bg_color = '#7aa2f7',
            fg_color = '#1a1b26',
            intensity = 'Bold'
        },

        inactive_tab = {
            bg_color = '#24283b',
            fg_color = '#a9b1d6'
        },

        inactive_tab_hover = {
            bg_color = '#414868',
            fg_color = '#c0caf5'
        },

        new_tab = {
            bg_color = '#1a1b26',
            fg_color = '#7aa2f7'
        },

        new_tab_hover = {
            bg_color = '#414868',
            fg_color = '#ffffff'
        }
    }
end

return M
