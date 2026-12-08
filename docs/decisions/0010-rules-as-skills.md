# 0010. Normas agrupadas en skills por categoría, con una línea fija que obliga a usarlas

- **Estado:** Aceptada
- **Fecha:** 2026-12-08

## Contexto

Cargar todas las normas siempre ocupa mucho contexto, y la IA hace menos caso a cada una. Las skills solo se cargan cuando hacen falta, pero es la IA la que decide si las abre, así que son menos deterministas.

## Decisión

- Cada categoría de normas se empaqueta como una skill (`testing`, `errors`, `naming`…), con el detalle y los ejemplos.
- El `AGENTS.md` incluye una línea por skill que dice cuándo usarla, por ejemplo: "Before writing or changing tests, use the `testing` skill".
- Lo que no puede fallar se verifica con herramientas (ver 0005).

## Por qué

- Las skills son la forma estándar de compartir normas entre proyectos. Codely, por ejemplo, comparte las de su equipo como un plugin de skills.
- La IA solo carga las normas de la tarea que está haciendo: si escribe tests, las de tests.
- La línea fija compensa que la IA decida sola si abre la skill. Es un patrón que recomiendan otras herramientas: instrucciones mínimas que dicen qué skill usar en cada situación.

## Consecuencias

- La descripción de cada skill debe usar las palabras con las que el equipo pide las cosas, para que la IA la reconozca.
- En la prueba de 0012 hay que comprobar que la IA usa la skill cuando toca.

## Alternativas descartadas

- **Todas las normas en `AGENTS.md`:** demasiado largo; la IA hace menos caso a cada norma.
- **Solo skills, sin línea fija:** la IA puede no abrir la skill cuando hace falta.
