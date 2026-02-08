--[[
  CrystalGreen - SNES-style JRPG
  Configuration (LÖVE 11.x)
  Base resolution: 256×224 (NTSC SNES) or 320×240; scale with nearest filter.
]]

function love.conf(t)
  t.identity = "crystal-green"
  t.version = "11.4"
  t.console = false

  t.window.title = "CrystalGreen"
  t.window.width = 512
  t.window.height = 448
  t.window.resizable = true
  t.window.minwidth = 256
  t.window.minheight = 224
  t.window.vsync = 1
end
