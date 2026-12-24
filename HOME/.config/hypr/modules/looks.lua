hl.config({
  animations = {
    enabled = true,
  },

  general = {
    gaps_in = 0,
    gaps_out = 0,
    border_size = 1,
    col = {
      active_border = "rgb(58a6ff)",
      inactive_border = "rgb(010409)",
    },
  },

  decoration = {
    rounding = 0,
  },

  group = {
    col = {
      border_active = "rgb(bc8cff)",
      border_inactive = "rgb(010409)",
      border_locked_active = "rgb(f85149)",
      border_locked_inactive = "rgb(010409)",
    },

    groupbar = {
      -- render_titles = false,
      font_size = 12,
      indicator_height = 1,
      gaps_out = 0,
      gaps_in = 0,
      keep_upper_gap = false,
      col = {
        active = "rgb(bc8cff)",
        inactive = "rgb(010409)",
        locked_active = "rgb(f85149)",
        locked_inactive = "rgb(010409)",
      },
    },
  },

  misc = {
    force_default_wallpaper = 1,
    disable_hyprland_logo = true,
  },
})


-- "Smart gaps" / "No gaps when only"
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({
  name        = "no-gaps-wtv1",
  match       = { float = false, workspace = "w[tv1]" },
  border_size = 0,
  rounding    = 0,
})
hl.window_rule({
  name        = "no-gaps-f1",
  match       = { float = false, workspace = "f[1]" },
  border_size = 0,
  rounding    = 0,
})
