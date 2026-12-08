# 0006. Formato del catálogo de normas

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

Necesitamos normas que se puedan citar, revisar, verificar y cargar una a una.

## Decisión

- Una norma por fichero en `core/rules/`, con la plantilla `_template.md`, y un índice en `core/rules/README.md`.
- Cada norma tiene un ID con el formato `CATEGORY-NN`. Un ID no se reutiliza nunca: las normas retiradas se conservan con `status: retired`.
- Campos: `title`, `level` (`mandatory` o `recommended`), `verification` (`linter`, `test` o `review`) y `status`.
- Secciones: `Rule`, `Why`, `Example` (un caso bueno y uno malo en pseudocódigo) y, si hace falta, `Exceptions`.

## Por qué

- El ID permite seguir una norma en las reviews ("incumple ERRORS-02"), en los linters y en las métricas.
- Una norma por fichero permite revisarlas por separado y cargar solo las necesarias.
- El porqué ayuda a que la IA aplique bien la norma y a que las personas la discutan.
- Los ejemplos funcionan mejor que la prosa: la IA imita lo que ve.
- El pseudocódigo evita atar el núcleo a un lenguaje.

## Consecuencias

- La primera versión tiene 34 normas en 8 categorías, 10 de ellas obligatorias, y está pendiente de revisar con el equipo.
- Algunas normas mezclan dos ideas y podrían dividirse en la revisión.
