local wezterm = require 'wezterm'

return {
  -- Font
  font = wezterm.font("JetBrainsMono Nerd Font Mono"),
  font_size = 13.0,

  -- Padding
  window_padding = {
    left = 12,
    right = 12,
    top = 12,
    -- bottom = 12,
  },

  -- Window
  -- adjust_window_size_when_changing_font_size = false,
  window_close_confirmation = "NeverPrompt", -- disable close confirmation
  hide_tab_bar_if_only_one_tab = true,

  -- Opacity
  window_background_opacity = 0.8,

  -- Resize overlay
  -- enable_scroll_bar = false,

  -- Performance / behavior
  -- front_end = "WebGpu",

  -- Theme
  color_scheme = "dank-theme"
}
