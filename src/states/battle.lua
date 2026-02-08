--[[
  Estado combate: comandos Neovim.
  x = atacar (carácter), dw = fuerte (palabra), dd = línea. Esc = huir.
]]

local popState = popState
local Enemy = require("src.entities.Enemy")
local Battle = require("src.combat.Battle")

local battle = {
  player = nil,
  enemy = nil,
  battle_logic = nil,
  battle_ended = nil,
}

function battle.load()
end

function battle.enter(player)
  battle.player = player
  battle.enemy = Enemy.chooseRandom()
  battle.battle_logic = Battle.new(player, battle.enemy)
  battle.battle_ended = nil
end

function battle.exit()
  battle.player = nil
  battle.enemy = nil
  battle.battle_logic = nil
end

function battle.update(dt)
  if battle.battle_ended then
    popState()
    return
  end
  local result = battle.battle_logic:update(dt)
  if result == "end" or result == "fled" then
    battle.battle_ended = true
  end
end

function battle.draw()
  love.graphics.clear(0.12, 0.08, 0.18)
  -- Zona enemigo (arriba) — texto corrompido
  love.graphics.setColor(0.95, 0.9, 0.85)
  love.graphics.print(battle.enemy.name .. "  HP: " .. battle.enemy.hp .. "/" .. battle.enemy.hp_max, 16, 24)
  love.graphics.rectangle("line", 14, 20, 200, 24)
  love.graphics.setColor(0.6, 0.2, 0.25)
  love.graphics.rectangle("fill", 16, 22, 196 * (battle.enemy.hp / battle.enemy.hp_max), 20)
  love.graphics.setColor(1, 1, 1)

  -- Zona jugador (abajo) — Vimante
  love.graphics.setColor(0.9, 0.95, 0.9)
  love.graphics.print(battle.player.name .. "  HP: " .. battle.player.hp .. "/" .. battle.player.hp_max, 16, 200)
  love.graphics.rectangle("line", 14, 196, 200, 24)
  love.graphics.setColor(0.2, 0.45, 0.35)
  love.graphics.rectangle("fill", 16, 198, 196 * (battle.player.hp / battle.player.hp_max), 20)
  love.graphics.setColor(1, 1, 1)

  -- Comandos Neovim (cuando está en menú)
  if battle.battle_logic.phase == "menu" then
    local buf = battle.battle_logic:getBufferDisplay()
    love.graphics.setColor(0.85, 0.9, 0.95)
    love.graphics.print("Comando: " .. (buf == "" and "_" or buf), 16, 232)
    love.graphics.setColor(0.65, 0.75, 0.85)
    love.graphics.print("x = atacar | dw = fuerte | dd = línea | Esc = huir", 16, 250)
    love.graphics.setColor(1, 1, 1)
  end

  -- Mensaje
  if battle.battle_logic.message and battle.battle_logic.message ~= "" then
    love.graphics.setColor(0.95, 0.95, 0.75)
    love.graphics.print(battle.battle_logic.message, 16, 268)
    love.graphics.setColor(1, 1, 1)
  end
end

function battle.keypressed(key)
  if key == "escape" and battle.battle_logic.phase == "menu" then
    battle.battle_logic:onKey("escape")
    return
  end
  battle.battle_logic:onKey(key)
end

return battle
