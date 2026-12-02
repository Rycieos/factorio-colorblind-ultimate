-- Compatability
-- Work around bug.
if config_prototype_enabled("agricultural-science-pack") then
  local source = data:get("item", "agricultural-science-pack")
  local proto = data:get("recipe", "maraxsis-vitamin-infused-agricultural-science")
  if source and proto and proto.icons then
    local icons = icons_from_obj(source)
    table.insert(icons, proto.icons[2])
    replace_icons(proto, icons)
  end
end

if config_prototype_enabled("promethium-science-pack") then
  local source = data:get("item", "promethium-science-pack")
  if source then
    local i = 1
    while true do
      local proto = data:get("recipe", "maraxsis-vitamin-infused-promethium-science-" .. i)
      if proto and proto.icons then
        local icons = icons_from_obj(source)
        table.insert(icons, proto.icons[2])
        replace_icons(proto, icons)
      else
        break
      end
      i = i + 1
    end
  end
end
