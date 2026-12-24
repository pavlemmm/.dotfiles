local prog = require("modules/programs")
local toggleColumn = require("actions/column_group")
local focus = require("actions/focus")
local window = require("actions/window")
local moveToWorkspace = require("actions/move_to_workspace")
local dms = require("actions/dms")
local overview = require("actions/overview")

local mainMod = "SUPER"

-- Launchers
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(prog.terminal))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(prog.browser))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(prog.fileManager))

-- Dux Modular Shell
hl.bind(mainMod .. " + A", dms("launcher toggle"))
hl.bind(mainMod .. " + O", overview)
hl.bind(mainMod .. " + T", dms("night toggle"))
hl.bind(mainMod .. " + V", dms("clipboard toggle"))
hl.bind(mainMod .. " + ESCAPE", dms("powermenu toggle"))
hl.bind(mainMod .. " + SEMICOLON", dms("control-center toggle"))

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd("dms screenshot"))                   -- selection
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("dms screenshot full"))      -- monitor
hl.bind("CTRL + Print", hl.dsp.exec_cmd("dms screenshot window"))     -- window
hl.bind(mainMod .. " + Print", hl.dsp.exec_cmd("dms screenshot all")) -- all monitors

-- Media/Volume
hl.bind("XF86AudioMicMute", dms("audio micmute"))
hl.bind(mainMod .. " + M", dms("audio micmute"))
hl.bind("XF86AudioRaiseVolume", dms("audio increment 5"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", dms("audio decrement 5"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", dms("audio mute"), { locked = true })
hl.bind("XF86AudioPlay", dms("mpris playPause"), { locked = true })

-- Window Controls
hl.bind(mainMod .. " + TAB", toggleColumn)
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Floating
hl.bind(mainMod .. " + G", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + R", focus.toggleFloating)

-- Workspace navigation
hl.bind(mainMod .. " + D", hl.dsp.focus({ workspace = "+1" }))
hl.bind(mainMod .. " + F", hl.dsp.focus({ workspace = "-1" }))

hl.bind(mainMod .. " + SHIFT + D", moveToWorkspace("+1"))
hl.bind(mainMod .. " + SHIFT + F", moveToWorkspace("-1"))

for i = 1, 10 do
  local key = i % 10
  hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scrolling Layout
hl.bind(mainMod .. " + bracketleft", hl.dsp.window.move({ direction = "l", group_aware = true }))
hl.bind(mainMod .. " + bracketright", hl.dsp.window.move({ direction = "r", group_aware = true }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + J", focus.down)
hl.bind(mainMod .. " + K", focus.up)
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + N", hl.dsp.layout("fit visible")) -- fit all visible windows, used for fast 50/50
-- hl.bind(mainMod .. " + N", hl.dsp.layout("fit expand"))
window.bindMove(mainMod .. " + SHIFT + H", -1, 0, hl.dsp.layout("swapcol l"))
window.bindMove(mainMod .. " + SHIFT + J", 0, 1, hl.dsp.window.move({ direction = "d" }))
window.bindMove(mainMod .. " + SHIFT + K", 0, -1, hl.dsp.window.move({ direction = "u" }))
window.bindMove(mainMod .. " + SHIFT + L", 1, 0, hl.dsp.layout("swapcol r"))

-- Width with Super, height with Super + Shift
window.bindResize(mainMod, "EQUAL", 1)
window.bindResize(mainMod, "MINUS", -1)

hl.bind(mainMod .. " + SPACE", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + I", hl.dsp.layout("center"))

hl.bind(mainMod .. " + I", focus.toggleCenter)

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Touchpad controls
hl.gesture({ fingers = 3, direction = "horizontal", action = "scroll_move" })
hl.gesture({ fingers = 4, direction = "vertical", action = "workspace" })
