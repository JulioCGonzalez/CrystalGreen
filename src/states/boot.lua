--[[ Estado inicial: carga recursos y pasa al mundo o título ]]

local setState = setState

local boot = {
  timer = 0,
  duration = 0.5,
}

function boot.load()
  -- Aquí iría carga de imágenes, fuentes, etc.
end

function boot.enter()
  boot.timer = 0
end

function boot.update(dt)
  boot.timer = boot.timer + dt
  if boot.timer >= boot.duration then
    setState("world")
  end
end

function boot.draw()
  love.graphics.clear(0.08, 0.1, 0.15)
  love.graphics.setColor(0.9, 0.95, 1)
  love.graphics.print("Crónicas del Cristal Verde", 72, 100)
  love.graphics.setColor(0.7, 0.8, 0.9)
  love.graphics.print("Textoria", 130, 122)
  love.graphics.setColor(0.5, 0.65, 0.8)
  love.graphics.print("Presiona Esc... y despierta.", 60, 160)
  love.graphics.setColor(0.6, 0.65, 0.7)
  love.graphics.print("Cargando...", 130, 200)
end

return boot
