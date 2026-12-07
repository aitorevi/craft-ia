# Adaptadores

Cada herramienta de IA lee sus instrucciones de un sitio distinto. Los adaptadores generan esos ficheros a partir de las capas (núcleo + stack + colaborador + repo), para que haya una sola fuente.

> Pendiente: diseño de la generación y la sincronización con los repos.

## Qué lee cada herramienta

Revisado en diciembre de 2026. Las herramientas cambian rápido: revisa esta tabla con cada versión del kit.

| Fichero en el repo | Lo leen | Notas |
|---|---|---|
| `AGENTS.md` | Copilot (agente, CLI, JetBrains), Codex, Cursor, Junie… | Estándar de facto |
| `CLAUDE.md` | Claude Code | Si existe, Claude Code ignora `AGENTS.md`. Debe contener `@AGENTS.md` para importarlo |
| `.github/copilot-instructions.md` | Copilot en todos sus IDEs | |
| `.github/instructions/*.instructions.md` | Copilot | Instrucciones por ruta (`applyTo`) |
| `.claude/skills/<skill>/SKILL.md` | Claude Code y Copilot | Ubicación común para las skills |
| `.github/skills/`, `.agents/skills/` | Copilot | Claude Code no las lee |

## Plugins

El estándar Agent Plugins 1.0 empaqueta skills y servidores MCP en un plugin instalable. Hoy funciona en VS Code y Copilot CLI, pero no en los IDEs de JetBrains ni de forma nativa en Claude Code. Por eso la vía base del kit es dejar los ficheros en cada repo; el plugin puede ser una vía adicional.
