-- Scrolling exposes each row as a window or the selected tab of a group.
local toggle = hl.dsp.group.toggle()
local consume = hl.dsp.layout("consume")
local selectFirst = hl.dsp.group.active({ index = 1 })

local function column(window)
  local layout = window.layout
  return layout and layout.column
end

local function focus(window)
  hl.dispatch(hl.dsp.focus({ window = window }))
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
  focus(active)
  return group
end

-- Detaching from the end leaves the tabs in left-to-right order.
local function split(group)
  local members = group.members
  if #members > 1 then hl.dispatch(selectFirst) end
  for i = #members, 2, -1 do group:remove(members[i]) end
  hl.dispatch(toggle)
  return members
end

local function stack(rows)
  local first = rows[1]
  focus(first)
  local col = column(first)
  for i = 2, #rows do
    -- Never consume a neighbouring column unless it contains exactly our row.
    local nextCol = column(rows[i])
    if not col or not nextCol or nextCol.index ~= col.index + 1
      or #nextCol.windows ~= 1 or nextCol.windows[1] ~= rows[i]
      or hl.get_active_window() ~= first then return end
    hl.dispatch(consume)
  end
end

local function workspaceColumns(workspace)
  local columns = {}
  for _, window in ipairs(workspace:get_windows()) do
    if window.mapped and not window.floating and not window.hidden then
      local col = column(window)
      if col then columns[col.index + 1] = col.windows end
    end
  end
  return columns
end

-- Remember workspace-wide groups. A collapsed column also looks like a single row.
local saved = {}

local function restore(previous, members, active)
  if #members ~= #previous.members then return end
  for i, tab in ipairs(members) do
    if tab ~= previous.members[i] then return end
  end

  for _, rows in ipairs(previous.columns) do
    for i, row in ipairs(rows) do
      local tabs = previous.groups[row]
      if tabs then
        for _, tab in ipairs(tabs) do
          if tab == active then rows[i] = active end
        end
        focus(rows[i])
        collapse(tabs, rows[i])
      end
    end
    if #rows > 1 then stack(rows) end
  end
end

local function groupWorkspace(active, ws)
  local columns = workspaceColumns(ws)
  local rows, groups = {}, {}
  for _, windows in ipairs(columns) do
    for _, row in ipairs(windows) do
      rows[#rows + 1] = row
      if row.group then groups[row] = row.group.members end
    end
  end
  if #rows < 2 then return end

  local group = collapse(rows, active)
  if not group then return end
  local snapshot = { group = group }
  if #rows > #columns or next(groups) then
    snapshot.members, snapshot.columns, snapshot.groups = group.members, columns, groups
  end
  saved[ws.id] = snapshot
end

return function()
  local active = hl.get_active_window()
  if not active or active.floating or active.fullscreen ~= 0 then return end
  local col = column(active)
  if not col then return end

  local group, ws = active.group, active.workspace
  if #col.windows > 1 then
    collapse(col.windows, active)
  elseif not group then
    groupWorkspace(active, ws)
  elseif not group.locked and not group.denied then
    local previous = saved[ws.id]
    if previous and previous.group == group then
      saved[ws.id] = nil
      local members = split(group)
      if previous.members then restore(previous, members, active) end
    else
      stack(split(group))
    end
    focus(active)
  end
end
