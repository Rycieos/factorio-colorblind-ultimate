require("scripts.utils")

local SpaceAgePrototypes = require("data.space-age.prototypes")

---@type Prototypes
local prototypes = {
  ["selene-personal-laser-defense-equipment-mk2"] = {
    type = "item",
    icon_overlay = "tier-2",
  },
  ["selene-laser-turret-mk2"] = {
    type = "item",
    icon_overlay = "tier-2",
  },
  ["aluminium-plate"] = {
    type = "item",
    text_overlay = "Al",
  },
  ["molten-aluminium"] = {
    type = "fluid",
    icon_overlay_from = { "item", "aluminium-plate" },
    text_overlay = "Al",
    localised_name = { "fluid-name.molten-aluminium" },
  },
  ["anorthite"] = {
    type = "item",
    icon_overlay_from = { "item", "aluminium-plate" },
    text_overlay = "Al",
  },
  ["ilmenite"] = {
    type = "item",
    icon_overlay_from = { "item", "titanium-plate" },
    text_overlay = "T",
  },
  ["lunar-ice-ore"] = {
    type = "item",
    icon_overlay_from = { "item", "ice" },
    text_overlay = "I",
  },
  ["helium-3"] = {
    type = "item",
    text_overlay = "He",
  },
  ["selene-lunar-science-pack"] = {
    type = "item",
    icon_overlay_from = { "item", "mirror-panel" },
    text_overlay = "Lu",
  },
  ["selene-lunar-fusion-power-cell"] = table_merge(SpaceAgePrototypes["fusion-power-cell"], {
    type = "recipe",
    config_from = "fusion-power-cell",
  }),
}

return prototypes
