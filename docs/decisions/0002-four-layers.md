# 0002. Organización en cuatro capas

- **Estado:** Aceptada
- **Fecha:** 2026-12-07

## Contexto

Hay normas que valen para toda la empresa, otras que dependen del lenguaje, otras de cada colaborador y otras de cada repo. Si se mezclan en un mismo sitio, no se pueden reutilizar.

## Decisión

Cuatro capas, de lo general a lo concreto:

1. **Núcleo** (`core/`): qué acordamos, sin lenguajes ni herramientas.
2. **Stack** (`stacks/<stack>/`): cómo se aplica cada norma en un lenguaje.
3. **Colaborador:** convenciones propias, glosario del dominio y restricciones.
4. **Repo:** comandos, mapa de la arquitectura y particularidades.

La capa más concreta gana sobre la más general, salvo las normas `mandatory` del núcleo, que ninguna capa puede sobrescribir. Quien sobrescribe una norma cita su ID.

## Por qué

- Separar el **qué** del **cómo** permite que el núcleo sirva para cualquier lenguaje.
- Las capas concretas dan margen a cada colaborador sin romper el eje común.
- Las normas obligatorias garantizan un mínimo en toda la empresa: seguridad, tests y revisión por una persona.

## Consecuencias

- Cada lenguaje necesita su pack para aprovechar el kit del todo. Mientras no exista, se trabaja solo con el núcleo.
- Hay que juntar las capas al llevar el kit a cada proyecto (ver 0009).

## Alternativas descartadas

- **Un único documento con todo:** no se puede reutilizar entre lenguajes ni entre colaboradores.
