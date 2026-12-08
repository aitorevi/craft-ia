# 0005. Tres niveles para que la IA se comporte de forma consistente

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

Queremos que la IA sea lo más determinista posible. Pero ninguna IA lo es: aunque lea una norma, a veces no la sigue, y cuanto más largo es el texto, menos caso hace a cada norma.

## Decisión

Combinar tres niveles:

1. **Instrucciones fijas** (`AGENTS.md`): pocas normas, una línea cada una, siempre cargadas.
2. **Skills:** el detalle, el porqué y los ejemplos, que se cargan al hacer cada tarea.
3. **Verificación automática:** linters, tests de arquitectura e integración continua para lo que tiene que cumplirse sí o sí.

Además, cada norma debe ser comprobable. Si una máquina puede comprobarla, no se deja solo en texto.

## Por qué

- Solo la verificación automática da determinismo de verdad. Si el build falla, la IA lee el error y se corrige sola, haya leído la norma o no.
- Las instrucciones y las skills reducen cuántas veces se equivoca la IA; las herramientas garantizan que el error no se cuele.

## Consecuencias

- Cada pack de stack incluye la configuración de sus herramientas en `enforcement/`.
- Los mensajes de error de esas herramientas deben decir cómo arreglarlo, porque la IA los lee.
- El campo `verification` de cada norma indica cómo se puede comprobar.

## Alternativas descartadas

- **Solo texto (instrucciones o skills):** mejora el resultado, pero no garantiza nada.
