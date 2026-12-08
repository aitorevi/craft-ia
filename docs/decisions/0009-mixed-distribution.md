# 0009. Distribución mixta: plugin de empresa y lo mínimo en cada repo

- **Estado:** Aceptada. Matizada por 0014: el plugin se activa por proyecto, no se instala por persona
- **Fecha:** 2026-12-08

## Contexto

Había dos formas de llevar las normas a los proyectos: copiarlas en cada repo, o instalarlas como un plugin que funciona sin tocar los repos.

## Decisión

Un modelo mixto:

- **Un plugin de la empresa** con lo común: las normas, los packs por lenguaje y las skills. Cada persona lo instala una vez y se actualiza desde un único sitio.
- **En cada repo, solo lo mínimo:** un `AGENTS.md` corto con lo propio del colaborador y las normas obligatorias, más la configuración de los linters.
- **Para las herramientas sin plugin**, un script que copia las skills a la carpeta del usuario.

## Por qué

- El plugin deja los repos limpios y evita copias desactualizadas.
- Pero el plugin solo lo tiene quien lo instala, y las IAs que trabajan fuera del ordenador de cada persona (por ejemplo, el agente de Copilot en GitHub o la revisión automática de PRs) solo leen lo que hay en el repo. Por eso las normas obligatorias también van en el repo.
- Lo propio de cada colaborador y la configuración de los linters tienen que estar en el repo de todas formas: los linters los ejecuta el build.

## Consecuencias

- Hay que mantener el plugin para Claude Code y Copilot (que usan un formato casi igual), el mecanismo propio de Gemini y el script de instalación.
- Falta decidir cómo se genera el `AGENTS.md` de cada repo.

## Alternativas descartadas

- **Todo en cada repo:** llena los repos y cada uno acaba con una versión distinta de las normas.
- **Solo plugin:** no llega a quien no lo instala ni a las IAs que trabajan en la nube.
