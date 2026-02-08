--[[
  Item data: consumables, key items.
  Used by battle (Item) and inventory.
]]

local items = {
  { id = "potion", name = "Potion", hp_restore = 20 },
  { id = "ether", name = "Ether", mp_restore = 10 },
}

return {
  list = items,
}
