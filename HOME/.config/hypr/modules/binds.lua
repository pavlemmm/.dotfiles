local prog = require("modules/programs")
local mainMod = "SUPER"

-- Launchers
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(prog.terminal))
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(prog.browser))

-- Noctalia Shell IPC
local function noctalia(cmd)
  return "noctalia msg " .. cmd
end

-- Launchers
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctalia("panel-toggle launcher")))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(noctalia("nightlight-toggle")))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctalia("panel-toggle clipboard")))
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd(noctalia("panel-toggle session")))
hl.bind(mainMod .. " + SEMICOLON", hl.dsp.exec_cmd(noctalia("panel-toggle control-center")))
hl.bind(mainMod .. " + PERIOD", hl.dsp.exec_cmd(noctalia("panel-toggle launcher /emo")))

-- Media/Volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctalia("volume-up")), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctalia("volume-down")), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(noctalia("volume-mute")), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(noctalia("media toggle")), { locked = true })

-- Window Controls
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + SPACE", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.float({ action = "toggle" }))

-- Workspace navigation
for i = 1, 9 do
  hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Scrolling Layout
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.layout("swapcol l"))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.layout("swapcol r"))
hl.bind(mainMod .. " + SPACE", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + EQUAL", hl.dsp.layout("colresize +conf"))
hl.bind(mainMod .. " + MINUS", hl.dsp.layout("colresize -conf"))
hl.bind(mainMod .. " + I", hl.dsp.layout("center"))

local centerFocus = true
hl.bind(mainMod .. " + CTRL + I", function()
  centerFocus = not centerFocus
  hl.config({ scrolling = { focus_fit_method = centerFocus and 0 or 1 } })
  if centerFocus then
    hl.dispatch(hl.dsp.layout("center"))
  end
end)

-- HyprExpo is optional and must be loaded separately.
for _, plugin in ipairs(hl.get_loaded_plugins()) do
  if plugin.name == "hyprexpo" then
    local expo = hl.plugin.hyprexpo
    hl.bind(mainMod .. " + O", function() expo.expo("toggle") end)
    expo.gesture({ fingers = 3, direction = "up", action = "expo" })
    expo.gesture({ fingers = 3, direction = "down", action = "cancel" })
    break
  end
end

-- Mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
