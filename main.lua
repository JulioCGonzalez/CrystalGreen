--[[
  CrystalGreen - SNES-style JRPG
  Entry point: load core, set pixel filter, run game loop.
]]

function love.load()
  love.graphics.setDefaultFilter("nearest", "nearest")

  local Game = require("src.core.game")
  Game.load()
end

function love.update(dt)
  local Game = require("src.core.game")
  Game.update(dt)
end

function love.draw()
  local Game = require("src.core.game")
  Game.draw()
end

function love.keypressed(key, scancode, isrepeat)
  local Game = require("src.core.game")
  if Game.keypressed then Game.keypressed(key, scancode, isrepeat) end
end

function love.keyreleased(key, scancode)
  local Game = require("src.core.game")
  if Game.keyreleased then Game.keyreleased(key, scancode) end
end
