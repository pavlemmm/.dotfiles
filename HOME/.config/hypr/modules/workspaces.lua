-- Layout
hl.config({
  general = {
    layout = "scrolling",
  },

  scrolling = {
    fullscreen_on_one_column = false,
    column_width = 0.667,
    focus_fit_method = 0, -- 0 centers the focused column, 1 fits it into view.
    follow_focus = 1,
    follow_min_visible = 0.4,
    explicit_column_widths = "0.333, 0.5, 0.667, 1.0",
    direction = "right",
  },

  dwindle = {
    preserve_split = true,
  },

  master = {
    new_status = "master",
    mfact = 0.5,
  },

  binds = {
    movefocus_cycles_groupfirst = true,
    movefocus_cycles_fullscreen = true,
  },
})
