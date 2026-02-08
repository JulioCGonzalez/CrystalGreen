--[[
  Registro y carga de estados del juego.
  Cada estado puede definir: load, enter, exit, pause, resume, update, draw, keypressed, keyreleased
]]

local State = {}
local states = {}

local STATE_NAMES = {
  "boot",
  "world",
  "battle",
}

function State.loadAll()
  for _, name in ipairs(STATE_NAMES) do
    local mod = require("src.states." .. name)
    states[name] = mod
    if mod.load then
      mod.load()
    end
  end
end

function State.get(name)
  return states[name]
end

return State

