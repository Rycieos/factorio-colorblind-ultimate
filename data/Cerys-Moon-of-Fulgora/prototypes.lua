require("scripts.utils")

local BasePrototypes = require("data.base.prototypes")
local SpaceAgePrototypes = require("data.space-age.prototypes")

---@type Prototypes
local prototypes = {
  ["plutonium-238"] = {
    type = "item",
    icon_overlay = "nuclear",
    text_overlay = "P",
  },
  ["cerys-hydrogen-bomb"] = {
    type = "ammo",
    icon_overlay_from = { "item", "plutonium-238" },
    text_overlay = "H",
  },
  ["plutonium-rounds-magazine"] = {
    type = "ammo",
    icon_overlay_from = { "item", "plutonium-238" },
    text_overlay = "P",
  },
  ["mixed-oxide-reactor-equipment"] = {
    type = "item",
    icon_overlay = "tier-2",
    text_overlay = "O",
  },
  ["cerys-radiation-proof-inserter"] = {
    type = "inserter",
    is_entity = true,
    icon_overlay = "nuclear",
    text_overlay = "R",
  },
  ["cerys-overclock-module"] = table_merge(BasePrototypes["speed-module"], {
    config_from = "speed-module",
    nested_prototypes = {},
  }),
  ["cerys-radioactive-module-charged"] = table_merge(BasePrototypes["productivity-module"], {
    config_from = "productivity-module",
    nested_prototypes = {
      { "module", "cerys-radioactive-module-decayed" },
      { "recipe", "cerys-radioactive-module-recharging" },
    },
  }),
  ["mixed-oxide-waste-solution"] = {
    type = "fluid",
    icon_overlay_from = { "item", "plutonium-239" },
    text_overlay = "O",
    localised_name = { "fluid-name.mixed-oxide-waste-solution" },
  },
  ["cerys-mixed-oxide-reactor"] = {
    type = "item",
    icon_overlay_from = { "item", "plutonium-239" },
    text_overlay = "O",
  },
  ["mixed-oxide-fuel-cell"] = {
    type = "item",
    icon_overlay_from = { "item", "plutonium-239" },
    text_overlay = "O",
    nested_prototypes = {

      { "item", "depleted-mixed-oxide-fuel-cell" },
    },
  },
  ["plutonium-fuel"] = {
    type = "item",
    icon_overlay_from = { "item", "plutonium-238" },
    text_overlay = "P",
  },
  ["methane-ice"] = {
    type = "item",
    icon_overlay_from = { "fluid", "methane" },
    text_overlay = "M",
  },
  ["cerys-nitrogen-rich-minerals"] = {
    type = "item",
    text_overlay = "N",
  },
  ["cerys-space-science-pack-from-methane-ice"] = table_merge(SpaceAgePrototypes["space-science-pack"], {
    type = "recipe",
    icon_overlay_from = { "item", "methane-ice" },
    nested_prototypes = {},
  }),
}

return prototypes
