# Crónicas del Cristal Verde

JRPG didáctico donde **aprender Neovim es la mecánica central**. El mundo de **Textoria** está construido sobre pergaminos de código; tú eres un **Vimante** que restaura la Edición Modal frente al Emperador del Caos.

Desarrollado con **LÖVE (Love2D)** y **Lua**.

## Requisitos

- [LÖVE 11.x](https://love2d.org/) (Love2D)

## Cómo ejecutar

```bash
love .
# o:
love /ruta/a/CrystalGreen
```

## Controles (comandos Neovim)

| Contexto | Teclas |
| -------- | ------ |
| **Mundo** | `h` `j` `k` `l` — mover (izq, abajo, arriba, der) |
| **Combate** | `x` = atacar (carácter), `dw` = fuerte (palabra), `dd` = línea; `Esc` = huir |
| **Salir** | `Esc` (en el mundo) |

## Estructura del proyecto

```
CrystalGreen/
├── main.lua           # Entrada, máquina de estados
├── conf.lua           # Configuración LÖVE
├── docs/
│   └── DESIGN.md      # Guion completo (actos I–V, comandos, narrativa)
├── src/
│   ├── constants.lua
│   ├── states/        # Boot, World, Battle
│   ├── entities/      # Player, Enemy (Líneas Corruptas, etc.)
│   ├── world/         # Map
│   └── combat/        # Battle (x, dw, dd, Esc)
└── README.md
```

## Contenido actual

- **Acto I:** Movimiento con `h` `j` `k` `l` en el mapa de Textoria.
- **Acto II:** Combate contra Líneas Corruptas usando `x`, `dw`, `dd` y huida con `Esc`.
- Enemigos: Línea corrupta, Palabra malformada, Párrafo caótico, Manuscrito del Caos.

El guion completo (Santuario Modo Insertar, Biblioteca, Jefe final) está en [docs/DESIGN.md](docs/DESIGN.md).

*"No escribes más rápido. Piensas mejor."*
