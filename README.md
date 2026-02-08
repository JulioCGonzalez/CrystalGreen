# CrystalGreen

A 2D SNES-style JRPG built with **Lua** and **LÖVE (Love2D)**. The crystal that keeps the world’s natural harmony is being corrupted—and the forests are dying.

- **Engine:** LÖVE 11.x  
- **Language:** Lua 5.1 / LuaJIT  
- **Style:** 256×224 (NTSC SNES), 16×16 tiles, nearest-neighbour scaling  

## Recommended stack (optional)

| Purpose    | Library        |
|-----------|----------------|
| OOP       | classic.lua / middleclass |
| Collision | bump.lua       |
| Animation | anim8          |
| Camera    | hump.camera    |
| States    | hump.gamestate |
| UI        | SUIT or custom |
| Save      | serpent        |

The project runs with minimal built-in implementations. You can replace them with the libraries above when you add them under `lib/`.

## Project structure

```
CrystalGreen/
├── main.lua
├── conf.lua
├── assets/
│   ├── gfx/
│   ├── sfx/
│   └── music/
├── src/
│   ├── core/
│   │   ├── game.lua
│   │   ├── state.lua
│   │   └── camera.lua
│   ├── map/
│   │   ├── map.lua
│   │   └── tiles.lua
│   ├── entities/
│   │   ├── player.lua
│   │   └── npc.lua
│   ├── battle/
│   │   ├── battle.lua
│   │   └── turn.lua
│   ├── states/
│   │   ├── map_state.lua
│   │   └── battle_state.lua
│   ├── ui/
│   │   └── menu.lua
│   └── data/
│       ├── items.lua
│       ├── spells.lua
│       └── enemies.lua
└── docs/
```

## How to run

Install [LÖVE 11.x](https://love2d.org/), then:

```bash
love .
```

From the project root. Controls: **Arrow keys** or **WASD** to move on the map, **Esc** to quit.

## Roadmap

- **Phase 1 – Tech base:** Window, player on map, collisions, camera  
- **Phase 2 – JRPG core:** TMX maps (STI), NPCs, full turn-based battle  
- **Phase 3 – Content:** Story, magic, items, bosses  

## Story (optional)

*CrystalGreen* is the crystal that sustains the world’s balance. Something is corrupting it, and the forests are dying. Classic themes: nature vs corruption, ancient kingdom, humble hero, final sacrifice.

## License

See [LICENSE](LICENSE).
