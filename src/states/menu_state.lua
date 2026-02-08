--[[
  Main menu: title and options (New Game, Quit).
  No camera; drawn in screen space.
]]

local State = require("src.core.state")

local menu_state = {}
menu_state.useCamera = false

local options = { "New Game", "Quit" }
local selected = 1

function menu_state.enter()
  selected = 1
end

function menu_state.exit()
end

function menu_state.update(dt)
end

function menu_state.draw()
  love.graphics.clear(0.08, 0.12, 0.18)
  -- Title
  love.graphics.setColor(0.3, 0.75, 0.4)
  love.graphics.print("CrystalGreen", 64, 48)
  love.graphics.setColor(0.5, 0.7, 0.55)
  love.graphics.print("The crystal that keeps the world alive.", 24, 72)
  -- Menu
  for i, opt in ipairs(options) do
    local x, y = 96, 110 + (i - 1) * 24
    if i == selected then
      love.graphics.setColor(1, 0.95, 0.8)
      love.graphics.print("> " .. opt .. " <", x - 8, y)
    else
      love.graphics.setColor(0.7, 0.75, 0.8)
      love.graphics.print(opt, x, y)
    end
  end
  love.graphics.setColor(0.5, 0.55, 0.6)
  love.graphics.print("Arrow keys / W S  Select    Enter  Confirm", 24, 200)
  love.graphics.setColor(1, 1, 1)
end

function menu_state.keypressed(key)
  local k = key:lower()
  if k == "up" or k == "w" then
    selected = selected - 1
    if selected < 1 then selected = #options end
  elseif k == "down" or k == "s" then
    selected = selected + 1
    if selected > #options then selected = 1 end
  elseif k == "return" or k == "space" then
    if options[selected] == "New Game" then
      State.switch("map")
    elseif options[selected] == "Quit" then
      love.event.quit()
    end
  end
end

return menu_state
