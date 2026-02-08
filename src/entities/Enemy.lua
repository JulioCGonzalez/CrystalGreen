--[[
  Enemigos de Textoria: fragmentos de texto corrompido por el Emperador del Caos.
  Líneas Corruptas, Palabras Malformadas, Párrafos Caóticos, Manuscritos del Caos.
]]

local Enemy = {}
Enemy.__index = Enemy

local ENEMIES = {
  line = {
    name = "Línea corrupta",
    hp_max = 12,
    atk = 3,
    def = 1,
    spd = 2,
  },
  word = {
    name = "Palabra malformada",
    hp_max = 8,
    atk = 4,
    def = 0,
    spd = 6,
  },
  paragraph = {
    name = "Párrafo caótico",
    hp_max = 18,
    atk = 6,
    def = 2,
    spd = 5,
  },
  manuscript = {
    name = "Manuscrito del Caos",
    hp_max = 25,
    atk = 7,
    def = 5,
    spd = 1,
  },
}

local ENEMY_IDS = { "line", "word", "paragraph", "manuscript" }
local WEIGHTS = { 40, 30, 20, 10 }

function Enemy.chooseRandom()
  local r = math.random(1, 100)
  local acc = 0
  for i, w in ipairs(WEIGHTS) do
    acc = acc + w
    if r <= acc then
      return Enemy.new(ENEMY_IDS[i])
    end
  end
  return Enemy.new("line")
end

function Enemy.new(id)
  local data = ENEMIES[id] or ENEMIES.line
  local self = setmetatable({}, Enemy)
  self.id = id
  self.name = data.name
  self.hp = data.hp_max
  self.hp_max = data.hp_max
  self.atk = data.atk
  self.def = data.def
  self.spd = data.spd
  return self
end

function Enemy:takeDamage(amount)
  local d = math.max(1, amount - self.def)
  self.hp = math.max(0, self.hp - d)
  return d
end

function Enemy:isDead()
  return self.hp <= 0
end

return Enemy
