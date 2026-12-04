require("scripts.utils")

---@type Prototypes
local prototypes = {
  ["crusher-2"] = {
    type = "assembling-machine",
    is_entity = true,
    icon_overlay = "tier-2",
    localised_name = { "", { "item-name.crusher" }, " 2" },
  },
  ["anorthite-chunk"] = {
    type = "item",
    icon_overlay_from = { "item", "alumina" },
    text_overlay = "A",
  },
  ["muluna-roboport-propellant"] = {
    type = "fluid",
    icon_overlay_from = { "item", "logistic-robot" },
    localised_name = { "fluid-name.muluna-roboport-propellant" },
    nested_prototypes = {
      { "recipe", "muluna-roboport-propellant" },
    },
  },
  ["molten-aluminum"] = {
    type = "fluid",
    icon_overlay_from = { "item", "aluminum-plate" },
    text_overlay = "Al",
    localised_name = { "fluid-name.molten-aluminum" },
  },
  ["cooled-steam"] = {
    type = "fluid",
    icon_overlay_from = { "virtual-signal", "signal-thermometer-blue" },
    text_overlay = "C",
    localised_name = { "fluid-name.cooled-steam" },
  },
  ["interstellar-science-pack"] = {
    type = "item",
    icon_overlay_from = { "fluid", "muluna-astronomical-data" },
    text_overlay = "I",
    nested_prototypes = {
      { "recipe", "interstellar-science-pack" },
    },
  },
  ["muluna-diffused-plastic"] = {
    type = "item",
    icon_overlay_from = { "fluid", "carbon-dioxide" },
    text_overlay = "D",
  },
}

return prototypes
