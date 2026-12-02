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
