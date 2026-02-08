--[[
  Turn order: player then enemy (or speed-based later).
  Used by battle.lua.
]]

local Turn = {}
Turn.__index = Turn

function Turn.new(participants)
  local self = setmetatable({}, Turn)
  self.participants = participants or {}
  self.current = 1
  return self
end

function Turn:next()
  self.current = self.current + 1
  if self.current > #self.participants then
    self.current = 1
  end
  return self.participants[self.current]
end

return Turn
