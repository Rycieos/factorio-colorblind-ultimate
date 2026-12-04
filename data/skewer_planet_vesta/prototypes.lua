require("scripts.utils")

---@type Prototypes
local prototypes = {
  ["ske_heavy_solution"] = {
    type = "fluid",
    icon_overlay = "plus",
    text_overlay = "H",
    localised_name = { "fluid-name.ske_heavy_solution" },
  },
  ["ske_heavy_water"] = {
    type = "fluid",
    icon_overlay = "plus",
    text_overlay = "H2O",
    localised_name = { "fluid-name.ske_heavy_water" },
  },
  ["ske_hot_heavy_water"] = {
    type = "fluid",
    icon_overlay_from = { "virtual-signal", "signal-thermometer-red" },
    text_overlay = "H",
    localised_name = { "fluid-name.ske_hot_heavy_water" },
  },
  ["ske_crude_solution"] = {
    type = "fluid",
    icon_overlay_from = { "fluid", "methane" },
    localised_name = { "fluid-name.ske_crude_solution" },
  },
  ["ske_brine"] = {
    type = "fluid",
    text_overlay = "B",
    localised_name = { "fluid-name.ske_brine" },
  },
  ["ske_lithium"] = {
    type = "fluid",
    icon_overlay_from = { "item", "lithium-plate" },
    text_overlay = "Li",
    localised_name = { "fluid-name.ske_lithium" },
  },
  ["ske_hot_lithium"] = {
    type = "fluid",
    icon_overlay_from = { "virtual-signal", "signal-thermometer-red" },
    text_overlay = "H",
    localised_name = { "fluid-name.ske_hot_lithium" },
    nested_prototypes = {
      { "recipe", "ske_hot_lithium" },
    },
  },
  ["ske_dt_fuel"] = {
    type = "fluid",
    icon_overlay_from = { "fluid", "tritium" },
    text_overlay = "DT",
    localised_name = { "fluid-name.ske_dt_fuel" },
    nested_prototypes = {
      { "recipe", "ske_dt_fuel" },
    },
  },
  ["ske_supermagnetic"] = {
    type = "fluid",
    icon_overlay = "magnet",
    text_overlay = "M",
    localised_name = { "fluid-name.ske_supermagnetic" },
    nested_prototypes = {
      { "recipe", "ske_supermagnetic" },
    },
  },
  ["fluorofuel"] = {
    type = "fluid",
    icon_overlay_from = { "fluid", "oxygen" },
    text_overlay = "F",
    localised_name = { "fluid-name.fluorofuel" },
    nested_prototypes = {
      { "recipe", "fluorofuel" },
    },
  },
  ["plasmafuel"] = {
    type = "fluid",
    icon_overlay_from = { "fluid", "hydrogen" },
    text_overlay = "P",
    localised_name = { "fluid-name.plasmafuel" },
    nested_prototypes = {
      { "recipe", "plasmafuel" },
    },
  },
  ["ske_dt_fuel_cell"] = {
    type = "item",
    icon_overlay_from = { "fluid", "ske_dt_fuel" },
    text_overlay = "DT",
    nested_prototypes = {
      { "item", "ske_empty_dt_canister" },
      { "recipe", "ske_dt_fuel_cell" },
      { "recipe", "ske_empty_dt_canister" },
    },
  },
  ["ske_ammonia_chilled_plate"] = {
    type = "item",
    icon_overlay_from = { "virtual-signal", "signal-thermometer-blue" },
    text_overlay = "C",
  },
  ["iridium-plate"] = {
    type = "item",
    icon_overlay_from = { "item", "ske_algea_clump_iridium" },
    text_overlay = "Ir",
  },
}

return prototypes
