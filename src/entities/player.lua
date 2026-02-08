--[[
  Player: humanoid character with walking animation.
  Grid-based movement with smooth interpolation; 2-frame walk cycle.
]]

local TILE_W, TILE_H = 16, 16
local MOVE_SPEED = 120  -- pixels per second
local WALK_FRAME_TIME = 0.12

local Player = {}
Player.__index = Player

function Player.new(map)
  local self = setmetatable({}, Player)
  self.map = map
  self.tileX = 10
  self.tileY = 14
  self.drawX = (self.tileX - 1) * TILE_W
  self.drawY = (self.tileY - 1) * TILE_H
  self.targetX = self.drawX
  self.targetY = self.drawY
  self.x = self.drawX
  self.y = self.drawY
  self.facing = "down"
  self.walkFrame = 0
  self.walkTimer = 0
  self.moving = false
  return self
end

function Player:tryMove(dx, dy)
  if self.moving then return false end
  local nx = self.tileX + dx
  local ny = self.tileY + dy
  if self.map:isBlocked(nx, ny) then return false end
  self.tileX = nx
  self.tileY = ny
  self.targetX = (self.tileX - 1) * TILE_W
  self.targetY = (self.tileY - 1) * TILE_H
  self.moving = true
  if dy < 0 then self.facing = "up" end
  if dy > 0 then self.facing = "down" end
  if dx < 0 then self.facing = "left" end
  if dx > 0 then self.facing = "right" end
  return true
end

function Player:update(dt)
  if self.moving then
    local dx = self.targetX - self.drawX
    local dy = self.targetY - self.drawY
    local dist = math.sqrt(dx * dx + dy * dy)
    if dist < 1 then
      self.drawX = self.targetX
      self.drawY = self.targetY
      self.x = self.drawX
      self.y = self.drawY
      self.moving = false
    else
      local step = MOVE_SPEED * dt
      self.drawX = self.drawX + (dx / dist) * step
      self.drawY = self.drawY + (dy / dist) * step
      self.x = self.drawX
      self.y = self.drawY
      self.walkTimer = self.walkTimer + dt
      if self.walkTimer >= WALK_FRAME_TIME then
        self.walkTimer = 0
        self.walkFrame = 1 - self.walkFrame
      end
    end
  end
end

--- Draw a simple humanoid: head, body, two legs (walk frame alternates leg offset).
function Player:draw()
  local x, y = self.drawX, self.drawY
  local f = self.walkFrame
  -- Legs (offset for walk: left/right step)
  local legOff = (f == 0) and 2 or -2
  love.graphics.setColor(0.25, 0.2, 0.35)
  love.graphics.rectangle("fill", x + 2 + legOff, y + 10, 4, 6)
  love.graphics.rectangle("fill", x + 10 - legOff, y + 10, 4, 6)
  -- Body
  love.graphics.setColor(0.35, 0.5, 0.7)
  love.graphics.rectangle("fill", x + 3, y + 5, 10, 6)
  -- Head
  love.graphics.setColor(0.9, 0.75, 0.6)
  love.graphics.rectangle("fill", x + 5, y + 1, 6, 5)
  love.graphics.setColor(1, 1, 1)
end

return Player
