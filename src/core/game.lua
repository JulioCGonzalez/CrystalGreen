--[[
  Core game loop and state management.
  Uses a simple state machine (replace with hump.gamestate when adding the library).
]]

local State = require("src.core.state")
local Camera = require("src.core.camera")

local Game = {}
Game.currentState = nil
Game.camera = nil

-- Logical resolution (SNES-style)
Game.logicalWidth = 256
Game.logicalHeight = 224

function Game.load()
  Game.camera = Camera.new()
  State.register("menu", require("src.states.menu_state"))
  State.register("map", require("src.states.map_state"))
  State.register("battle", require("src.states.battle_state"))
  State.switch("menu")
end

function Game.update(dt)
  if Game.currentState and Game.currentState.update then
    Game.currentState.update(dt)
  end
  if Game.camera and Game.camera.update and Game.currentState and Game.currentState.useCamera then
    Game.camera:update(dt)
  end
end

function Game.draw()
  love.graphics.push()
  local sx = love.graphics.getWidth() / Game.logicalWidth
  local sy = love.graphics.getHeight() / Game.logicalHeight
  love.graphics.scale(sx, sy)

  if Game.camera and Game.currentState and Game.currentState.useCamera then
    Game.camera:apply()
  end
  if Game.currentState and Game.currentState.draw then
    Game.currentState.draw()
  end
  if Game.camera and Game.currentState and Game.currentState.useCamera then
    Game.camera:detach()
  end

  love.graphics.pop()
end

function Game.keypressed(key, scancode, isrepeat)
  if Game.currentState and Game.currentState.keypressed then
    Game.currentState.keypressed(key, scancode, isrepeat)
  end
end

function Game.keyreleased(key, scancode)
  if Game.currentState and Game.currentState.keyreleased then
    Game.currentState.keyreleased(key, scancode)
  end
end

-- State machine (compatible with hump.gamestate-style switch)
State.onSwitch = function(name, state, ...)
  Game.currentState = state
  if state and state.enter then
    state.enter(...)
  end
end

return Game
