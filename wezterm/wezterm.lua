local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Font
config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 14.0

-- Window & Blur
config.window_padding = {
  left = 12,
  right = 12,
  top = 12,
  bottom = 12,
}
config.window_background_opacity = 0.95
config.macos_window_background_blur = 32 -- Trên KDE/Wayland Linux có thể cần bật blur ở compositor
config.window_decorations = "RESIZE"

-- Cursor
config.default_cursor_style = "BlinkingBlock"
config.cursor_blink_rate = 500 -- Kitty dùng interval 0.5s -> WezTerm dùng ms

-- Env
config.term = "xterm-256color"

-- Color Scheme (Catppuccin Frappe từ current-theme.conf)
config.color_schemes = {
  ["Catppuccin Frappe Custom"] = {
    foreground = "#C6D0F5",
    background = "#303446",
    cursor_bg = "#F2D5CF",
    cursor_fg = "#303446",
    cursor_border = "#F2D5CF",
    selection_fg = "#303446",
    selection_bg = "#F2D5CF",
    scrollbar_thumb = "#737994",
    split = "#BABBF1",

    ansi = {
      "#51576D", -- black (color0)
      "#E78284", -- red (color1)
      "#A6D189", -- green (color2)
      "#E5C890", -- yellow (color3)
      "#8CAAEE", -- blue (color4)
      "#F4B8E4", -- magenta (color5)
      "#81C8BE", -- cyan (color6)
      "#B5BFE2", -- white (color7)
    },
    brights = {
      "#626880", -- bright black (color8)
      "#E78284", -- bright red (color9)
      "#A6D189", -- bright green (color10)
      "#E5C890", -- bright yellow (color11)
      "#8CAAEE", -- bright blue (color12)
      "#F4B8E4", -- bright magenta (color13)
      "#81C8BE", -- bright cyan (color14)
      "#A5ADCE", -- bright white (color15)
    },

    tab_bar = {
      background = "#232634",
      active_tab = {
        bg_color = "#CA9EE6",
        fg_color = "#232634",
      },
      inactive_tab = {
        bg_color = "#292C3C",
        fg_color = "#C6D0F5",
      },
      inactive_tab_hover = {
        bg_color = "#303446",
        fg_color = "#C6D0F5",
      },
      new_tab = {
        bg_color = "#232634",
        fg_color = "#C6D0F5",
      },
    },
  },
}

config.color_scheme = "Catppuccin Frappe Custom"

-- Tab bar gọn gàng
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true

return config
