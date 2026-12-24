-- Scrolling exposes each row as a window or the selected tab of a group.
local toggle = hl.dsp.group.toggle()
local consume = hl.dsp.layout("consume")
local selectFirst = hl.dsp.group.active({ index = 1 })

local function column(window)
  local layout = window.layout
  return layout and layout.column
end

local function collapse(rows, active)
  -- Keep the focused row as the anchor. Hyprland can merge entire groups.
  for _, row in ipairs(rows) do
    local group = row.group
    if group and (group.locked or group.denied) then return end
  end

  if not active.group then hl.dispatch(toggle) end
  local group = active.group
  if not group or group.locked or group.denied then return end

  local index = 1
  for _, row in ipairs(rows) do
    if row == active then
      index = group.size + 1
    else
      local count = row.group and row.group.size or 1
      group:add(row, index)
      index = index + count
    end
  end
  for i, tab in ipairs(group.members) do
    if tab == active then
      hl.dispatch(hl.dsp.group.active({ window = group.current, index = i }))
      break
    end
  end
  hl.dispatch(hl.dsp.focus({ window = active }))
end

local function expand(group, active, index)
  if group.locked or group.denied then return end
  local members = group.members
  hl.dispatch(selectFirst)
  local first = members[1]

  -- Detached tabs land immediately to the right of the focused group.
  -- Consume only the verified tab, never an unrelated neighbouring column.
  for i = 2, #members do
    if hl.get_active_window() ~= first then return end
    local tab = members[i]
    group:remove(tab)
    local nextCol = column(tab)
    if not nextCol or nextCol.index ~= index + 1 or #nextCol.windows ~= 1
      or nextCol.windows[1] ~= tab or hl.get_active_window() ~= first then return end
    hl.dispatch(consume)
  end
  if group.size == 1 then hl.dispatch(toggle) end
  hl.dispatch(hl.dsp.focus({ window = active }))
end

return function()
  local active = hl.get_active_window()
  if not active then return end
  local col = column(active)
  local group = active.group
  if not col or (#col.windows == 1 and (not group or group.size == 1)) then
    hl.dispatch(toggle)
  elseif active.fullscreen == 0 then
    if #col.windows > 1 then
      collapse(col.windows, active)
    elseif group then
      expand(group, active, col.index)
    end
  end
end
