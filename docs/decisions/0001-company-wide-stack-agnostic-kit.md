# 0001. Un kit común para toda la empresa, independiente del lenguaje

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

Cuando se programa con IA, el resultado depende de quién pregunta y cómo: el estilo del código, los nombres de los tests o la gestión de errores cambian de una persona a otra y de una herramienta a otra.

La empresa trabaja con varios colaboradores que usan lenguajes distintos, y la gente usa IAs distintas (Copilot, Claude, Gemini) desde IDEs distintos (JetBrains, VS Code) y desde la CLI.

## Decisión

Crear craft-ia: un repo de referencia para toda la empresa que recoge cómo programamos, en un formato que entienden las IAs. No depende de ningún lenguaje, IDE ni IA.

## Por qué

- Da un eje común a todos los colaboradores, en lugar de que cada equipo reinvente sus instrucciones.
- Si dependiera de un lenguaje, solo serviría a una parte de la empresa.
- Si dependiera de una herramienta, habría que rehacerlo cada vez que se cambia de herramienta, y cambian cada pocos meses.

## Consecuencias

- El núcleo no puede nombrar lenguajes ni herramientas (ver 0002).
- Lo concreto de cada lenguaje y de cada herramienta va en piezas aparte que también hay que mantener.

## Alternativas descartadas

- **Un kit por equipo o por colaborador:** duplica el trabajo y cada uno acaba con normas distintas.
- **Ampliar la configuración de una sola herramienta:** solo serviría a quien use esa herramienta.
