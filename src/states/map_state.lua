--[[
  Map state: overworld, player movement, camera, NPCs.
  Arrow keys or WASD for grid-based movement.
]]

local State = require("src.core.state")
local initial_map = require("src.map.initial_map")
local Player = require("src.entities.player")

local map_state = {}
map_state.useCamera = true
local map, player

function map_state.enter()
  map = initial_map.build()
  player = Player.new(map)
  local Game = require("src.core.game")
  if Game.camera then
    Game.camera:follow(player)
    Game.camera:setBounds(map.pixelWidth, map.pixelHeight)
  end
end

function map_state.exit()
  map = nil
  player = nil
end

function map_state.update(dt)
  if player then
    player:update(dt)
  end
end

function map_state.draw()
  love.graphics.clear(0.15, 0.2, 0.18)
  map:draw()
  player:draw()
end

function map_state.keypressed(key)
  local k = key:lower()
  if k == "escape" then
    love.event.quit()
    return
  end
  if k == "b" then
    State.switch("battle")
    return
  end
  local dx, dy = 0, 0
  if k == "up" or k == "w" then dy = -1 end
  if k == "down" or k == "s" then dy = 1 end
  if k == "left" or k == "a" then dx = -1 end
  if k == "right" or k == "d" then dx = 1 end
  if dx ~= 0 or dy ~= 0 then
    player:tryMove(dx, dy)
  end
end

return map_state
