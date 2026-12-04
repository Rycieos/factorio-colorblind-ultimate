require("scripts.config")
require("scripts.fluids")
require("scripts.updates")
require("scripts.utils")

local prototypes = require("data.planet-muluna.prototypes")
apply_prototypes(prototypes)

if config_prototype_enabled("copper-cable") or prototypes["molten-aluminum"].enabled then
  replace_casting_recipe("aluminum-cable")
end

if config_prototype_enabled("crude-oil") then
  local recipe = data:get("recipe", "crude-oil-from-tar")
  if recipe then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, get_and_shift_fluid_icons("crude-oil", { -8, 8 }, 0.55))
    overlay_icon(recipe, get_and_shift_fluid_icons("crude-oil", { 8, 8 }, 0.55))
    overlay_icon(recipe, get_and_shift_fluid_icons("tar", { 0, -4.5 }, 0.6))
  end
end
