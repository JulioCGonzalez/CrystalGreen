--[[
  Tile drawing: 16×16 placeholder colors per tile type.
  Replace with sprite batch / tileset when assets are ready.
]]

local TILE_COLORS = {
  [1] = { 0.35, 0.55, 0.35 },   -- grass
  [2] = { 0.25, 0.4, 0.25 },    -- forest
  [3] = { 0.45, 0.42, 0.38 },   -- town ground (dirt)
  [4] = { 0.25, 0.35, 0.55 },   -- water
  [5] = { 0.48, 0.5, 0.46 },    -- village path (stone)
}

local TW, TH = 16, 16

function drawTile(gid, x, y)
  local c = TILE_COLORS[gid] or TILE_COLORS[1]
  love.graphics.setColor(c)
  love.graphics.rectangle("fill", x, y, TW, TH)
  love.graphics.setColor(1, 1, 1)
end

return {
  drawTile = drawTile,
  TILE_W = TW,
  TILE_H = TH,
}
