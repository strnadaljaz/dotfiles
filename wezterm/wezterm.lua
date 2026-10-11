local wezterm = require("wezterm")

local config = wezterm.config_builder()

local kanso = dofile("/home/aljaz/.config/wezterm/colors/kanso-zen.lua")

config.colors = kanso.colors
config.force_reverse_video_cursor = kanso.force_reverse_video_cursor

config.front_end = "WebGpu"
config.max_fps = 100
config.animation_fps = 100

-- Font & Appearance
config.font = wezterm.font("JetBrains Mono Medium") -- use JetBrains Mono
config.font_size = 17
config.window_background_opacity = 0.85

-- Window Decorations
config.window_decorations = "TITLE | RESIZE"

-- Tab Bar
config.enable_tab_bar = true
config.hide_tab_bar_if_only_one_tab = true
config.tab_bar_at_bottom = true
config.tab_max_width = 24

config.enable_wayland = true

-- Inactive pane styling
config.inactive_pane_hsb = {
	saturation = 0.9,
	brightness = 0.85,
}

-- Keybindings: useful but minimal
config.keys = {
	-- copy/paste
	{ key = "c", mods = "CTRL|SHIFT", action = wezterm.action({ CopyTo = "Clipboard" }) },
	{ key = "v", mods = "CTRL|SHIFT", action = wezterm.action({ PasteFrom = "Clipboard" }) },
	{ key = "1", mods = "ALT", action = wezterm.action({ ActivateTab = 0 }) },
	{ key = "2", mods = "ALT", action = wezterm.action({ ActivateTab = 1 }) },
	{ key = "3", mods = "ALT", action = wezterm.action({ ActivateTab = 2 }) },
	{ key = "4", mods = "ALT", action = wezterm.action({ ActivateTab = 3 }) },
	{ key = "5", mods = "ALT", action = wezterm.action({ ActivateTab = 4 }) },
	{ key = "6", mods = "ALT", action = wezterm.action({ ActivateTab = 5 }) },

	-- tabs
	{ key = "t", mods = "CTRL|SHIFT", action = wezterm.action({ SpawnTab = "CurrentPaneDomain" }) },
	{ key = "w", mods = "CTRL|SHIFT", action = wezterm.action({ CloseCurrentTab = { confirm = true } }) },
}

return config
