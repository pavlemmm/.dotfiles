local focus = {}

local function rowOrTab(direction, tab)
  local row = hl.dsp.focus({ direction = direction })
  return function()
    local window = hl.get_active_window()
    local group = window and window.group
    if not group then
      hl.dispatch(row)
    elseif group.size > 1 then
      hl.dispatch(tab)
    end
  end
end

focus.down = rowOrTab("d", hl.dsp.group.next())
focus.up = rowOrTab("u", hl.dsp.group.prev())

local floating = hl.dsp.window.cycle_next({ floating = true, tiled = false })
local tiled = hl.dsp.window.cycle_next({ floating = false, tiled = true })

function focus.toggleFloating()
  local window = hl.get_active_window()
  if window then hl.dispatch(window.floating and tiled or floating) end
end

local center = hl.dsp.layout("center")

function focus.toggleCenter()
  local enable = hl.get_config("scrolling.focus_fit_method") ~= 0
  hl.config({ scrolling = { focus_fit_method = enable and 0 or 1 } })
  if enable then hl.dispatch(center) end
end

return focus
