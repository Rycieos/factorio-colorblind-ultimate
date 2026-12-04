require("scripts.utils")

-- Get the startup config value for the specified name, or false if it does not
-- exist.
---@param name string
---@return int32 | double | boolean | string | Color
function config(name)
  local setting = settings.startup[config_name(name)]
  return setting and setting.value
end

-- Return true if the config value built from a prototype has any of its options enabled.
---@param name string
---@return boolean
function config_prototype_enabled(name)
  if config(name .. "-icon-replacement") or config(name .. "-sprite-replacement") then
    return true
  end
  local icon = config(name .. "-icon-overlay")
  if icon and icon ~= Options.none then
    return true
  end
  local sprite = config(name .. "-sprite-overlay")
  if sprite and sprite ~= Options.none then
    return true
  end
  return false
end

-- Get the player specific runtime config value for the specified name, or false
-- if it does not exist.
---@param player LuaPlayer
---@param name string
---@return int32 | double | boolean | string | Color
function player_config(player, name)
  local setting = player.mod_settings[config_name(name)]
  return setting and setting.value
end

---@type double
---@diagnostic disable-next-line: assign-type-mismatch
IconScale = config("scale")
