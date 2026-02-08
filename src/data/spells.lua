--[[
  Spell/magic data: damage, healing, cost.
  Used by battle (Magic).
]]

local spells = {
  { id = "fire", name = "Fire", power = 15, mp_cost = 5 },
  { id = "cure", name = "Cure", heal = 20, mp_cost = 6 },
}

return {
  list = spells,
}
