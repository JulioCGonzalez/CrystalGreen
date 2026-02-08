--[[
  Map: tile grid, collision layer, dimensions.
  Phase 1: in-memory grid. Phase 2: load from Tiled (STI) .tmx.
]]

local Map = {}
Map.__index = Map

local TILE_W, TILE_H = 16, 16

function Map.new(width, height)
  local self = setmetatable({}, Map)
  self.width = width or 20
  self.height = height or 15
  self.tileWidth = TILE_W
  self.tileHeight = TILE_H
  self.pixelWidth = self.width * TILE_W
  self.pixelHeight = self.height * TILE_H
  -- layers: 1 = ground, 2 = collision (0 = walkable, 1 = block)
  self.ground = {}
  self.collision = {}
  for y = 1, self.height do
    self.ground[y] = {}
    self.collision[y] = {}
    for x = 1, self.width do
      self.ground[y][x] = 1
      self.collision[y][x] = (x == 1 or x == self.width or y == 1 or y == self.height) and 1 or 0
    end
  end
  return self
end

function Map:isBlocked(tx, ty)
  if tx < 1 or tx > self.width or ty < 1 or ty > self.height then
    return true
  end
  return self.collision[ty][tx] == 1
end

function Map:worldToTile(wx, wy)
  local tx = math.floor(wx / self.tileWidth) + 1
  local ty = math.floor(wy / self.tileHeight) + 1
  return tx, ty
end

function Map:tileToWorld(tx, ty)
  local wx = (tx - 1) * self.tileWidth
  local wy = (ty - 1) * self.tileHeight
  return wx, wy
end

function Map:draw()
  local tiles = require("src.map.tiles")
  for ty = 1, self.height do
    for tx = 1, self.width do
      local gid = self.ground[ty][tx] or 1
      local wx, wy = self:tileToWorld(tx, ty)
      tiles.drawTile(gid, wx, wy)
    end
  end
  local village_art = require("src.map.village_art")
  for _, obj in ipairs(self.objectList or {}) do
    village_art.drawObject(obj, function(tx, ty) return self:tileToWorld(tx, ty) end)
  end
end

return Map
