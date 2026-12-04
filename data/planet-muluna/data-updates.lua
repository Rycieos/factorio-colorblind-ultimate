local tree = data:get("item", "muluna-sapling")
if tree then
  tree = icons_from_obj(tree)
  local water = data:get("fluid", "water")
  local fluorokeytone = data:get("fluid", "fluoroketone-cold")
  local yumako = data:get("capsule", "yumako-seedless")
  local jellynut = data:get("capsule", "jellynut-seedless")

  if config_prototype_enabled("water") then
    local recipe = data:get("recipe", "muluna-tree-growth-greenhouse-water-saving")
    if water and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(tree, { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(water), { 5, -5 }, 0.7)))
    end
    recipe = data:get("recipe", "muluna-tree-growth-greenhouse-water-saving-nutrients")
    if water and recipe then
      local ingredient = data:get("item", "nutrients")
      if ingredient then
        replace_icon(recipe, EmptyIcon)
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(water), { -5, -5 }, 0.7)))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(tree, { -5, 5 }, 0.7)))
        overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(ingredient), { 5, -5 }, 0.7)))
      end
    end
  end
  if config_prototype_enabled("fluoroketone-cold") then
    local recipe = data:get("recipe", "muluna-tree-growth-greenhouse-vulcanus")
    local ingredient = data:get("fluid", "carbon-dioxide")
    if fluorokeytone and ingredient and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(ingredient), { -5, -5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(tree, { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(fluorokeytone), { 5, -5 }, 0.7)))
    end
    recipe = data:get("recipe", "muluna-greenhouse-growth-yumako")
    if fluorokeytone and yumako and ingredient and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(ingredient), { -5, -5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(yumako), { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(fluorokeytone), { 5, -5 }, 0.7)))
    end
    recipe = data:get("recipe", "muluna-greenhouse-growth-jellynut")
    if fluorokeytone and jellynut and ingredient and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(ingredient), { -5, -5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(jellynut), { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(fluorokeytone), { 5, -5 }, 0.7)))
    end
  end
  if config_prototype_enabled("water") or config_prototype_enabled("fluoroketone-cold") then
    local recipe = data:get("recipe", "muluna-tree-growth-greenhouse-water-saving-vulcanus")
    if water and fluorokeytone and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(water), { -5, -5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(tree, { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(fluorokeytone), { 5, -5 }, 0.7)))
    end
    recipe = data:get("recipe", "muluna-greenhouse-growth-water-saving-yumako")
    if water and fluorokeytone and yumako and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(water), { -5, -5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(yumako), { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(fluorokeytone), { 5, -5 }, 0.7)))
    end
    recipe = data:get("recipe", "muluna-greenhouse-growth-water-saving-jellynut")
    if water and fluorokeytone and jellynut and recipe then
      replace_icon(recipe, EmptyIcon)
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(water), { -5, -5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(jellynut), { -5, 5 }, 0.7)))
      overlay_icon(recipe, table.unpack(create_overlay_from_icons(icons_from_obj(fluorokeytone), { 5, -5 }, 0.7)))
    end
  end
end

-- Compatability
-- Work around bug.
if config_prototype_enabled("fluoroketone-cold") then
  local source = data:get("fluid", "fluoroketone-cold")
  local proto = data:get("technology", "muluna-fertilized-greenhouses-vulcanus")
  if source and proto then
    local icons = create_overlay_from_icons(icons_from_obj(source), { 45, 45 }, 0.75)
    replace_icons(proto, { proto.icons[1], table.unpack(icons) })
  end
end

-- This one is especially dumb: https://github.com/nicholasgower/planet-muluna/blob/876054522fc23a13a39f774a6c53d3be9b126ddc/data-updates.lua#L471
if config_prototype_enabled("space-science-pack") then
  require("scripts.updates")
  local sa_prototypes = require("data.space-age.prototypes")
  apply_prototypes({ ["space-science-pack"] = sa_prototypes["space-science-pack"] })
end
