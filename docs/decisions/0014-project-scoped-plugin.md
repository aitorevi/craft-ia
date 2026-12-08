# 0014. Plugin de empresa activado por proyecto, nunca a nivel de usuario

- **Estado:** Propuesta (se confirmará con la fase 2 de la prueba)
- **Fecha:** 2026-12-08

## Contexto

La decisión 0009 planteaba un plugin de empresa que cada persona instala una vez, y la 0011 proponía instalar las skills en la carpeta del usuario.

Todo lo que se instala a nivel de usuario se aplica en **todos** los repos de esa persona. En la prueba ya se vio: en el proyecto de prueba, Copilot en Rider y Claude Code mostraban skills personales que no tenían nada que ver con él (hallazgo 3 de `pilot/results.md`). Con el kit pasaría lo mismo: sus skills se aplicarían en repos de otros colaboradores, de otros stacks o en proyectos personales, y podrían chocar con skills propias de un repo.

## Decisión

- El kit se distribuye como **un único plugin de empresa**, con las mismas skills para todas las herramientas. El propio repo craft-ia hace de marketplace.
- El plugin **se activa por proyecto**: cada repo que adopta el kit lo declara en el fichero de ajustes de cada herramienta:
  - Claude Code: `.claude/settings.json`
  - Copilot: `.github/copilot/settings.json`
- **Nada del kit se instala a nivel de usuario.**
- Cada repo sigue teniendo lo mínimo de la decisión 0009: un `AGENTS.md` corto, un `CLAUDE.md` que lo importa y la configuración de los linters.
- Para las herramientas que no permitan activar plugins por proyecto, la alternativa es copiar las skills al repo (`.agents/skills` y `.claude/skills`), como en la fase 1 de la prueba.

## Por qué

- Solo los repos que eligen usar el kit lo reciben.
- La versión del kit queda fijada en cada repo.
- Las skills no se copian a cada repo: se actualizan en un único sitio.
- Lo personal de cada uno sigue siendo personal.

## Consecuencias

- **Un plugin, dos manifiestos.** Claude Code y Copilot usan formatos casi iguales, pero en carpetas distintas (`.claude-plugin/` y `.github/plugin/`). Las skills son las mismas.
- **El script de instalación cambia de papel.** Ya no copia skills: como mucho, ayuda a crear los ficheros mínimos del repo y sirve de alternativa para las herramientas sin plugins por proyecto.
- **En Claude Code, activar no es instalar.** Declarar el plugin en `.claude/settings.json` lo activa, pero cada persona tiene que instalarlo una vez por clon del repo con `claude plugin install <plugin>@<marketplace> --scope project`.
- **Copilot en JetBrains está por confirmar.** La activación por repositorio está documentada para VS Code, Copilot CLI y la app de Copilot; hay que comprobar si Rider la respeta.
- Sustituye a la decisión 0011 y matiza la 0009: el plugin no se instala por persona, se activa por proyecto.

## Alternativas descartadas

- **Skills o plugin a nivel de usuario:** influyen en todos los repos de la persona.
- **Copiar las skills en cada repo como vía principal:** funciona (es lo probado en la fase 1), pero duplica ficheros en cada repo y obliga a actualizarlos. Se mantiene solo como alternativa.
