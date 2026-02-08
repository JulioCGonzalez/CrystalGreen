--[[
  Initial world map: grass, forest edges, village, water.
  Ground: 1=grass, 2=forest, 3=town, 4=water.
  Collision: 1=block (borders + water).
]]

local Map = require("src.map.map")

local W, H = 32, 24

local function buildInitialMap()
  local self = Map.new(W, H)
  -- Fill grass
  for y = 1, H do
    for x = 1, W do
      self.ground[y][x] = 1
      self.collision[y][x] = 0
    end
  end
  -- Borders blocked
  for x = 1, W do
    self.collision[1][x] = 1
    self.collision[H][x] = 1
  end
  for y = 1, H do
    self.collision[y][1] = 1
    self.collision[y][W] = 1
  end
  -- Forest strip (north and east edges)
  for x = 2, W - 1 do
    if x <= 8 or x >= W - 6 then
      self.ground[2][x] = 2
      self.ground[3][x] = 2
    end
  end
  for y = 2, H - 1 do
    if y <= 5 or y >= H - 4 then
      self.ground[y][2] = 2
      self.ground[y][3] = 2
      self.ground[y][W - 2] = 2
      self.ground[y][W - 1] = 2
    end
  end
  -- Village area: town ground (3) and paths (5)
  for ty = 9, 17 do
    for tx = 5, 13 do
      self.ground[ty][tx] = 3
    end
  end
  -- Path through village (stone tiles)
  for tx = 6, 12 do
    self.ground[13][tx] = 5
    self.ground[14][tx] = 5
  end
  for ty = 10, 15 do
    self.ground[ty][7] = 5
    self.ground[ty][10] = 5
  end
  -- Houses (2x2) and collision
  local function blockHouse(ax, ay)
    self.collision[ay][ax] = 1
    self.collision[ay][ax + 1] = 1
    self.collision[ay + 1][ax] = 1
    self.collision[ay + 1][ax + 1] = 1
  end
  blockHouse(5, 9)   -- house north-west
  blockHouse(8, 9)   -- house north-center
  blockHouse(11, 9)  -- house north-east
  blockHouse(6, 12)  -- house south-west
  blockHouse(9, 12)  -- house south-center (main square)
  -- Small houses (1x1) + collision
  self.collision[11][5] = 1
  self.collision[15][11] = 1
  self.collision[16][8] = 1
  -- Trees (decorative, no collision)
  -- Barrels (decorative, no collision)
  self.objectList = {
    { type = "house",     tx = 5,  ty = 9  },
    { type = "house",     tx = 8,  ty = 9  },
    { type = "house",     tx = 11, ty = 9  },
    { type = "house",     tx = 6,  ty = 12 },
    { type = "house",     tx = 9,  ty = 12 },
    { type = "small_house", tx = 5,  ty = 11 },
    { type = "small_house", tx = 11, ty = 15 },
    { type = "small_house", tx = 8,  ty = 16 },
    { type = "tree",      tx = 12, ty = 10 },
    { type = "tree",      tx = 5,  ty = 14 },
    { type = "tree",      tx = 12, ty = 14 },
    { type = "barrel",    tx = 7,  ty = 14 },
    { type = "barrel",    tx = 11, ty = 13 },
    { type = "barrel",    tx = 8,  ty = 15 },
  }
  -- Water (river strip): tile 4 + collision
  for tx = 18, 22 do
    for ty = 4, H - 4 do
      self.ground[ty][tx] = 4
      self.collision[ty][tx] = 1
    end
  end
  return self
end

return {
  build = buildInitialMap,
  width = W,
  height = H,
}
