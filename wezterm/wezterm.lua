local wezterm = require 'wezterm'

local config = wezterm.config_builder()

-- Shell
config.default_prog = {
    'C:/Program Files/Git/usr/bin/bash.exe',
    '--login',
    '-i',
}

-- Window
config.initial_cols = 130
config.initial_rows = 35
config.scrollback_lines = 10000

-- Modules
local appearance = require 'appearance'
local keybindings = require 'keybindings'

appearance.apply(config)
keybindings.apply(config)

-- Tab title
wezterm.on('format-tab-title', function(tab, tabs, panes, config, hover, max_width)
    local title = tab.active_pane.title

    return {
        { Foreground = { Color = '#7aa2f7' } },
        { Text = ' ' .. (tab.tab_index + 1) .. ' ' },

        { Foreground = { Color = '#c0caf5' } },
        { Text = title .. ' ' },
    }
end)

-- Right status bar
wezterm.on('update-right-status', function(window, pane)
    local workspace = window:active_workspace()
    local time = wezterm.strftime('%H:%M')

    window:set_right_status(wezterm.format({
        { Foreground = { Color = '#7aa2f7' } },
        { Text = '  ' .. workspace .. '  ' },

        { Foreground = { Color = '#565f89' } },
        { Text = '|  ' },

        { Foreground = { Color = '#c0caf5' } },
        { Text = '󰥔 ' .. time .. '  ' },
    }))
end)

-- Quick Select
config.quick_select_patterns = {
    -- UUID
    '[0-9a-fA-F]{8}-(?:[0-9a-fA-F]{4}-){3}[0-9a-fA-F]{12}',
}

return config