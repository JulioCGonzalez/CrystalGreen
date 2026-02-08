--[[
  Crónicas del Cristal Verde
  Punto de entrada - máquina de estados simple
]]

local State = require("src.states.State")

local current_state
local state_stack = {}

--- Cambia al estado dado (reemplaza el actual)
function setState(state_name, ...)
  if current_state and current_state.exit then
    current_state.exit()
  end
  current_state = State.get(state_name)
  if not current_state then
    error("Estado desconocido: " .. tostring(state_name))
  end
  if current_state.enter then
    current_state.enter(...)
  end
end

--- Empuja un estado (p. ej. menú pausa) sin quitar el de abajo
function pushState(state_name, ...)
  if current_state and current_state.pause then
    current_state.pause()
  end
  table.insert(state_stack, current_state)
  current_state = State.get(state_name)
  if current_state and current_state.enter then
    current_state.enter(...)
  end
end

--- Vuelve al estado anterior
function popState()
  if current_state and current_state.exit then
    current_state.exit()
  end
  current_state = table.remove(state_stack)
  if current_state and current_state.resume then
    current_state.resume()
  end
end

function love.load()
  State.loadAll()
  setState("boot")
end

function love.update(dt)
  if current_state and current_state.update then
    current_state.update(dt)
  end
end

function love.draw()
  love.graphics.push()
  love.graphics.scale(love.graphics.getWidth() / 320, love.graphics.getHeight() / 288)
  if current_state and current_state.draw then
    current_state.draw()
  end
  love.graphics.pop()
end

function love.keypressed(key, scancode, isrepeat)
  if current_state and current_state.keypressed then
    current_state.keypressed(key, scancode, isrepeat)
  end
end

function love.keyreleased(key, scancode)
  if current_state and current_state.keyreleased then
    current_state.keyreleased(key, scancode)
  end
end
