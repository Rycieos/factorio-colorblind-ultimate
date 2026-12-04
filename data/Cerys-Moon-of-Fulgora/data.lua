require("scripts.config")
require("scripts.updates")
require("scripts.utils")

local prototypes = require("data.Cerys-Moon-of-Fulgora.prototypes")
apply_prototypes(prototypes)

if prototypes["mixed-oxide-fuel-cell"].enabled or prototypes["mixed-oxide-waste-solution"].enabled then
  local recipe = data:get("recipe", "mixed-oxide-cell-reprocessing")
  local cell = data:get("item", "depleted-mixed-oxide-fuel-cell")
  if recipe and cell then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(cell), { -8, -6 }, 0.5)))
    overlay_icon(recipe, get_and_shift_fluid_icons("nitric-acid", { 8, -6 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("mixed-oxide-waste-solution", { 0, 6 }, 0.7))
  end
end

if prototypes["plutonium-238"].enabled or prototypes["mixed-oxide-waste-solution"].enabled then
  local recipe = data:get("recipe", "mixed-oxide-waste-centrifuging")
  local uranium_238 = data:get("item", "uranium-238")
  local plutonium_238 = data:get("item", "plutonium-238")
  local plutonium_239 = data:get("item", "plutonium-239")
  if recipe and uranium_238 and plutonium_238 and plutonium_239 then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(uranium_238), { -9, 12 }, 0.4)))
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(plutonium_238), { 9, 12 }, 0.4)))
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(plutonium_239), { 0, 12 }, 0.4)))
    overlay_icon(recipe, get_and_shift_fluid_icons("mixed-oxide-waste-solution", { 0, -5 }, 0.7))
  end
end

if config_prototype_enabled("lubricant") or config_prototype_enabled("light-oil") then
  local recipe = data:get("recipe", "cerys-lubricant-synthesis")
  local lithium = data:get("item", "lithium")
  if recipe and lithium then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(lithium), { -8, -6 }, 0.5)))
    overlay_icon(recipe, get_and_shift_fluid_icons("light-oil", { 8, -6 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("lubricant", { 0, 6 }, 0.7))
  end
end
