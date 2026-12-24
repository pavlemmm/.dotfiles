local dms = require("actions/dms")
local path = os.getenv("HYPREXPO_PLUGIN")
if not path or path == "" then return dms("hypr toggleOverview") end

-- Hyprland loads declared plugins after the first configuration pass.
hl.plugin.load(path)
local loaded = false
for _, plugin in ipairs(hl.get_loaded_plugins()) do
  if plugin.name == "hyprexpo" then loaded = true end
end
if not loaded then return dms("hypr toggleOverview") end

hl.config({
  plugin = {
    hyprexpo = {
      overview_mode = "grid",
      columns = 5,
      rows = 2,
      workspace_method = "first 1",
      cross_monitor = 1,
      label_enable = 1,
      keynav_enable = 1,
      number_key_mode = "passthrough",
    },
  },
})

local function toggle()
  hl.plugin.hyprexpo.expo("toggle")
end

hl.define_submap("hyprexpo", function()
  hl.bind("SUPER + O", toggle)
  hl.bind("Escape", function() hl.plugin.hyprexpo.expo("cancel") end)
  for i = 1, 10 do
    hl.bind(tostring(i % 10), function() hl.plugin.hyprexpo.kb_selectn(i) end)
  end
end)

return toggle
