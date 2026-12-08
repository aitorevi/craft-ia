# 0015. Ciclo de mejora del kit a partir de lo que falla

- **Estado:** Aceptada. Se monta después de la fase 2 de la prueba
- **Fecha:** 2026-12-08

## Contexto

La IA no siempre hace lo esperado, aunque tenga las normas y las skills. En la prueba ya pasó: creó más tests de los pedidos (hallazgo 6) y cambió el valor esperado de un test para que pasara (hallazgo 7). Hace falta una forma sencilla de convertir cada fallo en una mejora del kit, y de comprobar que la mejora funciona.

## Decisión

Un ciclo de cuatro pasos:

1. **Capturar.** Una skill de feedback en `craft-ia-core` (`craft-ia-feedback`) redacta el informe a partir de la conversación en la que falló la IA: qué se pidió, qué hizo, qué se esperaba, qué norma o skill estaba en juego (por su ID), herramienta, modelo y versión. Lo redacta **sin código ni datos del colaborador**, con un ejemplo inventado (decisión 0003). El informe se registra con una plantilla de issue en craft-ia.
2. **Clasificar.** El tipo de fallo dice dónde va el arreglo:

   | Qué pasó | Arreglo |
   |---|---|
   | La norma no existe | Norma nueva, en el core o en el plugin del lenguaje |
   | La norma existe, pero es ambigua | Reescribirla y añadir un ejemplo bueno y uno malo |
   | La IA no abrió la skill | Mejorar la descripción de la skill o la línea fija del `AGENTS.md` |
   | La IA abrió la skill y no la siguió | Pasar la norma a una herramienta automática (linter, test), si se puede |

3. **Reproducir y arreglar, como en TDD.** Antes de tocar nada, se crea un caso de prueba que reproduce el fallo: un proyecto pequeño, una petición y lo que se espera, como los checks de `pilot/`. Primero falla; después se cambia la norma o la skill hasta que pase. El caso se guarda en craft-ia para que el fallo no vuelva sin que nadie se entere.
4. **Publicar.** Una PR en craft-ia, revisada, con su versión nueva.

## Por qué

- Es el mismo proceso que ya seguimos en la prueba (hallazgos y mejoras pendientes), convertido en algo que puede usar cualquiera del equipo.
- Reproducir el fallo antes de arreglarlo garantiza que el arreglo funciona y que no vuelve: es TDD aplicado al kit.
- Todo el feedback queda en un único sitio, y sin datos de ningún colaborador.

## Consecuencias

- craft-ia tendrá una carpeta de casos de prueba (`evals/`), una skill de feedback y una plantilla de issue.
- Los casos se pueden ejecutar a mano al principio. Más adelante se pueden automatizar, porque las CLIs de Copilot y Claude admiten ejecutarse sin interacción.
- Depende de cómo se versione el kit, que sigue pendiente de decidir.

## Alternativas descartadas

- **Arreglar la skill sobre la marcha, sin caso de prueba:** no hay forma de saber si el arreglo funciona ni de evitar que el fallo vuelva.
