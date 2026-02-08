--[[
  NPC: static or simple AI, dialogue placeholder.
  Extend for events and dialogue.
]]

local NPC = {}
NPC.__index = NPC

local TILE_W, TILE_H = 16, 16

function NPC.new(tileX, tileY, options)
  options = options or {}
  local self = setmetatable({}, NPC)
  self.tileX = tileX
  self.tileY = tileY
  self.drawX = (tileX - 1) * TILE_W
  self.drawY = (tileY - 1) * TILE_H
  self.name = options.name or "NPC"
  self.dialogue = options.dialogue or "..."
  return self
end

function NPC:draw()
  love.graphics.setColor(0.8, 0.5, 0.2)
  love.graphics.rectangle("fill", self.drawX, self.drawY, TILE_W, TILE_H)
  love.graphics.setColor(1, 1, 1)
  love.graphics.rectangle("line", self.drawX, self.drawY, TILE_W, TILE_H)
end

return NPC
