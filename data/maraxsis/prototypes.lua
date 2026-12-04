require("scripts.utils")

---@type Prototypes
local prototypes = {
  ["maraxsis-supercritical-steam"] = {
    type = "fluid",
    icon_overlay_from = { "virtual-signal", "signal-thermometer-red" },
    text_overlay = "S",
    localised_name = { "fluid-name.maraxsis-supercritical-steam" },
  },
  ["hydraulic-science-pack"] = {
    type = "item",
    icon_overlay_from = { "item", "pipe" },
    text_overlay = "H",
    nested_prototypes = {
      { "recipe", "maraxsis-vitamin-infused-hydraulic-science" },
    },
  },
}

return prototypes
