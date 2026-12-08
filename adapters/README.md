# Adaptadores

Cada herramienta de IA lee sus instrucciones de un sitio distinto. Los adaptadores generan esos ficheros a partir de las capas (núcleo + stack + colaborador + repo), para que haya una sola fuente.

> Pendiente: diseño de la generación y la sincronización con los repos.

## Qué lee cada herramienta

Revisado en diciembre de 2026. Las herramientas cambian rápido: revisa esta tabla con cada versión del kit.

| Fichero en el repo | Lo leen | Notas |
|---|---|---|
### Instrucciones fijas (se cargan siempre)

| Fichero en el repo | Lo leen | Notas |
|---|---|---|
| `AGENTS.md` | Copilot (agente, CLI, JetBrains), Codex, Cursor, Junie, Gemini (con el ajuste de abajo) | Estándar de facto |
| `CLAUDE.md` | Claude Code | Si existe, Claude Code ignora `AGENTS.md`. Debe contener `@AGENTS.md` para importarlo |
| `.gemini/settings.json` | Gemini CLI y Gemini Code Assist en VS Code | Por defecto Gemini busca `GEMINI.md`. Con `{"context": {"fileName": "AGENTS.md"}}` lee `AGENTS.md` |
| `.github/copilot-instructions.md` | Copilot en todos sus IDEs | |
| `.github/instructions/*.instructions.md` | Copilot | Instrucciones por ruta (`applyTo`) |

### Skills (se cargan cuando la IA cree que hacen falta)

| Carpeta | La leen | Notas |
|---|---|---|
| `.agents/skills/<skill>/SKILL.md` | Copilot, Codex, Gemini CLI, Junie | Carpeta común entre herramientas. Claude Code no la lee |
| `.claude/skills/<skill>/SKILL.md` | Claude Code y Copilot | Necesaria para Claude Code |
| `.gemini/skills/`, `.junie/skills/`, `.github/skills/` | Gemini CLI, Junie y Copilot, respectivamente | Propias de cada herramienta; no hacen falta si se usan las dos anteriores |

Con las skills en `.agents/skills` y `.claude/skills` las ven todas las herramientas de la tabla. Es la alternativa cuando no se puede usar el plugin activado por proyecto (decisión 0014). Las skills del kit no se instalan en la carpeta del usuario, porque condicionarían todos sus repos.

### Casos por verificar

- **Gemini Code Assist en JetBrains (IntelliJ, Rider…):** su modo agente no usa Gemini CLI por debajo, así que no está claro qué ficheros de contexto y qué skills lee. Hay que probarlo. Alternativa: usar Gemini CLI desde el terminal del IDE.
- **Skills en Copilot para JetBrains:** llegaron en preview en febrero de 2026 y hay que activarlas en los ajustes del agente. En la prueba funcionaron (fase 1).
- **Plugins activados por proyecto en Copilot para JetBrains:** no funciona. Rider usa el plugin en todos los proyectos, aunque el repo no lo active (fase 2, hallazgo 16). Reportado a GitHub ([#2257](https://github.com/microsoft/copilot-intellij-feedback/issues/2257)).

## Plugins

Cada herramienta tiene su forma de empaquetar un plugin y de activarlo solo en un proyecto:

| Herramienta | Empaquetado | Activación por proyecto |
|---|---|---|
| Claude Code | `.claude-plugin/` (plugin y marketplace; un repo de GitHub vale como marketplace) | `.claude/settings.json`, con `extraKnownMarketplaces` y `enabledPlugins`. Cada persona lo instala una vez por clon con `claude plugin install <plugin>@<marketplace> --scope project` |
| Copilot | `.github/plugin/`, con un formato casi igual al de Claude Code | `.github/copilot/settings.json`. Documentado para VS Code, Copilot CLI y la app de Copilot. En JetBrains no se respeta (hallazgo 16) |
| Gemini CLI | Extensiones de Gemini CLI | Por estudiar (Gemini en pausa, decisión 0013) |
| Resto | — | Copiar las skills al repo (`.agents/skills`) |

Enfoque elegido (decisión 0014): craft-ia es el marketplace y publica un plugin común (`craft-ia-core`) y uno por lenguaje (`craft-ia-<stack>`). Cada repo activa el común más el de sus lenguajes, con el fichero de ajustes de cada herramienta. Nada del kit se instala a nivel de usuario. En cada repo, además, lo mínimo: un `AGENTS.md` corto, un `CLAUDE.md` que lo importa, `.craft-ia/collaborator.md` y la configuración de los linters. Las plantillas están en `templates/repository/` y la guía completa en [`docs/usage.md`](../docs/usage.md).
