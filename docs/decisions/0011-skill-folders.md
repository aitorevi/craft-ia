# 0011. Skills en `.agents/skills` y `.claude/skills`

- **Estado:** Propuesta (se confirmará con la prueba de 0012)
- **Fecha:** 2026-12-08

## Contexto

Todas las herramientas usan el mismo formato de skill, pero cada una las busca en una carpeta distinta.

## Decisión

Instalar las skills en dos carpetas:

- `.agents/skills`, que leen Copilot, Codex, Gemini CLI y Junie.
- `.claude/skills`, que leen Claude Code y Copilot.

Preferiblemente en la carpeta del usuario (`~/.agents/skills` y `~/.claude/skills`), para no llenar los repos.

## Por qué

- Con esas dos carpetas, las ven todas las herramientas objetivo.
- Claude Code no lee `.agents/`, y del resto solo Copilot lee `.claude/`, así que no basta con una.

## Consecuencias

- El script de instalación copia las skills a las dos carpetas.
- Hay que revisarlo cuando cambien las herramientas (ver la tabla de `adapters/README.md`).

## Alternativas descartadas

- **Una carpeta por herramienta (`.gemini/skills`, `.junie/skills`…):** más copias que mantener sin ganar nada.
