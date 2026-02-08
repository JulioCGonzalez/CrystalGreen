--[[
  Enemy data: name, hp, atk, def.
  Used by battle system.
]]

local enemies = {
  { name = "Slime", hp = 30, hp_max = 30, atk = 5, def = 2 },
  { name = "Bat", hp = 20, hp_max = 20, atk = 6, def = 0 },
  { name = "Wolf", hp = 40, hp_max = 40, atk = 8, def = 3 },
}

function getRandom()
  local e = enemies[math.random(1, #enemies)]
  return { name = e.name, hp = e.hp_max, hp_max = e.hp_max, atk = e.atk, def = e.def }
end

return {
  list = enemies,
  getRandom = getRandom,
}
