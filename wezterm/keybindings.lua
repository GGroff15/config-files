local wezterm = require 'wezterm'

local M = {}

function M.apply(config)
    config.keys = { -- Tabs
    {
        key = 't',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.SpawnTab 'DefaultDomain'
    }, {
        key = 'w',
        mods = 'CTRL',
        action = wezterm.action.CloseCurrentTab {
            confirm = true
        }
    }, -- Navigation
    {
        key = 'LeftArrow',
        mods = 'ALT',
        action = wezterm.action.ActivateTabRelative(-1)
    }, {
        key = 'RightArrow',
        mods = 'ALT',
        action = wezterm.action.ActivateTabRelative(1)
    }, -- Split panes
    {
        key = 'd',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.SplitHorizontal {
            domain = 'CurrentPaneDomain'
        }
    }, {
        key = 'e',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.SplitVertical {
            domain = 'CurrentPaneDomain'
        }
    }, -- Pane navigation (Vim-style)
    {
        key = 'h',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Left'
    }, {
        key = 'l',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Right'
    }, {
        key = 'k',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Up'
    }, {
        key = 'j',
        mods = 'ALT',
        action = wezterm.action.ActivatePaneDirection 'Down'
    }, -- Pane management
    {
        key = 'q',
        mods = 'ALT',
        action = wezterm.action.CloseCurrentPane {
            confirm = true
        }
    }, -- Pane resizing
    {
        key = 'LeftArrow',
        mods = 'ALT|SHIFT',
        action = wezterm.action.AdjustPaneSize {'Left', 5}
    }, {
        key = 'RightArrow',
        mods = 'ALT|SHIFT',
        action = wezterm.action.AdjustPaneSize {'Right', 5}
    }, {
        key = 'UpArrow',
        mods = 'ALT|SHIFT',
        action = wezterm.action.AdjustPaneSize {'Up', 5}
    }, {
        key = 'DownArrow',
        mods = 'ALT|SHIFT',
        action = wezterm.action.AdjustPaneSize {'Down', 5}
    }, -- Clipboard
    {
        key = 'c',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.CopyTo 'Clipboard'
    }, {
        key = 'v',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.PasteFrom 'Clipboard'
    }, -- Search
    {
        key = 'f',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.Search 'CurrentSelectionOrEmptyString'
    }, -- Copy Mode
    {
        key = 'x',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.ActivateCopyMode
    }, -- Quick Select
    {
        key = 'Space',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.QuickSelect
    }, -- Command Palette
    {
        key = 'a',
        mods = 'CTRL|SHIFT',
        action = wezterm.action.ActivateCommandPalette
    }, -- Leader Key shortcuts
    {
        key = 'c',
        mods = 'LEADER',
        action = wezterm.action.SpawnTab 'DefaultDomain'
    }, {
        key = 'x',
        mods = 'LEADER',
        action = wezterm.action.CloseCurrentPane {
            confirm = true
        }
    }, {
        key = '|',
        mods = 'LEADER|SHIFT',
        action = wezterm.action.SplitHorizontal {
            domain = 'CurrentPaneDomain'
        }
    }, {
        key = '-',
        mods = 'LEADER',
        action = wezterm.action.SplitVertical {
            domain = 'CurrentPaneDomain'
        }
    }, -- Pane navigation
    {
        key = 'h',
        mods = 'LEADER',
        action = wezterm.action.ActivatePaneDirection 'Left'
    }, {
        key = 'j',
        mods = 'LEADER',
        action = wezterm.action.ActivatePaneDirection 'Down'
    }, {
        key = 'k',
        mods = 'LEADER',
        action = wezterm.action.ActivatePaneDirection 'Up'
    }, {
        key = 'l',
        mods = 'LEADER',
        action = wezterm.action.ActivatePaneDirection 'Right'
    }}
end

-- Leader Key
config.leader = {
    key = 'a',
    mods = 'CTRL',
    timeout_milliseconds = 1000
}

return M
