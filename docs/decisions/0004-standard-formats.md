# 0004. Formatos estándar: AGENTS.md y Agent Skills

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

Cada IA lee sus instrucciones de un sitio distinto: `CLAUDE.md`, `GEMINI.md`, `copilot-instructions.md`… Escribir lo mismo para cada una no se puede mantener.

## Decisión

Las normas se escriben una sola vez en los dos formatos abiertos que entienden casi todas las herramientas:

- **`AGENTS.md`** para las instrucciones fijas, las que la IA lee siempre.
- **Agent Skills (`SKILL.md`)** para lo que se carga cuando hace falta.

Lo específico de cada herramienta (un `CLAUDE.md` que importa `AGENTS.md`, el ajuste de Gemini para leer `AGENTS.md`…) se queda en adaptadores pequeños, en `adapters/`.

## Por qué

- Son estándares abiertos que leen Copilot, Claude Code, Codex, Cursor, Junie y Gemini.
- Con una sola fuente, las versiones de cada herramienta no se desincronizan.
- Si aparece una herramienta nueva, basta con añadir un adaptador.

## Consecuencias

- Las funciones exclusivas de una herramienta se pueden usar como extra, nunca como única vía.
- La tabla de `adapters/README.md` hay que revisarla a menudo, porque las herramientas cambian rápido.

## Alternativas descartadas

- **Escribir para la herramienta principal y copiar al resto:** las copias acaban desincronizadas.
