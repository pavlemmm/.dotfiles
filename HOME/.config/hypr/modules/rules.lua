hl.window_rule({
  name = "round-floating-windows",
  match = { float = true, fullscreen = false },
  rounding = 12,
})

-- Prevent applications from maximizing themselves
hl.window_rule({
  name = "suppress-maximize-events",
  match = { class = ".*" },
  suppress_event = "maximize",
})

-- Prevent temporary XWayland drag windows from stealing focus
hl.window_rule({
  name = "fix-xwayland-drags",
  match = {
    class = "^$",
    title = "^$",
    xwayland = true,
    float = true,
    fullscreen = false,
    pin = false,
  },
  no_focus = true,
})
