require("scripts.config")
require("scripts.icons")
require("scripts.updates")
require("scripts.utils")

local prototypes = require("data.rubia.prototypes")
apply_prototypes(prototypes)

if prototypes["rubia-bacterial-sludge"].enabled then
  local recipe = data:get("recipe", "rubia-nutrients-from-sludge")
  local nutrients = data:get("item", "nutrients")
  if recipe and nutrients then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, get_and_shift_fluid_icons("rubia-bacterial-sludge", { -6, -4 }, 0.75))
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(nutrients), { 4, 4 }, 0.75)))
  end
end

if config_prototype_enabled("piercing-rounds-magazine") then
  local recipe = data:get("recipe", "biorecycle-bacteria-B-cupric-scrap")
  local magazine = data:get("ammo", "piercing-rounds-magazine")
  local rail = data:get("rail-planner", "rail")
  if recipe and magazine and rail then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(rail), { 5, 5 }, 0.7)))
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(magazine), { -5, -5 }, 0.7)))
  end
end

if config_prototype_enabled("advanced-circuit") or config_prototype_enabled("light-oil") then
  local recipe = data:get("recipe", "biorecycle-bacteria-B-processing-unit")
  local circuit = data:get("item", "advanced-circuit")
  if recipe and circuit then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(circuit), { -5, -5 }, 0.7)))
    overlay_icon(recipe, get_and_shift_fluid_icons("light-oil", { 5, 5 }, 0.7))
  end
end

if config_prototype_enabled("processing-unit") then
  local recipe = data:get("recipe", "biorecycle-bacteria-A-cupric-scrap")
  local circuit = data:get("item", "processing-unit")
  local engine = data:get("item", "engine-unit")
  if recipe and circuit and engine then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(circuit), { -5, -5 }, 0.7)))
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(engine), { 5, 5 }, 0.7)))
  end
end

if config_prototype_enabled("copper-plate") then
  local recipe = data:get("recipe", "biorecycle-bacteria-AB-elec-engine")
  local copper = data:get("item", "copper-plate")
  local engine = data:get("item", "electric-engine-unit")
  if recipe and copper and engine then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(engine), { -5, -5 }, 0.7)))
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(copper), { 5, 5 }, 0.7)))
  end
end

if config_prototype_enabled("lubricant") then
  local recipe = data:get("recipe", "biorecycle-bacteria-B-ferric-scrap")
  local battery = data:get("item", "battery")
  if recipe and battery then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(battery), { -5, -5 }, 0.7)))
    overlay_icon(recipe, get_and_shift_fluid_icons("light-oil", { 5, 5 }, 0.7))
  end
end
