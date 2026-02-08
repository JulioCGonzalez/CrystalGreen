--[[
  Estado mundo: exploración top-down, movimiento del jugador, encuentros aleatorios.
]]

local pushState = pushState
local constants = require("src.constants")
local Player = require("src.entities.Player")
local Map = require("src.world.Map")

local world = {
  player = nil,
  map = nil,
  encounter_accum = 0,
  ENCOUNTER_STEP = 0.08,
}

function world.load()
  -- Opcional: precargar assets
end

function world.enter()
  if not world.map then
    world.map = Map.new()
  end
  if not world.player then
    world.player = Player.new(5, 5)
  end
  world.encounter_accum = 0
end

function world.exit()
  world.player:setDirection(0, 0)
end

function world.update(dt)
  world.player:update(dt, function(tx, ty)
    return world.map:isWalkable(tx + 1, ty + 1)
  end)
  -- Encuentros aleatorios solo en pradera/bosque (no en pueblo)
  local tx, ty = world.player:getTilePosition()
  local tile = world.map:getTile(tx + 1, ty + 1)
  if tile == 1 or tile == 2 then
    world.encounter_accum = world.encounter_accum + world.ENCOUNTER_STEP * dt
    if world.encounter_accum >= 1 then
      world.encounter_accum = 0
      if math.random() < 0.35 then
        pushState("battle", world.player)
      end
    end
  else
    world.encounter_accum = 0
  end
end

function world.draw()
  world.map:draw()
  world.player:draw()
  love.graphics.setColor(1, 1, 1)
  love.graphics.print("h j k l: mover | ESC: salir", 4, constants.SCREEN_H - 14)
end

function world.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
  -- Movimiento estilo Neovim: h j k l (y opcionalmente w/b como en el guion)
  local dx, dy = 0, 0
  if key == "h" then dx = -1 end
  if key == "l" then dx = 1 end
  if key == "k" then dy = -1 end
  if key == "j" then dy = 1 end
  world.player:setDirection(dx, dy)
end

function world.keyreleased(key)
  local dx, dy = world.player.dx, world.player.dy
  if key == "h" then dx = 0 end
  if key == "l" then dx = 0 end
  if key == "k" then dy = 0 end
  if key == "j" then dy = 0 end
  world.player:setDirection(dx, dy)
end

return world
