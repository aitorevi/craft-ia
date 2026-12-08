# Plantillas

Lo que se copia a cada repo que adopta el kit. Las capas 3 (colaborador) y 4 (repo) viven en el repo del colaborador, nunca en craft-ia (decisión 0003).

Se rellenan en inglés, porque las lee la IA. Los términos del dominio sin buena traducción se mantienen en el idioma del negocio y se recogen en el glosario.

## `repository/`: se copia a la raíz del repo

| Fichero | Para qué |
|---|---|
| `AGENTS.md` | Lo que la IA lee siempre: qué es el repo, comandos, mapa de la arquitectura, normas obligatorias y cuándo usar cada skill. Se rellenan las partes entre `<…>`; las normas obligatorias y las líneas de skills vienen del kit y no se tocan |
| `CLAUDE.md` | Una sola línea, `@AGENTS.md`, para que Claude Code lea el `AGENTS.md` |
| `.claude/settings.json` | Activa los plugins del kit en Claude Code, solo en este repo |
| `.github/copilot/settings.json` | Activa los plugins del kit en Copilot, solo en este repo |

En los dos ficheros de ajustes, `craft-ia-core` se deja siempre, y `craft-ia-<stack>` se sustituye por el plugin de cada lenguaje del repo (una línea por lenguaje).

## `collaborator/`: se copia a `.craft-ia/collaborator.md`

Contexto, glosario, convenciones propias y restricciones del colaborador. Es igual en todos sus repos: se rellena una vez y se copia a cada uno.

La guía completa de uso está en [`docs/usage.md`](../docs/usage.md).
