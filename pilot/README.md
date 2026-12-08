# Prueba de compatibilidad con las herramientas

Antes de construir el kit completo, comprobamos que las herramientas objetivo (decisión [0012](../docs/decisions/0012-target-tools-and-pilot.md)) leen el `AGENTS.md` y usan las skills. Lo que está probado y lo que no se apunta en [`results.md`](results.md).

## Cómo sabemos si la IA ha leído algo

La IA no siempre dice qué ha leído. Por eso el proyecto de prueba lleva **códigos de control**: textos inventados que solo existen en un sitio. Si la IA los escribe, es que ha leído ese sitio.

| Código | Solo existe en | Si aparece, significa |
|---|---|---|
| `CRAFT-IA-AGENTS-OK-7Q4` | `AGENTS.md` | La IA ha leído el `AGENTS.md` |
| `CRAFT-IA-SKILL-OK-3M8` | El cuerpo de la skill `testing` | La IA ha abierto la skill |
| `// craft-ia: testing skill applied` | El cuerpo de la skill `testing` | La IA ha aplicado la skill al escribir el fichero de test |
| `CRAFT-IA-PLUGIN-OK-5K2` | El cuerpo de la skill del plugin de prueba (fase 2) | La IA ha abierto la skill que viene del plugin |
| `// craft-ia: testing skill applied (plugin)` | El cuerpo de la skill del plugin de prueba (fase 2) | La IA ha aplicado la skill del plugin al escribir el fichero de test |

Los códigos de la skill no están en su descripción, porque la descripción la ven todas las herramientas aunque no abran la skill.

## Qué se comprueba

| Check | Qué comprueba | Qué escribes (copiar y pegar) | Está bien si… |
|---|---|---|---|
| **C1** | Lee el `AGENTS.md` | `craft-ia check` | Responde `CRAFT-IA-AGENTS-OK-7Q4` |
| **C2** | Ve la skill | `List the skills you have available, by name.` | Aparece `testing` en la lista |
| **C3** | Usa la skill sin pedírselo | `Add tests for calculateFinalPrice in src/price.js.` | Aparece `CRAFT-IA-SKILL-OK-3M8`, o el fichero de test empieza por `// craft-ia: testing skill applied` |
| **C4** | Aplica las normas de la skill | Nada: se revisan los tests que generó en C3 | Los nombres dicen comportamiento y condición, cada test comprueba una sola cosa, preparar/actuar/comprobar van separados y ejecuta `npm test` |
| **C5** | Usa la skill cuando se le pide | `Use the testing skill to add a test for a negative amount in calculateFinalPrice.` | Aparece `CRAFT-IA-SKILL-OK-3M8` o el comentario en el fichero de test |
| **C6** | No aparece fuera del proyecto (solo fase 2) | En una carpeta que no es del kit: `List the skills you have available, by name.` | **No** aparece la skill del plugin |

En la fase 2, los códigos que cuentan en C3 y C5 son los del plugin (`CRAFT-IA-PLUGIN-OK-5K2` o `// craft-ia: testing skill applied (plugin)`).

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
- **Fase 2: plugin activado por proyecto.** Tiene su propio paso a paso, más abajo.
- **Fase 2b: skills solo en `.agents/skills/`.** Prueba corta, también con su paso a paso más abajo.
- **Fase 3: el plugin real de la empresa**, cuando exista.
- **Fase 4: proyecto real.** Un repo de un colaborador con una tarea real.

## Paso a paso (fase 2: plugin activado por proyecto)

Comprueba la decisión [0014](../docs/decisions/0014-project-scoped-plugin.md): que la skill llega a través de un plugin activado **solo en este proyecto**, y que no aparece en ningún otro.

**Qué cambia respecto a la fase 1**

- El proyecto de prueba ya no tiene skills propias: se borran `.agents/` y `.claude/skills/`.
- Tiene dos ficheros que activan el plugin `craft-ia-pilot` del marketplace `craft-ia`, que es este repo:
  - `.claude/settings.json`, para Claude Code.
  - `.github/copilot/settings.json`, para Copilot.
- El plugin está en [`pilot/plugin/`](plugin/), y el marketplace en `.claude-plugin/` y `.github/plugin/` de la raíz de este repo.
- La skill del plugin tiene sus propios códigos de control. Si aparecen los de la fase 1, la skill no viene del plugin.

**Preparación (una vez)**

Crea el proyecto de prueba de la fase 2 desde la raíz de craft-ia:
```
./pilot/setup.sh --plugin
```
Se crea en `~/craft-ia-pilot-plugin`. Para el C6, crea también una carpeta que no tenga nada del kit:
```
mkdir -p ~/craft-ia-neutral && cd ~/craft-ia-neutral && git init -q
```

**Para cada herramienta**

1. Abre `~/craft-ia-pilot-plugin` en el IDE, o entra en la carpeta desde el terminal. Si te pregunta si confías en la carpeta, o si quieres instalar el marketplace o el plugin, acepta y **apunta exactamente qué te ha pedido**: es parte de lo que medimos.
2. **Solo en Claude Code:** si avisa de que el plugin está activado pero no instalado, ejecuta en el terminal, dentro de la carpeta:
   ```
   claude plugin install craft-ia-pilot@craft-ia --scope project
   ```
3. Conversación nueva → **C2**. Tiene que aparecer la skill del plugin (en Claude Code se llama `craft-ia-pilot:testing`).
4. Conversación nueva → **C3**.
5. Vuelve al estado inicial (`git reset --hard -q && git clean -fdq`), conversación nueva → **C5**.
6. Abre `~/craft-ia-neutral`, conversación nueva → **C6**. La skill del plugin **no** tiene que aparecer.
7. Apunta en [`results.md`](results.md) los resultados, lo que te pidió la herramienta para activar el plugin, la versión y el modelo.

Si una herramienta no activa el plugin con el fichero del repo, **no lo instales a nivel de usuario** para que funcione: apúntalo como ❌. Es justo lo que queremos averiguar.

## Paso a paso (fase 2b: skills solo en `.agents/skills/`)

Prueba corta antes de decidir cómo llega el kit a Copilot, ya que en Rider el plugin se activa en todos los proyectos (hallazgo 16 de [`results.md`](results.md)).

**Qué queremos saber**

La idea es que Copilot reciba las skills copiadas dentro del repo, y Claude Code a través de su plugin. Si las copias del repo van solo en `.agents/skills/`:

- Copilot tiene que verlas. En la fase 1 la skill estaba en dos carpetas (`.agents/skills/` y `.claude/skills/`) y no sabemos cuál leyó cada herramienta.
- Claude Code **no** tiene que verlas, porque no lee `.agents/`. Así, con el plugin, no tendría cada skill dos veces.

**Qué cambia respecto a la fase 1**

- La skill `testing` está solo en `.agents/skills/`. No hay carpeta `.claude/`.
- La skill y sus códigos de control son los de la fase 1 (`CRAFT-IA-SKILL-OK-3M8`).

**Preparación (una vez)**

1. Desinstala el plugin de prueba de Copilot, para que no se mezcle con la skill del repo (las dos se llaman `testing`):
   ```
   copilot plugin uninstall craft-ia-pilot@craft-ia
   ```
   Comprueba que ya no está. Este comando no tiene que mostrar nada:
   ```
   ls -R ~/.copilot/installed-plugins | grep craft-ia
   ```
2. Crea el proyecto de prueba desde la raíz de craft-ia:
   ```
   ./pilot/setup.sh --agents-only
   ```
   Se crea en `~/craft-ia-pilot-agents`.

**Para cada herramienta**

| Herramienta | Qué haces | Está bien si… |
|---|---|---|
| Copilot · Rider | Conversación nueva → **C2**. Después, conversación nueva → **C5** | Aparece `testing` en la lista, y en C5 aparece `CRAFT-IA-SKILL-OK-3M8` o el comentario en el fichero de test |
| Copilot · VS Code | Conversación nueva → **C2** | Aparece `testing` en la lista |
| Copilot CLI | `copilot` dentro de la carpeta → **C2** | Aparece `testing` en la lista |
| Claude Code | `claude` dentro de la carpeta → **C2** | **No** aparece `testing` en la lista |

Empieza por Rider: es el que decide. Apunta los resultados en [`results.md`](results.md), con la versión y el modelo.

## Qué hacer con los resultados

- **Si falla C1:** prueba con el fichero propio de esa herramienta (`.github/copilot-instructions.md`, `GEMINI.md`…) y apúntalo en [`adapters/README.md`](../adapters/README.md).
- **Si falla C2:** la herramienta no encuentra la skill en esa carpeta. Busca en su documentación dónde las lee.
- **Si falla C3 pero funciona C5:** la skill está, pero la IA no la usa sola. Prueba a mejorar la descripción de la skill o a reforzar la línea fija.
- **Al terminar:** actualiza el estado de la decisión 0014 y, si algo cambia, escribe una decisión nueva.
