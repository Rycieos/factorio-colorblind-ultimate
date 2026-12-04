require("scripts.config")
require("scripts.updates")

local prototypes = require("data.planet-crucible.prototypes")
apply_prototypes(prototypes)

local skarn = data:get("item", "planet-crucible-skarn")
if skarn then
  skarn = icons_from_obj(skarn)
  local iron = data:get("item", "iron-plate")
  local copper = data:get("item", "copper-plate")
  local stone = data:get("item", "stone-brick")

  if
    config_prototype_enabled("iron-plate")
    or config_prototype_enabled("copper-plate")
    or config_prototype_enabled("stone-brick")
  then
    local recipe = data:get("recipe", "planet-crucible-skarn-smelting-basic")
    if recipe and iron and copper and stone then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(iron), { -8, 6 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(copper), { 8, 6 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(stone), { 0, 8 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(skarn, { 0, -4 }, 0.7)))
    end
  end
  if config_prototype_enabled("iron-plate") or config_prototype_enabled("heavy-oil") then
    local recipe = data:get("recipe", "planet-crucible-skarn-processing-iron")
    if recipe and iron and copper and stone then
      iron = icons_from_obj(iron)
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(iron, { -8, 6 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(iron, { 8, 6 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(iron, { 0, 8 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(skarn, { 0, -4 }, 0.7)))
      overlay_icon(recipe, get_and_shift_fluid_icons("heavy-oil", { 8, -9 }, 0.35))
    end
  end
  if config_prototype_enabled("copper-plate") or config_prototype_enabled("water") then
    local recipe = data:get("recipe", "planet-crucible-skarn-processing-copper")
    if recipe and copper then
      copper = icons_from_obj(copper)
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(copper, { -8, 6 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(copper, { 8, 6 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(copper, { 0, 8 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(skarn, { 0, -4 }, 0.7)))
      overlay_icon(recipe, get_and_shift_fluid_icons("water", { 8, -9 }, 0.35))
    end
  end
  if prototypes["planet-crucible-hydraulic-fluid"].enabled then
    local recipe = data:get("recipe", "planet-crucible-skarn-processing-emery")
    local ingredient = data:get("item", "planet-crucible-emery")
    if recipe and ingredient then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(ingredient), { 0, 8 }, 0.5)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(skarn, { 0, -4 }, 0.7)))
      overlay_icon(recipe, get_and_shift_fluid_icons("planet-crucible-hydraulic-fluid", { 8, -9 }, 0.35))
    end
  end
end
