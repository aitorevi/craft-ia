# 0008. Inglés para la IA, español para las personas

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

El kit tiene dos tipos de lectores: las IAs, que cargan las normas, las skills y las plantillas, y las personas que mantienen el kit y lo usan.

## Decisión

- Todo lo que lee la IA, en inglés: normas, skills, plantillas, convenciones, ejemplos y `AGENTS.md`.
- Los nombres de ficheros y carpetas, en inglés.
- La documentación para personas (los `README.md` y `docs/`), en español.

## Por qué

- Un único idioma en lo que lee la IA evita que mezcle idiomas en sus respuestas y en el código que genera.
- Los estándares, las herramientas y la mayoría de skills públicas están en inglés, así que el kit encaja con ellos sin traducir.
- La documentación en español permite que cualquiera del equipo entienda el kit y participe en él.

## Consecuencias

- Para revisar una norma hay que leerla en inglés.
- El idioma del código de cada proyecto no lo fija esta decisión: lo acuerda cada colaborador (norma NAMING-04).
