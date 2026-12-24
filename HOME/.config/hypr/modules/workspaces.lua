-- Layout
hl.config({
  general = {
    layout = "scrolling",
    resize_on_border = true,
    allow_tearing = false,
  },

  scrolling = {
    fullscreen_on_one_column = true,
    column_width = 0.667,
    focus_fit_method = 0,
    follow_focus = 1,
    follow_min_visible = 0.4,
    explicit_column_widths = "0.333, 0.5, 0.667",
    direction = "right",
  },

  group = {
    -- auto_group = false
  },

  gestures = {
    scrolling = { move_snap_to_grid = false },
  },

  binds = {
    movefocus_cycles_groupfirst = false,
    movefocus_cycles_fullscreen = true,
  },
})
