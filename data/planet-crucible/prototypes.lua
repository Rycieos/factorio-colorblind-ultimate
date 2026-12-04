require("scripts.utils")

---@type Prototypes
local prototypes = {
  ["planet-crucible-lens-0"] = {
    type = "ammo",
    icon_overlay_from = { "item", "personal-laser-defense-equipment" },
    text_overlay = "L",
  },
  ["planet-crucible-lens-1"] = {
    type = "ammo",
    icon_overlay_from = { "virtual-signal", "signal-weapon" },
    text_overlay = "P",
  },
  ["planet-crucible-lens-2"] = {
    type = "ammo",
    icon_overlay_from = { "fluid", "sulfuric-acid" },
    text_overlay = "A",
  },
  ["planet-crucible-lens-3"] = {
    type = "ammo",
    icon_overlay_from = { "virtual-signal", "signal-fire" },
    text_overlay = "F",
  },
  ["planet-crucible-lens-4"] = {
    type = "ammo",
    icon_overlay_from = { "virtual-signal", "signal-lightning" },
    text_overlay = "E",
  },
  ["planet-crucible-lens-5"] = {
    type = "ammo",
    icon_overlay_from = { "capsule", "poison-capsule" },
    text_overlay = "P",
  },
  ["planet-crucible-firearm-magazine"] = {
    type = "ammo",
    icon_overlay_from = { "item", "planet-crucible-hydrogen-plate" },
    text_overlay = "A",
  },
  ["planet-crucible-rocket"] = {
    type = "ammo",
    icon_overlay_from = { "item", "planet-crucible-hydrogen-plate" },
    text_overlay = "A",
  },
  ["planet-crucible-night-vision-mk2"] = {
    type = "item",
    icon_overlay = "tier-2",
  },
  ["planet-crucible-personal-laser-mk2"] = {
    type = "item",
    icon_overlay = "tier-2",
  },
  ["planet-crucible-laser-turret"] = {
    type = "ammo-turret",
    is_entity = true,
    icon_overlay = "tier-2",
  },
  ["planet-crucible-offshore-pump"] = {
    type = "offshore-pump",
    is_entity = true,
    icon_overlay = "plus",
  },
  ["planet-crucible-hydraulic-fluid"] = {
    type = "fluid",
    icon_overlay_from = { "item", "pipe" },
    localised_name = { "fluid-name.planet-crucible-hydraulic-fluid" },
    nested_prototypes = {
      { "recipe", "planet-crucible-hydraulic-fluid" },
    },
  },
  ["planet-crucible-hydrogen-liquid"] = {
    type = "fluid",
    icon_overlay_from = { "item", "planet-crucible-hydrogen-plate" },
    text_overlay = "H",
    localised_name = { "fluid-name.planet-crucible-hydrogen-liquid" },
  },
  ["planet-crucible-thruster-oxidizer"] = {
    type = "fluid",
    icon_overlay = "snowflake",
    text_overlay = "C",
    localised_name = { "fluid-name.planet-crucible-thruster-oxidizer" },
    nested_prototypes = {
      { "recipe", "planet-crucible-thruster-oxidizer" },
    },
  },
  ["planet-crucible-thruster"] = {
    type = "thruster",
    is_entity = true,
    icon_overlay = "tier-2",
    text_overlay = "P",
    nested_prototypes = {
      { "recipe", "planet-crucible-thruster" },
    },
  },
  ["planet-crucible-rocket-fuel"] = {
    type = "item",
    icon_overlay_from = { "item", "planet-crucible-hydrogen-plate" },
    text_overlay = "D",
  },
  ["planet-crucible-science-pack"] = {
    type = "item",
    icon_overlay_from = { "item", "planet-crucible-diamond" },
    text_overlay = "P",
  },
}

return prototypes
