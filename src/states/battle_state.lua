--[[
  Battle state: turn-based combat (Attack, Magic, Item, Run).
  Transition from map on encounter; fade/swirl can be added.
]]

local State = require("src.core.state")
local enemies_data = require("src.data.enemies")

local battle_state = {}
battle_state.useCamera = false
local player_stats
local enemy
local phase = "menu"
local menu_index = 1
local menu_options = { "Attack", "Magic", "Item", "Run" }

function battle_state.enter()
  phase = "menu"
  menu_index = 1
  enemy = enemies_data.getRandom()
  player_stats = player_stats or { hp = 30, hp_max = 30, atk = 8, def = 4 }
end

function battle_state.exit()
end

function battle_state.update(dt)
end

function battle_state.draw()
  love.graphics.clear(0.12, 0.08, 0.18)
  love.graphics.setColor(0.9, 0.9, 0.95)
  love.graphics.print(enemy.name .. "  HP " .. enemy.hp .. "/" .. enemy.hp_max, 16, 24)
  love.graphics.print("Player  HP " .. player_stats.hp .. "/" .. player_stats.hp_max, 16, 180)
  love.graphics.setColor(0.7, 0.75, 0.85)
  for i, opt in ipairs(menu_options) do
    local prefix = (i == menu_index) and "> " or "  "
    love.graphics.print(prefix .. opt, 24, 200 + (i - 1) * 16)
  end
  love.graphics.setColor(1, 1, 1)
end

function battle_state.keypressed(key)
  local k = key:lower()
  if k == "escape" then
    State.switch("map")
    return
  end
  if k == "up" or k == "w" then
    menu_index = menu_index - 1
    if menu_index < 1 then menu_index = #menu_options end
  elseif k == "down" or k == "s" then
    menu_index = menu_index + 1
    if menu_index > #menu_options then menu_index = 1 end
  elseif k == "return" or k == "space" then
    local opt = menu_options[menu_index]
    if opt == "Run" then
      State.switch("map")
    end
    -- TODO: Attack, Magic, Item
  end
end

return battle_state
