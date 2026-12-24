local step = 100
local window = {}

-- Repeat pixel adjustments without repeating tiled swaps or width presets.
local function bindByMode(keys, tiled, floating)
  hl.bind(keys, function()
    local active = hl.get_active_window()
    if active and not active.floating then hl.dispatch(tiled) end
  end)
  hl.bind(keys, function()
    local active = hl.get_active_window()
    if active and active.floating then hl.dispatch(floating) end
  end, { repeating = true })
end

function window.bindMove(keys, dx, dy, tiled)
  bindByMode(keys, tiled, hl.dsp.window.move({ x = dx * step, y = dy * step, relative = true }))
end

function window.bindResize(mod, key, sign)
  local width = hl.dsp.window.resize({ x = sign * step, y = 0, relative = true })
  local preset = hl.dsp.layout(sign > 0 and "colresize +conf" or "colresize -conf")
  bindByMode(mod .. " + " .. key, preset, width)

  -- Hyprland resizes the active row or floating window directly.
  local height = hl.dsp.window.resize({ x = 0, y = sign * step, relative = true })
  hl.bind(mod .. " + SHIFT + " .. key, height, { repeating = true })
end

return window
