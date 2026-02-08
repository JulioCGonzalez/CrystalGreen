--[[
  Battle logic: turn order, damage formula, win/lose.
  Called from battle_state; can use data from data/enemies, items, spells.
]]

local Battle = {}
Battle.__index = Battle

function Battle.new(player, enemy)
  local self = setmetatable({}, Battle)
  self.player = player
  self.enemy = enemy
  self.phase = "player_turn"
  return self
end

function Battle:attack(attacker, target)
  local dmg = math.max(1, (attacker.atk or 0) - (target.def or 0))
  target.hp = math.max(0, (target.hp or 0) - dmg)
  return dmg
end

return Battle
