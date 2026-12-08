# 0012. Herramientas objetivo y prueba previa

- **Estado:** Aceptada. La parte de Gemini está en pausa por la decisión 0013
- **Fecha:** 2026-12-08

## Contexto

Antes de construir el plugin, las skills y los packs, hay que saber si el enfoque funciona en las herramientas reales. Algunas funciones están todavía en preview y cambian cada pocos meses.

## Decisión

Herramientas objetivo:

- **Copilot:** IDEs de JetBrains (Rider, IntelliJ, WebStorm), VS Code y CLI.
- **Claude Code.**
- **Gemini:** Gemini CLI y Gemini Code Assist en VS Code y en JetBrains. Se incluye porque es la IA que usamos internamente en la empresa.

Antes de construirlo todo, una prueba pequeña: un `AGENTS.md` corto y una skill (`testing`). En cada combinación se comprueba que la IA lee el `AGENTS.md` y que usa la skill cuando toca.

## Por qué

- Detectar pronto lo que no funciona, en lugar de construir sobre suposiciones.

## Consecuencias

- El riesgo mayor es Gemini Code Assist en JetBrains, porque su modo agente no usa Gemini CLI por debajo y no está documentado qué ficheros lee. Si falla, la alternativa es usar Gemini CLI desde el terminal del IDE.
- El resultado de la prueba confirmará o cambiará la decisión 0011.
