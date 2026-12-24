local focus = {}

local function focusRowOrTab(direction, tab)
  return function()
    local window = hl.get_active_window()
    if window and window.group then
      if window.group.size > 1 then hl.dispatch(tab) end
    else
      hl.dispatch(hl.dsp.focus({ direction = direction }))
    end
  end
end

focus.down = focusRowOrTab("d", hl.dsp.group.next())
focus.up = focusRowOrTab("u", hl.dsp.group.prev())

function focus.toggleFloating()
  local window = hl.get_active_window()
  if not window then return end

  hl.dispatch(hl.dsp.window.cycle_next({
    floating = not window.floating,
    tiled = window.floating,
  }))
end

local centerFocus = true

function focus.toggleCenter()
  centerFocus = not centerFocus
  hl.config({ scrolling = { focus_fit_method = centerFocus and 0 or 1 } })
  if centerFocus then
    hl.dispatch(hl.dsp.layout("center"))
  end
end

return focus
