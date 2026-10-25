# Agentes de IA (`folke/sidekick.nvim`)

Definido en `lua/plugins/ai.lua`. Abre el CLI real del agente (claude, codex,
opencode, pi…) en un split de terminal a la derecha y le envía contexto del
código. El plugin solo se carga al usar uno de los atajos o `:Sidekick`.

> Las sesiones viven dentro de Neovim (sin tmux/zellij). Si Neovim corre en
> herdr, la sesión sobrevive al desconectarse; al cerrar Neovim se cierra el
> agente (claude/codex permiten retomar con `--continue` / `resume`).

## Atajos globales

| Modo       | Atajo        | Acción                                                  |
| ---------- | ------------ | ------------------------------------------------------- |
| n          | `<leader>aa` | Mostrar/ocultar el último agente                        |
| n          | `<leader>as` | Elegir agente (solo los instalados)                     |
| n          | `<leader>ac` | Mostrar/ocultar Claude                                  |
| n          | `<leader>ax` | Mostrar/ocultar Codex                                   |
| n          | `<leader>ad` | Cerrar la sesión del agente                             |
| n, x       | `<leader>at` | Enviar `{this}` (posición del cursor o rango visual)    |
| n          | `<leader>af` | Enviar `{file}` (archivo actual)                        |
| x          | `<leader>av` | Enviar `{selection}` (texto seleccionado)               |
| n, x       | `<leader>ap` | Elegir un prompt (fix, explain, review, tests…)         |
| n, t, i, x | `<C-.>`      | Ir al agente (necesita una terminal que envíe `<C-.>`)  |

## Dentro de la ventana del agente

| Modo | Atajo           | Acción                                       |
| ---- | --------------- | -------------------------------------------- |
| t    | `<C-p>`         | Insertar un prompt o contexto                |
| n, t | `<C-f>`/`<C-b>` | Adjuntar un archivo / buffer (picker)        |
| n, t | `<C-.>`         | Ocultar la ventana                           |
| n, t | `<C-z>`         | Volver al código sin ocultar el agente       |
| t    | `<C-q>`         | Pasar a modo normal (scroll, copiar)         |
| n    | `q` / `<C-q>`   | Ocultar la ventana                           |
| t    | `<C-h>`         | Ir a la ventana de la izquierda              |

## Flujos típicos

- **Fix de un bloque:** seleccionar en visual → `<leader>ap` → `fix`.
- **Preguntar por un bloque:** seleccionar → `<leader>at` y escribir la pregunta
  en el agente.
- **Archivo:** `<leader>ap` → `review`, o `<leader>af` y preguntar.
- **Diagnósticos:** `<leader>ap` → `diagnostics` (archivo) o `diagnostics_all`.
- **Repositorio completo:** `<leader>aa` y preguntar; el agente corre en el
  directorio de trabajo actual.
- **Cambiar de agente:** `<leader>as`.

## Placeholders de contexto

`{this}`, `{position}`, `{line}`, `{selection}`, `{file}`, `{buffers}`,
`{function}`, `{class}`, `{diagnostics}`, `{diagnostics_all}`, `{quickfix}`.

## Comandos

| Comando                  | Descripción                                 |
| ------------------------ | ------------------------------------------- |
| `:Sidekick cli toggle`   | Mostrar/ocultar el agente                   |
| `:Sidekick cli select`   | Elegir agente                               |
| `:checkhealth sidekick`  | Ver qué agentes están instalados            |

## Agregar un agente

claude, codex, opencode, pi, gemini, aider, crush, cursor, copilot, grok, qwen
y amazon_q ya están predefinidos: basta instalar el CLI para que aparezca en
`<leader>as`. Para uno que no esté en la lista, en `lua/plugins/ai.lua`:

```lua
cli = {
  tools = {
    mi_agente = { cmd = { "mi-agente", "--flag" } },
  },
},
```
