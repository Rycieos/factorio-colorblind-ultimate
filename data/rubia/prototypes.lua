require("scripts.utils")

local BasePrototypes = require("data.base.prototypes")
local SpaceAgePrototypes = require("data.space-age.prototypes")

---@type Prototypes
local prototypes = {
  ["rubia-long-bulk-inserter"] = {
    type = "inserter",
    is_entity = true,
    icon_overlay = "pushes",
    icon_overlay2 = "plus",
    text_overlay = "LH",
    text_overlay2 = "B",
  },
  ["rubia-long-stack-inserter"] = {
    type = "inserter",
    is_entity = true,
    icon_overlay = "pushes",
    icon_overlay2 = "stack",
    text_overlay = "LH",
    text_overlay2 = "S",
  },
  ["biorecycling-plant"] = {
    type = "assembling-machine",
    is_entity = true,
    icon_overlay_from = { "item", "biorecycling-science-pack" },
    text_overlay = "B",
    nested_prototypes = {
      { "recipe", "biorecycling-plant" },
    },
  },
  ["rubia-efficiency-module4"] = table_merge(BasePrototypes["efficiency-module"], {
    config_from = "efficiency-module",
    nested_prototypes = {},
  }),
  ["rubia-bacterial-sludge"] = {
    type = "fluid",
    icon_overlay_from = { "item", "rubia-bacteria-B" },
    text_overlay = "B",
    localised_name = { "fluid-name.rubia-bacterial-sludge" },
  },
  ["rubia-froth"] = {
    type = "fluid",
    text_overlay = "B",
    localised_name = { "fluid-name.rubia-froth" },
  },
  ["rubia-ferric-scrap"] = {
    type = "item",
    icon_overlay_from = { "item", "iron-plate" },
    text_overlay = "Fe",
  },
  ["rubia-cupric-scrap"] = {
    type = "item",
    icon_overlay_from = { "item", "copper-plate" },
    text_overlay = "Cu",
  },
  ["rubia-bio-utility-science-pack"] = table_merge(BasePrototypes["utility-science-pack"], {
    type = "recipe",
    config_from = "utility-science-pack",
  }),
  ["rubia-biofusion-promethium-science-pack"] = table_merge(SpaceAgePrototypes["promethium-science-pack"], {
    type = "recipe",
    config_from = "promethium-science-pack",
  }),
}

return prototypes
