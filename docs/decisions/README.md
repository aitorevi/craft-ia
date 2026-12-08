# Decisiones

Registro de las decisiones importantes del kit y de por qué se tomaron. Sirve para entender lo que estamos haciendo y para no volver a discutir lo ya decidido si no hay un motivo nuevo.

## Cómo funciona

- Una decisión por fichero, numerada: `NNNN-short-name.md`, con la plantilla `_template.md`.
- Estados: **Propuesta** (pendiente de confirmar), **Aceptada** y **Sustituida por NNNN**.
- Una decisión aceptada no se edita. Si cambia, se escribe una nueva que la sustituye y se actualiza el estado de la antigua.

## Índice

| Nº | Decisión | Estado | Fecha |
|---|---|---|---|
| [0001](0001-company-wide-stack-agnostic-kit.md) | Un kit común para toda la empresa, independiente del lenguaje | Aceptada | 2026-12-07 |
| [0002](0002-four-layers.md) | Organización en cuatro capas | Aceptada | 2026-12-07 |
| [0003](0003-no-collaborator-data.md) | Nada de un colaborador en este repo | Aceptada | 2026-12-07 |
| [0004](0004-standard-formats.md) | Formatos estándar: AGENTS.md y Agent Skills | Aceptada | 2026-12-07 |
| [0005](0005-three-levels-of-consistency.md) | Tres niveles para que la IA se comporte de forma consistente | Aceptada | 2026-12-07 |
| [0006](0006-rule-catalog-format.md) | Formato del catálogo de normas | Aceptada | 2026-12-07 |
| [0007](0007-english-categories.md) | Categorías en inglés y sin abreviaturas | Aceptada | 2026-12-07 |
| [0008](0008-language.md) | Inglés para la IA, español para las personas | Aceptada | 2026-12-07 |
| [0009](0009-mixed-distribution.md) | Distribución mixta: plugin de empresa y lo mínimo en cada repo | Aceptada (matizada por 0014) | 2026-12-08 |
| [0010](0010-rules-as-skills.md) | Normas agrupadas en skills por categoría, con una línea fija que obliga a usarlas | Aceptada | 2026-12-08 |
| [0011](0011-skill-folders.md) | Skills en `.agents/skills` y `.claude/skills` | Sustituida por 0014 | 2026-12-08 |
| [0012](0012-target-tools-and-pilot.md) | Herramientas objetivo y prueba previa | Aceptada (Gemini en pausa por 0013) | 2026-12-08 |
| [0013](0013-gemini-paused.md) | Gemini en pausa hasta tener licencias de Gemini Code Assist | Aceptada | 2026-12-08 |
| [0014](0014-project-scoped-plugin.md) | Plugins de empresa activados por proyecto: uno común y uno por lenguaje | Propuesta | 2026-12-08 |
| [0015](0015-feedback-loop.md) | Ciclo de mejora del kit a partir de lo que falla | Aceptada | 2026-12-08 |

## Pendiente de decidir

- Construir los plugins `craft-ia-core` y `craft-ia-<stack>` a partir de `core/` y `stacks/` (0014).
- Montar el ciclo de mejora: skill de feedback, plantilla de issue y casos de prueba (0015).
- Gobierno: quién mantiene el kit, cómo se proponen cambios y cómo se versiona.
- Revisión de las normas con el equipo: cuáles se quedan, cuáles cambian, cuáles se dividen y cuáles son obligatorias.
- Contenido de los principios (`core/principles.md`).
- Fase 2 de la prueba: confirmar 0014 (plugin activado por proyecto en Claude Code y Copilot, sobre todo en Rider).
- Retomar Gemini cuando haya licencias de Gemini Code Assist (0013).
