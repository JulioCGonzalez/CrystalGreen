--[[
  Simple 2D camera (follow player, clamp to map bounds).
  Replace with hump.camera when adding the library.
]]

local Camera = {}
Camera.__index = Camera

function Camera.new()
  local self = setmetatable({}, Camera)
  self.x = 0
  self.y = 0
  self.w = 256
  self.h = 224
  self.target = nil
  return self
end

function Camera:follow(target)
  self.target = target
end

function Camera:update(dt)
  if not self.target then return end
  local tx = self.target.x or self.target.drawX or 0
  local ty = self.target.y or self.target.drawY or 0
  self.x = tx - self.w / 2
  self.y = ty - self.h / 2
  if self.boundW and self.boundH then
    self.x = math.max(0, math.min(self.x, self.boundW - self.w))
    self.y = math.max(0, math.min(self.y, self.boundH - self.h))
  end
end

function Camera:setBounds(mapPixelW, mapPixelH)
  self.boundW = mapPixelW
  self.boundH = mapPixelH
end

function Camera:apply()
  love.graphics.translate(-self.x, -self.y)
end

function Camera:detach()
  -- no-op for simple camera
end

return Camera
