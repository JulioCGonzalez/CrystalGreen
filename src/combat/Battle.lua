--[[
  Combate por turnos con comandos Neovim.
  x = borrar carácter (ataque bajo), dw = borrar palabra (medio), dd = borrar línea (alto).
  Esc = intentar huir.
]]

local Battle = {}
Battle.__index = Battle

-- Multiplicadores de daño base por comando
local CMD_DAMAGE = {
  x = 1,   -- bajo
  dw = 2,  -- medio
  dd = 3,  -- alto
}

function Battle.new(player, enemy)
  local self = setmetatable({}, Battle)
  self.player = player
  self.enemy = enemy
  self.phase = "menu"   -- menu | player_turn | enemy_turn | result
  self.message = ""
  self.message_timer = 0
  self.defending = false
  -- Buffer para secuencias (d + w o d + d)
  self.cmd_buffer = ""
  self.cmd_buffer_timer = 0
  self.CMD_TIMEOUT = 1.0
  return self
end

function Battle:update(dt)
  -- Timeout del buffer de comando (dw / dd)
  if self.cmd_buffer ~= "" then
    self.cmd_buffer_timer = self.cmd_buffer_timer + dt
    if self.cmd_buffer_timer >= self.CMD_TIMEOUT then
      self.cmd_buffer = ""
      self.cmd_buffer_timer = 0
    end
  end

  if self.message_timer > 0 then
    self.message_timer = self.message_timer - dt
    if self.message_timer <= 0 then
      if self.phase == "result" then
        return "end"
      end
      if self.phase == "enemy_turn" then
        self:resolveEnemyTurn()
        return
      end
      self.phase = "menu"
    end
    return
  end

  if self.phase == "player_turn" then
    self:resolvePlayerTurn()
    return
  end
  if self.phase == "enemy_turn" then
    self:resolveEnemyTurn()
    return
  end
end

--- Recibe una tecla y devuelve el comando ejecutado (o nil si solo se buffereó)
function Battle:onKey(key)
  if self.phase ~= "menu" then return end

  if key == "escape" then
    -- Huir
    if math.random() < 0.5 then
      self.message = "Has huido del combate."
      self.message_timer = 1.0
      self.phase = "result"
      return "fled"
    else
      self.message = "No pudiste huir..."
      self.message_timer = 1.0
      self.phase = "enemy_turn"
    end
    return
  end

  if key == "x" then
    self.cmd_buffer = ""
    self:executeCommand("x")
    return
  end

  if key == "d" then
    if self.cmd_buffer == "" then
      self.cmd_buffer = "d"
      self.cmd_buffer_timer = 0
      return
    end
    -- dd
    self.cmd_buffer = ""
    self:executeCommand("dd")
    return
  end

  if key == "w" and self.cmd_buffer == "d" then
    self.cmd_buffer = ""
    self:executeCommand("dw")
    return
  end

  -- Cualquier otra tecla limpia el buffer
  self.cmd_buffer = ""
end

local CMD_NAMES = {
  x = "Corte de carácter",
  dw = "Corte de palabra",
  dd = "Corte de línea",
}

function Battle:executeCommand(cmd)
  local mult = CMD_DAMAGE[cmd]
  if not mult then return end
  self.phase = "player_turn"
  self.pending_cmd = cmd
  self:resolvePlayerTurn()
end

function Battle:resolvePlayerTurn()
  local cmd = self.pending_cmd or "x"
  self.pending_cmd = nil
  local mult = CMD_DAMAGE[cmd] or 1
  local base = math.max(1, self.player.atk - self.enemy.def)
  local dmg = math.max(1, math.floor(base * mult))
  local taken = self.enemy:takeDamage(dmg)
  self.message = (CMD_NAMES[cmd] or cmd) .. ": " .. self.enemy.name .. " recibe " .. taken .. " de daño."
  self.message_timer = 1.2
  if self.enemy:isDead() then
    self.phase = "result"
    self.message = "¡" .. self.enemy.name .. " eliminada!"
    return
  end
  self.phase = "enemy_turn"
end

function Battle:resolveEnemyTurn()
  local dmg = math.max(0, self.enemy.atk - self.player.def)
  if dmg > 0 then
    self.player.hp = math.max(0, self.player.hp - dmg)
    self.message = self.enemy.name .. " te ataca. " .. dmg .. " de daño."
  else
    self.message = self.enemy.name .. " no te hace daño."
  end
  self.message_timer = 1.2
  if self.player.hp <= 0 then
    self.phase = "result"
    self.message = "Has caído... El Cursor se apaga."
  else
    self.phase = "menu"
  end
end

--- Texto del buffer para mostrar (ej. "d" esperando w o d)
function Battle:getBufferDisplay()
  if self.cmd_buffer == "" then return "" end
  return self.cmd_buffer
end

return Battle
