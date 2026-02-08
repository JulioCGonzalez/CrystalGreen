--[[
  Mapa simple: grid de tiles.
  Tipos: 0 = vacío, 1 = pradera, 2 = bosque, 3 = cueva, 4 = pueblo, 5 = agua (bloqueo)
]]

local constants = require("src.constants")

local Map = {}
Map.__index = Map

-- Mapa pequeño inicial: 20x18 tiles
local W, H = 20, 18

-- Colores por tipo (placeholder hasta tener sprite)
local TILE_COLORS = {
  [0] = {0.15, 0.12, 0.1},
  [1] = {0.35, 0.55, 0.35},   -- pradera
  [2] = {0.2, 0.4, 0.2},     -- bosque
  [3] = {0.25, 0.22, 0.28},  -- cueva
  [4] = {0.5, 0.45, 0.4},    -- pueblo
  [5] = {0.25, 0.35, 0.6},   -- agua
}

function Map.new()
  local self = setmetatable({}, Map)
  self.width = W
  self.height = H
  self.tiles = {}
  self:generate()
  return self
end

function Map:generate()
  for ty = 1, H do
    self.tiles[ty] = {}
    for tx = 1, W do
      -- Pradera por defecto, bordes bosque, zona central pueblo
      local tile = 1
      if tx <= 2 or tx >= W - 1 or ty <= 2 or ty >= H - 1 then
        tile = 2
      elseif tx >= 8 and tx <= 12 and ty >= 6 and ty <= 10 then
        tile = 4
      end
      self.tiles[ty][tx] = tile
    end
  end
  -- Bloqueo de agua en una franja
  for tx = 1, W do
    self.tiles[9][tx] = (tx >= 4 and tx <= 6) and 5 or self.tiles[9][tx]
  end
  return self
end

function Map:getTile(tx, ty)
  if ty < 1 or ty > self.height or tx < 1 or tx > self.width then
    return 0
  end
  return self.tiles[ty][tx] or 0
end

function Map:isWalkable(tx, ty)
  local t = self:getTile(tx, ty)
  return t >= 1 and t <= 4
end

function Map:draw()
  local tw, th = constants.TILE_W, constants.TILE_H
  for ty = 1, self.height do
    for tx = 1, self.width do
      local c = TILE_COLORS[self:getTile(tx, ty)] or TILE_COLORS[0]
      love.graphics.setColor(c)
      love.graphics.rectangle("fill", (tx - 1) * tw, (ty - 1) * th, tw, th)
    end
  end
  love.graphics.setColor(1, 1, 1)
end

return Map
