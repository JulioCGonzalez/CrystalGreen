# CrystalGreen – Design and technical guide

## 1. Recommended stack

- **Engine:** LÖVE (Love2D) – 2D, lightweight, flexible.  
- **Language:** Lua 5.1 / LuaJIT (as used by LÖVE).

### Libraries

| Purpose     | Library          |
|------------|------------------|
| OOP        | classic.lua or middleclass |
| Collisions | bump.lua         |
| Animation  | anim8            |
| Camera     | hump.camera      |
| States     | hump.gamestate   |
| UI         | SUIT or simple custom |
| Save       | serpent          |

Do not try to build everything from scratch at first; use these (or equivalents) where they fit.

## 2. SNES-style presentation

- **Base resolution:** 256×224 (NTSC SNES) or 320×240. Scale in window.  
- **Scaling:** `love.graphics.setDefaultFilter("nearest", "nearest")`.  
- **Tiles:** 16×16 px or 8×8 px.  
- **Palette:** Limit to 16–32 colours per tileset.  
- **No smooth scaling** on pixel art.

## 3. Project structure

See README for the full tree. Important parts:

- **core/** – Game loop, state machine, camera.  
- **map/** – Map grid, tiles, later TMX (STI).  
- **entities/** – Player, NPCs.  
- **battle/** – Battle logic, turn order.  
- **ui/** – Menus.  
- **data/** – items.lua, spells.lua, enemies.lua (data only).

## 4. Map system (SNES-style)

- **Target:** Use Tiled (`.tmx`) and load with **Simple Tiled Implementation (STI)**.  
- Example: `map = sti("assets/maps/forest.tmx")`.  
- **Layers:** e.g. `ground`, `objects`, `collision`, `events`.

## 5. Movement (classic JRPG)

- **Grid-based** movement.  
- **4 directions**, constant speed.  
- **Simple collision** (tile or bump).  
- Example idea: `if input == "up" then player.y = player.y - tileSize end`.

## 6. Turn-based combat (SNES-style)

- **Flow:** Transition (fade/swirl) → Battle state.  
- **Turns:** Player → Enemy (or speed-based later).  
- **Menu:** Attack, Magic, Item, Run.  
- **Data:** Keep stats in data (e.g. `enemies.lua`): name, hp, atk, def.

## 7. Story – CrystalGreen

- CrystalGreen is the crystal that keeps the world’s natural harmony.  
- Something is corrupting it; forests are dying.  
- Themes: nature vs corruption, ancient kingdom, humble hero, sacrifice.

## 8. Audio (SNES-style)

- **Formats:** .ogg or .wav.  
- **Style:** Chiptune / SNES-like soundfonts.  
- **Structure:** Simple channels, short loops.

## 9. Roadmap

1. **Phase 1 – Tech base:** Window, player on map, collisions, camera.  
2. **Phase 2 – JRPG core:** TMX maps, NPCs, full turn-based battle.  
3. **Phase 3 – Content:** Story, magic, items, bosses.

## 10. Next steps

- Put the **player on a tile map**.  
- Add **movement and simple animation**.  
- Add **collisions**.  
- Optionally: full combat loop, first map in Tiled, pixel-art style guide.
