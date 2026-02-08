--[[
  Simple menu UI for battle and pause.
  Can be replaced with SUIT or custom widgets.
]]

local Menu = {}
Menu.__index = Menu

function Menu.new(options)
  local self = setmetatable({}, Menu)
  self.options = options or {}
  self.index = 1
  return self
end

function Menu:up()
  self.index = self.index - 1
  if self.index < 1 then self.index = #self.options end
end

function Menu:down()
  self.index = self.index + 1
  if self.index > #self.options then self.index = 1 end
end

function Menu:select()
  return self.options[self.index]
end

function Menu:draw(x, y)
  for i, opt in ipairs(self.options) do
    local prefix = (i == self.index) and "> " or "  "
    love.graphics.print(prefix .. (opt.label or opt), x, y + (i - 1) * 16)
  end
end

return Menu
