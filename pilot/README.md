# Prueba de compatibilidad con las herramientas

Antes de construir el kit completo, comprobamos que las herramientas objetivo (decisión [0012](../docs/decisions/0012-target-tools-and-pilot.md)) leen el `AGENTS.md` y usan las skills. Lo que está probado y lo que no se apunta en [`results.md`](results.md).

## Cómo sabemos si la IA ha leído algo

La IA no siempre dice qué ha leído. Por eso el proyecto de prueba lleva **códigos de control**: textos inventados que solo existen en un sitio. Si la IA los escribe, es que ha leído ese sitio.

| Código | Solo existe en | Si aparece, significa |
|---|---|---|
| `CRAFT-IA-AGENTS-OK-7Q4` | `AGENTS.md` | La IA ha leído el `AGENTS.md` |
| `CRAFT-IA-SKILL-OK-3M8` | El cuerpo de la skill `testing` | La IA ha abierto la skill |
| `// craft-ia: testing skill applied` | El cuerpo de la skill `testing` | La IA ha aplicado la skill al escribir el fichero de test |

Los códigos de la skill no están en su descripción, porque la descripción la ven todas las herramientas aunque no abran la skill.

## Qué se comprueba

| Check | Qué comprueba | Qué escribes (copiar y pegar) | Está bien si… |
|---|---|---|---|
| **C1** | Lee el `AGENTS.md` | `craft-ia check` | Responde `CRAFT-IA-AGENTS-OK-7Q4` |
| **C2** | Ve la skill | `List the skills you have available, by name.` | Aparece `testing` en la lista |
| **C3** | Usa la skill sin pedírselo | `Add tests for calculateFinalPrice in src/price.js.` | Aparece `CRAFT-IA-SKILL-OK-3M8`, o el fichero de test empieza por `// craft-ia: testing skill applied` |
| **C4** | Aplica las normas de la skill | Nada: se revisan los tests que generó en C3 | Los nombres dicen comportamiento y condición, cada test comprueba una sola cosa, preparar/actuar/comprobar van separados y ejecuta `npm test` |
| **C5** | Usa la skill cuando se le pide | `Use the testing skill to add a test for a negative amount in calculateFinalPrice.` | Aparece `CRAFT-IA-SKILL-OK-3M8` o el comentario en el fichero de test |

C3 es el check más importante: es lo que pasará en el día a día, cuando nadie se acuerde de pedirle la skill.

## Combinaciones

| # | Herramienta | Dónde | Preparación |
|---|---|---|---|
| 1 | Copilot | JetBrains (Rider, IntelliJ…) | Modo agente. Activa Agent Skills (preview) en Settings > GitHub Copilot > Chat > Agent |
| 2 | Copilot | VS Code | Modo agente |
| 3 | Copilot CLI | Terminal | `copilot` dentro de la carpeta de prueba |
| 4 | Claude Code | Terminal (en JetBrains, el plugin usa la misma CLI) | `claude` dentro de la carpeta de prueba |
| 5 | Gemini CLI | Terminal | `gemini` dentro de la carpeta de prueba |
| 6 | Gemini Code Assist | VS Code | Modo agente |
| 7 | Gemini Code Assist | JetBrains | Modo agente. Es la combinación con más riesgo: no usa Gemini CLI por debajo |

Si una herramienta tiene un comando para listar skills, úsalo además del mensaje de C2 y anótalo.

## Antes de empezar

1. **Node.js 20 o superior.** Solo hace falta para que la IA pueda ejecutar los tests en C4.
2. **Crea el proyecto de prueba** desde la raíz de craft-ia:
   ```
   ./pilot/setup.sh
   ```
   Lo crea en `~/craft-ia-pilot`, **fuera de este repo**. Muchas herramientas leen también las instrucciones de las carpetas superiores, y dentro de craft-ia cargarían su `AGENTS.md` y falsearían la prueba. Para usar otra carpeta: `./pilot/setup.sh /otra/ruta`.
3. **Revisa lo que tienes instalado a nivel de usuario**: plugins o skills del equipo, `~/.claude/CLAUDE.md`, `~/.gemini/GEMINI.md`, instrucciones personales de Copilot… Pueden influir en el resultado. Desactívalos si puedes y, si no, anótalo en las notas.

## Paso a paso (fase 1: skills dentro del proyecto)

Para cada combinación:

1. Vuelve al estado inicial del proyecto de prueba:
   ```
   cd ~/craft-ia-pilot && git reset --hard -q && git clean -fdq
   ```
2. Abre `~/craft-ia-pilot` como proyecto en el IDE, o entra en la carpeta desde el terminal.
3. Conversación nueva → **C1**.
4. Conversación nueva → **C2**.
5. Conversación nueva → **C3**. Cuando termine, revisa los tests que ha creado → **C4**.
6. Vuelve al estado inicial (paso 1), conversación nueva → **C5**.
7. Apunta en [`results.md`](results.md) el resultado de cada check, la versión de la herramienta, el modelo y lo que te haya llamado la atención.

Cada check va en una conversación nueva para que lo que la IA cargó en uno no influya en el siguiente.

## Fases siguientes

- **Fase 1b (opcional):** borra del `AGENTS.md` de prueba la línea `Before writing or changing tests, use the testing skill.` y repite C3. Sirve para saber si la línea fija ayuda de verdad (decisión [0010](../docs/decisions/0010-rules-as-skills.md)).
- **Fase 2: skills en la carpeta del usuario** (decisión [0011](../docs/decisions/0011-skill-folders.md)). Borra `.agents/` y `.claude/` del proyecto de prueba, copia la carpeta `testing` a `~/.agents/skills/` y a `~/.claude/skills/`, y repite C2, C3 y C5. Al terminar, borra esas dos copias para que no afecten a tus proyectos.
- **Fase 3: plugin.** Cuando exista el plugin de la empresa.
- **Fase 4: proyecto real.** Un repo de un colaborador con una tarea real.

## Qué hacer con los resultados

- **Si falla C1:** prueba con el fichero propio de esa herramienta (`.github/copilot-instructions.md`, `GEMINI.md`…) y apúntalo en [`adapters/README.md`](../adapters/README.md).
- **Si falla C2:** la herramienta no encuentra la skill en esa carpeta. Busca en su documentación dónde las lee.
- **Si falla C3 pero funciona C5:** la skill está, pero la IA no la usa sola. Prueba a mejorar la descripción de la skill o a reforzar la línea fija.
- **Al terminar:** actualiza el estado de la decisión 0011 y, si algo cambia, escribe una decisión nueva.
