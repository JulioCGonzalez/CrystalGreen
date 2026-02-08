# Crónicas del Cristal Verde — Guion de gameplay

JRPG didáctico donde **aprender Neovim es la mecánica central**. Mundo: **Textoria**. Tú eres un **Vimante**.

---

## Mundo y premisa

El mundo de **Textoria** está construido sobre antiguos pergaminos de código. La energía vital del reino, el **Flujo**, se mantiene gracias a un arte olvidado: **la Edición Modal**.

El **Emperador del Caos** ha corrompido los manuscritos sagrados. Tu misión: **restaurar el conocimiento de Neovim y devolver el orden al mundo**.

- **Protagonista:** Vimante Iniciado (nombre editable, ej. *Nvim hero*).
- **Arma:** El Cursor.
- **Recurso:** Concentración (se gasta con comandos complejos).

---

## Mecánica central

Todo el gameplay se basa en **comandos reales de Neovim**:

| Contexto   | Uso en el juego        |
| ---------- | ----------------------- |
| Movimiento | Navegación (h, j, k, l) |
| Combate    | Edición de texto (x, dw, dd) |
| Magia      | Comandos avanzados      |
| Jefes      | Retos combinados bajo presión |

---

## ACTO I – La Aldea del Modo Normal

**Cinemática:** *“Presiona Esc… y despierta.”*

**Maestro Modal:** *“El verdadero poder está en moverse sin escribir.”*

### Tutorial: Movimiento básico

| Acción      | Comando Neovim |
| ----------- | ----------------- |
| Avanzar     | `l` (derecha)     |
| Retroceder  | `h` (izquierda)   |
| Subir       | `k` (arriba)      |
| Bajar       | `j` (abajo)       |
| Mirar rápido| `w`, `b` (saltos) |

🔓 **Habilidad:** *Paso Preciso* — Navegación sin flechas.

---

## ACTO II – Las Ruinas del Texto Corrupto

**Enemigos:** Fragmentos de texto malformados (Líneas Corruptas).

### Combate por turnos (edición real)

| Acción                    | Comando | Daño   |
| ------------------------- | ------- | ------ |
| Atacar (borrar carácter)  | `x`     | Bajo   |
| Ataque fuerte (palabra)   | `dw`    | Medio  |
| Ataque total (línea)      | `dd`    | Alto   |
| Huir                      | `Esc`   | —      |

*“Cada golpe es exacto. No hay movimientos inútiles.”*

🔓 **Habilidad:** *Corte de Precisión* — Operadores (d, c, y).

---

## ACTO III – Santuario del Modo Insertar

*“Para crear, debes entrar al flujo.”*

| Acción            | Comando     |
| ----------------- | ----------- |
| Entrar al flujo   | `i`, `a`, `o` |
| Salir con control | `Esc`       |

✨ *Invocación de Texto* — Insertar como herramienta puntual.

---

## ACTO IV – La Biblioteca de los Sabios

Sin combates; desafíos de eficiencia.

| Reto                 | Comando    |
| -------------------- | ---------- |
| Buscar conocimiento  | `/texto`   |
| Repetir acción       | `.`        |
| Copiar pergamino     | `yy`       |
| Pegar sabiduría      | `p`        |

*“La repetición es maestría.”*

---

## ACTO V – Jefe: El Emperador del Caos

- Saltar entre bloques → `{` `}`
- Reemplazar corrupción → `:%s/viejo/nuevo/g`
- Ejecutar rituales → `:wq`  
Todo bajo límite de tiempo.

**Victoria:** *“No escribes más rápido. Piensas mejor.”*  
**Has dominado los fundamentos de Neovim.**

---

## Contenido post-juego (futuro)

- Plugins como artefactos (Telescope, LSP, Treesitter).
- Macros como invocaciones antiguas.
- Buffs por usar vim motions sin errores.
