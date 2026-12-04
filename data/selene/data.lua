require("scripts.config")
require("scripts.updates")

local prototypes = require("data.selene.prototypes")
apply_prototypes(prototypes)

-- Compatability
-- Work around bug.
if config_prototype_enabled("agricultural-science-pack") then
  local source = data:get("item", "agricultural-science-pack")
  local proto = data:get("item", "selene-canned-agricultural-science-pack")
  if source and proto then
    local icons = create_overlay_from_icons(icons_from_obj(source), { -6, 5 }, 0.6)
    replace_icons(proto, { proto.icons[1], table.unpack(icons) })
  end
  proto = data:get("recipe", "selene-uncanned-agricultural-science-pack")
  if source and proto then
    local icons = create_overlay_from_icons(icons_from_obj(source), { -5, 5 }, 0.5)
    replace_icons(proto, { proto.icons[1], table.unpack(icons) })
  end
end
