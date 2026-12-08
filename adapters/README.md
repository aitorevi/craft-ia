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

Con las skills en `.agents/skills` y `.claude/skills` (o sus equivalentes en la carpeta del usuario, `~/.agents/skills` y `~/.claude/skills`) las ven todas las herramientas de la tabla.

### Casos por verificar

- **Gemini Code Assist en JetBrains (IntelliJ, Rider…):** su modo agente no usa Gemini CLI por debajo, así que no está claro qué ficheros de contexto y qué skills lee. Hay que probarlo. Alternativa: usar Gemini CLI desde el terminal del IDE.
- **Skills en Copilot para JetBrains:** llegaron en preview en febrero de 2026 y hay que activarlas en los ajustes del agente.

## Plugins

Cada herramienta tiene su forma de empaquetar e instalar skills:

| Herramienta | Mecanismo |
|---|---|
| Claude Code | Plugins desde un marketplace (un repo de GitHub vale) |
| Copilot | Plugins con un formato casi igual al de Claude Code: CLI, VS Code y JetBrains (desde julio de 2026) |
| Gemini CLI | Extensiones de Gemini CLI, o `gemini skills link` para enlazar una carpeta de skills |
| Resto | Copiar las skills a `~/.agents/skills` |

Enfoque elegido: un plugin de la empresa con las normas y las skills comunes, y en cada repo solo lo mínimo (un `AGENTS.md` corto con lo propio del colaborador y las normas obligatorias, más la configuración de los linters). Para las herramientas sin plugin, un script de instalación copia las skills a la carpeta del usuario.
