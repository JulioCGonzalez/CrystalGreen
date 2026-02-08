--[[
  Protagonista: aprendiz de aventurero/a.
  Estadísticas: HP, ATK, DEF, SPD
  Movimiento en grid/top-down.
]]

local constants = require("src.constants")

local Player = {}
Player.__index = Player

function Player.new(x, y)
  local self = setmetatable({}, Player)
  self.x = x or 5
  self.y = y or 5
  self.w = constants.TILE_W
  self.h = constants.TILE_H
  self.speed = constants.PLAYER_SPEED
  self.dx = 0
  self.dy = 0

  -- Stats (simples)
  self.hp = 30
  self.hp_max = 30
  self.atk = 8
  self.def = 4
  self.spd = 5

  self.name = "Vimante"
  return self
end

function Player:update(dt, canMoveTo)
  local old_x, old_y = self.x, self.y
  self.x = self.x + self.dx * self.speed * dt
  self.y = self.y + self.dy * self.speed * dt
  self.x = math.max(0, math.min(self.x, 19))
  self.y = math.max(0, math.min(self.y, 17))
  if canMoveTo then
    local tx, ty = self:getTilePosition()
    if not canMoveTo(tx, ty) then
      self.x, self.y = old_x, old_y
    end
  end
end

function Player:draw()
  love.graphics.setColor(0.2, 0.6, 0.9)
  love.graphics.rectangle("fill", self.x * self.w, self.y * self.h, self.w, self.h)
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("line", self.x * self.w, self.y * self.h, self.w, self.h)
end

function Player:setDirection(dx, dy)
  self.dx = dx
  self.dy = dy
end

function Player:getTilePosition()
  return math.floor(self.x + 0.5), math.floor(self.y + 0.5)
end

return Player
