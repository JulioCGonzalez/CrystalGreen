--[[
  Crónicas del Cristal Verde
  Configuración de LÖVE
]]

function love.conf(t)
  t.identity = "crystal-green"
  t.version = "11.4"
  t.console = false

  t.window.title = "Crónicas del Cristal Verde"
  t.window.width = 640
  t.window.height = 576
  t.window.resizable = true
  t.window.minwidth = 320
  t.window.minheight = 288
  t.window.vsync = 1

  -- Resolución lógica (estilo SNES/FF)
  t.window.highdpi = false
end
