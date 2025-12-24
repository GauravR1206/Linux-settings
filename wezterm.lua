-- Pull in the wezterm API
local wezterm = require "wezterm"

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

config.font = wezterm.font("MesloLGS Nerd Font Mono")
config.font_size = 21

config.enable_tab_bar = true


-- config.window_background_opacity = 0.8
-- config.macos_window_background_blur = 10
-- Background image
config.window_background_image = "/home-nfs2/local/VANDERBILT/rudravg/brain_ss.png"
--config.window_background_image="/home-nfs2/local/VANDERBILT/krishar1/screenshots~/TR_ss.png"

-- Optional: tweak how the image looks
config.window_background_image_hsb = {
  brightness = 0.1, -- darker so text is readable (0.0–1.0)
  hue = 1.0,
  saturation = 1.0,
}

-- Optional: overall window transparency
config.window_background_opacity = 0.95

config.colors = {
  -- Base text colors
  foreground = "#C0C0C0",   -- light grey, easy to read
  background = "#000000",   -- pure black so image blends smoothly

  -- Cursor
  cursor_bg = "#FFFFFF",
  cursor_border = "#FFFFFF",
  cursor_fg = "#000000",

  -- Selection
  selection_bg = "#444444",
  selection_fg = "#FFFFFF",

  -- ANSI colors (normal)
  ansi = {
    "#1c1c1c", -- black
    "#ff6b6b", -- red
    "#51fa8b", -- green
    "#f1fa8c", -- yellow
    "#61afef", -- blue
    "#bd93f9", -- magenta
    "#24eaf7", -- cyan
    "#bbbbbb", -- white
  },

  -- Bright versions
  brights = {
    "#555555", -- bright black / grey
    "#ff8585", -- bright red
    "#69ffb8", -- bright green
    "#ffffa5", -- bright yellow
    "#79baff", -- bright blue
    "#d6aaff", -- bright magenta
    "#6ffaff", -- bright cyan
    "#ffffff", -- bright white
  },
}


return config
