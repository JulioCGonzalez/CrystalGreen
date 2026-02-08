--[[
  Village pixel-art style: houses, trees, props.
  Drawn with rectangles; palette inspired by SNES JRPG villages.
  All coordinates in pixels (origin top-left of object).
]]

local T = 16  -- tile size
local village = {}

-- Palette (warm, earthy)
local C = {
  roof      = { 0.7, 0.32, 0.22 },   -- terracotta
  roofDark  = { 0.55, 0.25, 0.18 },
  wall      = { 0.35, 0.45, 0.4 },   -- teal-green
  wallDark  = { 0.28, 0.36, 0.32 },
  wood      = { 0.4, 0.28, 0.2 },    -- beams, door
  woodDark  = { 0.28, 0.2, 0.14 },
  window    = { 0.9, 0.85, 0.5 },    -- lit window
  path      = { 0.5, 0.52, 0.48 },   -- stone
  pathDark  = { 0.4, 0.42, 0.38 },
  treeTop   = { 0.25, 0.5, 0.28 },
  treeDark  = { 0.18, 0.38, 0.2 },
  trunk     = { 0.45, 0.32, 0.22 },
  barrel    = { 0.5, 0.35, 0.22 },
  barrelDark= { 0.35, 0.24, 0.15 },
}

--- House 2x2 tiles (32x32 px). x,y = top-left pixel.
function village.drawHouse(x, y)
  local w, h = 2 * T, 2 * T
  -- Roof (triangle-like: two rectangles)
  love.graphics.setColor(C.roofDark)
  love.graphics.rectangle("fill", x, y, w, 6)
  love.graphics.setColor(C.roof)
  love.graphics.rectangle("fill", x + 2, y + 2, w - 4, 5)
  love.graphics.rectangle("fill", x + 4, y + 5, w - 8, 4)
  -- Walls
  love.graphics.setColor(C.wallDark)
  love.graphics.rectangle("fill", x, y + 10, w, h - 10)
  love.graphics.setColor(C.wall)
  love.graphics.rectangle("fill", x + 2, y + 12, w - 4, h - 14)
  -- Wood beam (left)
  love.graphics.setColor(C.woodDark)
  love.graphics.rectangle("fill", x + 6, y + 10, 3, h - 10)
  -- Door
  love.graphics.setColor(C.woodDark)
  love.graphics.rectangle("fill", x + 10, y + 18, 6, 12)
  love.graphics.setColor(C.wood)
  love.graphics.rectangle("fill", x + 11, y + 19, 4, 10)
  -- Window
  love.graphics.setColor(C.window)
  love.graphics.rectangle("fill", x + 22, y + 14, 6, 6)
  love.graphics.setColor(1, 1, 1)
end

--- Small house 1x1 tile (16x16).
function village.drawSmallHouse(x, y)
  -- Roof
  love.graphics.setColor(C.roofDark)
  love.graphics.rectangle("fill", x, y, T, 4)
  love.graphics.setColor(C.roof)
  love.graphics.rectangle("fill", x + 1, y + 1, T - 2, 3)
  -- Wall
  love.graphics.setColor(C.wallDark)
  love.graphics.rectangle("fill", x, y + 5, T, T - 5)
  love.graphics.setColor(C.wall)
  love.graphics.rectangle("fill", x + 1, y + 6, T - 2, T - 8)
  -- Door
  love.graphics.setColor(C.wood)
  love.graphics.rectangle("fill", x + 5, y + 9, 4, 6)
  love.graphics.setColor(1, 1, 1)
end

--- Tree (1 tile): round top + trunk.
function village.drawTree(x, y)
  love.graphics.setColor(C.trunk)
  love.graphics.rectangle("fill", x + 5, y + 8, 4, 8)
  love.graphics.setColor(C.treeDark)
  love.graphics.rectangle("fill", x + 2, y + 2, 6, 6)
  love.graphics.setColor(C.treeTop)
  love.graphics.rectangle("fill", x + 1, y, 8, 8)
  love.graphics.setColor(1, 1, 1)
end

--- Barrel (1 tile).
function village.drawBarrel(x, y)
  love.graphics.setColor(C.barrelDark)
  love.graphics.rectangle("fill", x + 2, y + 4, T - 4, T - 6)
  love.graphics.setColor(C.barrel)
  love.graphics.rectangle("fill", x + 3, y + 5, T - 6, T - 10)
  love.graphics.setColor(C.woodDark)
  love.graphics.rectangle("fill", x + 5, y + 2, 4, 2)
  love.graphics.setColor(1, 1, 1)
end

--- Paved path tile (full 16x16).
function village.drawPath(x, y)
  love.graphics.setColor(C.pathDark)
  love.graphics.rectangle("fill", x, y, T, T)
  love.graphics.setColor(C.path)
  love.graphics.rectangle("fill", x + 2, y + 2, T - 4, T - 4)
  love.graphics.setColor(1, 1, 1)
end

--- Draw one object; obj = { type = "house"|"small_house"|"tree"|"barrel", tx, ty }
function village.drawObject(obj, tileToWorld)
  local wx, wy = tileToWorld(obj.tx, obj.ty)
  if obj.type == "house" then
    village.drawHouse(wx, wy)
  elseif obj.type == "small_house" then
    village.drawSmallHouse(wx, wy)
  elseif obj.type == "tree" then
    village.drawTree(wx, wy)
  elseif obj.type == "barrel" then
    village.drawBarrel(wx, wy)
  end
end

return village
