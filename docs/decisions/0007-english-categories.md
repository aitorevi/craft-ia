# 0007. Categorías en inglés y sin abreviaturas

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

La primera versión del catálogo usaba prefijos cortos en español (`TEST`, `ERR`, `NOM`, `DIS`…), que no se entendían sin consultar la tabla de categorías.

## Decisión

Las categorías son palabras completas en inglés: `TESTING`, `ERRORS`, `NAMING`, `DESIGN`, `ARCHITECTURE`, `SECURITY`, `CHANGES` y `AI`.

## Por qué

- El ID se entiende solo, sin tener que buscar qué significa.
- Es coherente con el idioma de las normas (ver 0008).

## Consecuencias

- Los IDs son más largos, como `ARCHITECTURE-01`.
- `AI` es la única sigla, porque se entiende sin explicación y la palabra completa sería poco práctica.
