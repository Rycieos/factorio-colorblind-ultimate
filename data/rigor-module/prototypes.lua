require("scripts.utils")

---@type Prototypes
local prototypes = {
  ["rigor-module"] = {
    type = "module",
    icon_overlay_from = { "virtual-signal", "signal-damage" },
    text_overlay = "R",
    nested_prototypes = {
      { "module", "rigor-module-2" },
      { "module", "rigor-module-3" },
    },
  },
}

return prototypes
