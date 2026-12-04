require("scripts.utils")

-- Shifts a sprite based on how large the base sprite is. This will help keep
-- the target sprite in the same area no matter how weirdly sized the base
-- sprite is.
---@param base_sprite data.Sprite | data.Animation
---@param target_sprite data.Sprite
---@return data.Sprite
local function shift_overlay_sprite(base_sprite, target_sprite)
  if base_sprite.layers then
    return shift_overlay_sprite(base_sprite.layers[1], target_sprite)
  end

  local shift = {
    (base_sprite.shift[1] or 0) + target_sprite.shift[1] * (base_sprite.width or base_sprite.size) / 64,
    (base_sprite.shift[2] or 0) + target_sprite.shift[2] * (base_sprite.height or base_sprite.size) / 64,
  }
  return table_merge(target_sprite, { shift = shift })
end

-- Overlay a sprite object with one or two sprites in layers.
---@param obj data.Sprite | data.Animation
---@param sprite data.Sprite
---@param sprite2? data.Sprite
local function overlay_sprite(obj, sprite, sprite2)
  if not obj.layers then
    obj.layers = { table.deepcopy(obj) }
  end
  table.insert(obj.layers, sprite)
  if sprite2 then
    table.insert(obj.layers, sprite2)
  end
end

-- Overlay a sprite over an array of pictures, which is used for ground rendering.
-- If an item has a single picture, it is likely it has a light layer.
-- If it had no layers, it would not have a separate picture from the icon.
---@param obj data.Sprite | data.Sprite[]
---@param sprite data.Sprite
---@param sprite2? data.Sprite
function overlay_sprite_variation(obj, sprite, sprite2)
  if obj.filename or obj.layers then
    overlay_sprite(obj, sprite, sprite2)
  else
    for _, picture in pairs(obj) do
      overlay_sprite(picture, sprite, sprite2)
    end
  end
end

-- Overlay a static sprite over an Animation.
-- Does not support stripes.
---@param obj data.Animation
---@param sprite data.Sprite
---@param sprite2? data.Sprite
local function overlay_animation(obj, sprite, sprite2)
  local base = obj.layers and obj.layers[1] or obj
  local props = {
    repeat_count = (base.frame_count or 1) * (base.repeat_count or 1),
  }
  overlay_sprite(
    obj,
    table_merge(shift_overlay_sprite(base, sprite), props),
    sprite2 and table_merge(shift_overlay_sprite(base, sprite2), props)
  )
end

-- Overlay a static sprite over an Animation4Way.
-- Does not support stripes.
---@param obj data.Animation4Way
---@param sprite data.Sprite
---@param sprite2? data.Sprite
local function overlay_animation4way(obj, sprite, sprite2)
  if obj.north then
    for _, _type in pairs({
      "north",
      "east",
      "west",
      "south",
    }) do
      if obj[_type] then
        overlay_animation(obj[_type], sprite, sprite2)
      end
    end
  else
    ---@cast obj data.Animation
    overlay_animation(obj, sprite, sprite2)
  end
end

-- Overlay a static sprite over an RotatedAnimation for a belt.
-- A terrible hack, but the game requires a sprite per direction, even if
-- they are all exactly the same.
---@param obj data.RotatedAnimation
---@param sprite data.Sprite
local function overlay_belt_animation(obj, sprite)
  if not obj.layers then
    obj.layers = { table.deepcopy(obj) }
  end
  local props = {
    frame_count = 1,
    line_length = 1,
    lines_per_file = 1,
    slice = 1,
    repeat_count = obj.layers[1].frame_count,
    direction_count = 20,
    filenames = {},
  }
  for i = 1, 12 do
    table.insert(props.filenames, sprite.filename)
  end
  for i = 1, 8 do
    table.insert(props.filenames, EmptyConstant.icon)
  end
  table.insert(obj.layers, table_merge(sprite, props))
end

-- Overlay a static sprite over a Sprite4Way.
---@param obj? data.Sprite4Way
---@param sprite data.Sprite
---@param sprite2? data.Sprite
local function overlay_sprite4way(obj, sprite, sprite2)
  if not obj then
    return
  end
  if obj.sheet and not obj.sheets then
    obj.sheets = { obj.sheet }
    obj.sheet = nil
  end
  if obj.sheets then
    table.insert(obj.sheets, table_merge(sprite, { frames = 1 }))
    if sprite2 then
      table.insert(obj.sheets, table_merge(sprite2, { frames = 1 }))
    end
  else
    for _, _type in pairs({
      "north",
      "east",
      "west",
      "south",
    }) do
      if obj[_type] then
        overlay_sprite(
          obj[_type],
          shift_overlay_sprite(obj[_type], sprite),
          sprite2 and shift_overlay_sprite(obj[_type], sprite2)
        )
      end
    end
    if obj.filename or obj.layers then
      ---@cast obj data.Sprite
      overlay_sprite(obj, shift_overlay_sprite(obj, sprite), sprite2 and shift_overlay_sprite(obj, sprite2))
    end
  end
end

---@alias SpriteObj
---|data.CraftingMachinePrototype
---|data.InserterPrototype
---|data.LoaderPrototype
---|data.LogisticContainerPrototype
---|data.MiningDrillPrototype
---|data.RobotDoorSpecification
---|data.SplitterPrototype
---|data.ThrusterPrototype
---|data.TrainStopLight
---|data.TransportBeltConnectablePrototype
---|data.UndergroundBeltPrototype
---|data.WorkingVisualisations

-- Overlay sprites over a prototype that may have animations or sprites.
---@param obj? SpriteObj
---@param sprite data.Sprite
---@param sprite2? data.Sprite
function overlay_sprites(obj, sprite, sprite2)
  if not obj then
    return
  end
  if obj.animation then
    overlay_animation4way(obj.animation, sprite, sprite2)
  end
  if obj.idle_animation then
    overlay_animation4way(obj.idle_animation, sprite, sprite2)
  end
  overlay_sprites(obj.graphics_set, sprite, sprite2)
  overlay_sprites(obj.graphics_set_flipped, sprite, sprite2)
  overlay_sprites(obj.wet_mining_graphics_set, sprite, sprite2)
  overlay_sprites(obj.wet_mining_graphics_set_flipped, sprite, sprite2)
  overlay_sprites(obj.robot_door, sprite, sprite2)
  overlay_sprite4way(obj.picture, sprite, sprite2)
  overlay_sprite4way(obj.platform_picture, sprite, sprite2)
  overlay_sprite4way(obj.red_picture, sprite, sprite2)
  local structure = obj.structure
  if structure then
    for _, _type in pairs({
      "direction_in",
      "direction_in_side_loading",
      "direction_out",
      "direction_out_side_loading",
    }) do
      overlay_sprite4way(structure[_type], sprite, sprite2)
    end
    if obj.structure.north then
      ---@cast structure data.Animation4Way
      overlay_animation4way(structure, sprite, sprite2)
    end
  end
  -- Need to filter to transport belts because other objects share the same
  -- animation sets and will infect the transport belt of the same tier.
  if obj.type == "transport-belt" and obj.belt_animation_set then
    overlay_belt_animation(obj.belt_animation_set.animation_set, sprite)
  end
end

-- Replace a sprite with a custom sprite.
---@param obj SpriteObj
---@param filename string
function replace_sprite(obj, filename)
  if obj.type == "underground-belt" or obj.type == "loader" then
    for _, _type in pairs({
      "direction_in",
      "direction_out",
      "direction_in_side_loading",
      "direction_out_side_loading",
    }) do
      if obj.structure[_type] then
        local sheet = obj.structure[_type].sheet
        sheet.filename = filename
      end
    end
  end
end

-- Convert an icon format to a sprite format. Used when the on ground icon does
-- not match the inventory icon, because then it is a sprite/picture, or for
-- rendering an entity.
---@param icon data.IconData
---@param scale? double
---@return data.Sprite
function icon_to_sprite(icon, scale)
  scale = scale or 1
  local sprite = {
    filename = icon["icon"],
    size = icon["icon_size"],
    mipmaps = icon["icon_mipmaps"],
    scale = icon["scale"] * scale,
  }
  if icon["shift"] ~= nil then
    sprite["shift"] = {
      icon["shift"][1] * 0.03 * scale,
      icon["shift"][2] * 0.03 * scale,
    }
  end
  return sprite
end
