require("scripts.config")
require("scripts.icon_overlays")
require("scripts.updates")

local prototypes = require("data.skewer_planet_vesta.prototypes")
apply_prototypes(prototypes)

if config_prototype_enabled("water") or prototypes["ske_heavy_water"].enabled then
  local recipe = data:get("recipe", "ske_heavy_water")
  if recipe then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, get_and_shift_fluid_icons("water", { 8, -8 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("hydrogen-sulfide", { -8, -8 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("ske_heavy_water", { 0, 6 }, 0.75))
  end
end

if config_prototype_enabled("water") then
  local recipe = data:get("recipe", "ske_h2o")
  if recipe then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, get_and_shift_fluid_icons("water", { 0, 6 }, 0.75))
    overlay_icon(recipe, get_and_shift_fluid_icons("hydrogen", { -8, -8 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("oxygen", { 8, -8 }, 0.5))
  end
  recipe = data:get("recipe", "ske_algea_water")
  if recipe then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, get_and_shift_fluid_icons("water", { 8, -8 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("carbon-dioxide", { -8, -8 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("ske_algea_water", { 0, 6 }, 0.75))
  end
  recipe = data:get("recipe", "ske_algea_filter_cleaning")
  if recipe then
    local filter = data:get("item", "ske_water_filter")
    if filter then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(filter), { 0, 4 }, 0.8)))
      overlay_icon(recipe, get_and_shift_fluid_icons("water", { 0, -7 }, 0.6))
    end
  end
end

if config_prototype_enabled("sulfuric-acid") then
  local recipe = data:get("recipe", "vesta-sulfur")
  if recipe then
    replace_icon(recipe, EmptyIcon)
    overlay_icon(recipe, get_and_shift_fluid_icons("hydrogen-sulfide", { -6, -6 }, 0.6))
    overlay_icon(recipe, get_and_shift_fluid_icons("oxygen", { 6, -6 }, 0.5))
    overlay_icon(recipe, get_and_shift_fluid_icons("sulfuric-acid", { 0, 4 }, 0.75))
  end
end

if config_prototype_enabled("iron-plate") then
  local iron = data:get("item", "iron-plate")
  if iron then
    iron = create_overlay_from_icons(icons_from_obj(iron), { 0, 5 }, 1)
    local recipe = data:get("recipe", "ske_algea_iron_extraction")
    if recipe then
      local algea = data:get("item", "ske_algea_clump_iron")
      if algea then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(iron))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(algea), secondary_shift, 0.5)))
      end
    end
    recipe = data:get("recipe", "ske_cf_iron_hyd")
    if recipe then
      local hydrogen = data:get("fluid", "hydrogen")
      if hydrogen then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(iron))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(hydrogen), secondary_shift, 0.5)))
      end
    end
    recipe = data:get("recipe", "ske_cf_iron_oxy")
    if recipe then
      local oxygen = data:get("fluid", "oxygen")
      if oxygen then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(iron))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(oxygen), secondary_shift, 0.5)))
      end
    end
  end
end

if config_prototype_enabled("copper-plate") then
  local copper = data:get("item", "copper-plate")
  if copper then
    copper = create_overlay_from_icons(icons_from_obj(copper), { 0, 5 }, 1)
    local recipe = data:get("recipe", "ske_algea_copper_extraction")
    if recipe then
      local algea = data:get("item", "ske_algea_clump_copper")
      if algea then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(copper))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(algea), secondary_shift, 0.5)))
      end
    end
    recipe = data:get("recipe", "ske_cf_copper_hyd")
    if recipe then
      local hydrogen = data:get("fluid", "hydrogen")
      if hydrogen then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(copper))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(hydrogen), secondary_shift, 0.5)))
      end
    end
    recipe = data:get("recipe", "ske_cf_copper_oxy")
    if recipe then
      local oxygen = data:get("fluid", "oxygen")
      if oxygen then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(copper))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(oxygen), secondary_shift, 0.5)))
      end
    end
  end
end
