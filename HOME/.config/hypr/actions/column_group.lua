-- Hyprland scrolling exposes one window per row, in top-to-bottom order.
local function column(window)
  local layout = window.layout
  return layout and layout.column
end

local function groupRows(rows, active)
  -- Don't merge an existing tab group into another one.
  for _, window in ipairs(rows) do
    if window.group then return end
  end

  hl.dispatch(hl.dsp.group.toggle())
  local group = active.group
  if not group or group.locked or group.denied then return end

  local selected = 1
  for i, window in ipairs(rows) do
    if window == active then
      selected = i
    else
      -- Insert earlier rows before the active window, later rows after it.
      group:add(window, i)
    end
  end
  if group.size > 1 then
    hl.dispatch(hl.dsp.group.active({ window = group.current, index = selected }))
    hl.dispatch(hl.dsp.focus({ window = active }))
  end
end

local function restoreRows(group, active)
  if group.locked or group.denied then return end
  local members = group.members
  local first = members[1]
  if #members > 1 then
    hl.dispatch(hl.dsp.group.active({ index = 1 }))
  end

  -- Removing a tab creates a new column after the focused one. Consume
  -- only that exact window, keeping the original column and its width.
  for i = 2, #members do
    if hl.get_active_window() ~= first then return end
    local window = members[i]
    group:remove(window)
    local base, nextCol = column(first), column(window)
    if not base or not nextCol or nextCol.index ~= base.index + 1
      or #nextCol.windows ~= 1 or nextCol.windows[1] ~= window
      or hl.get_active_window() ~= first then return end
    hl.dispatch(hl.dsp.layout("consume"))
  end
  if group.size == 1 then group:remove(first) end
  hl.dispatch(hl.dsp.focus({ window = active }))
end

return function()
  local active = hl.get_active_window()
  if not active or active.floating or active.fullscreen ~= 0 then return end
  local col = column(active)
  if not col then return end
  if active.group then
    restoreRows(active.group, active)
  else
    groupRows(col.windows, active)
  end
end
