# 0014. Plugins de empresa activados por proyecto: uno común y uno por lenguaje

- **Estado:** Propuesta (se confirmará con la fase 2 de la prueba)
- **Fecha:** 2026-12-08

## Contexto

La decisión 0009 planteaba un plugin de empresa que cada persona instala una vez, y la 0011 proponía instalar las skills en la carpeta del usuario.

Todo lo que se instala a nivel de usuario se aplica en **todos** los repos de esa persona. En la prueba ya se vio: en el proyecto de prueba, Copilot en Rider y Claude Code mostraban skills personales que no tenían nada que ver con él (hallazgo 3 de `pilot/results.md`). Con el kit pasaría lo mismo: sus skills se aplicarían en repos de otros colaboradores, de otros stacks o en proyectos personales, y podrían chocar con skills propias de un repo.

Además, los colaboradores usan lenguajes distintos, y cada repo necesita las normas comunes más las de su lenguaje.

## Decisión

- **craft-ia es el marketplace** del kit y publica varios plugins:
  - **`craft-ia-core`:** las normas y skills comunes, para cualquier lenguaje. Una skill por categoría de normas (decisión 0010): `testing`, `errors`, `naming`…
  - **`craft-ia-<stack>`:** uno por lenguaje (`craft-ia-dotnet`, `craft-ia-java`…). Explica cómo se aplican las normas en ese lenguaje: skills `<categoría>-<stack>` (por ejemplo `testing-dotnet`), ejemplos y configuración de linters. **No repite las normas: las cita por su ID.**
- **Cada repo activa `craft-ia-core` más el plugin de cada lenguaje que usa**, en el fichero de ajustes de cada herramienta:
  - Claude Code: `.claude/settings.json`
  - Copilot: `.github/copilot/settings.json`

  Es el repo quien dice su lenguaje, no la IA quien lo adivina.
- **Nada del kit se instala a nivel de usuario.**
- Cada repo tiene además lo mínimo de la decisión 0009: un `AGENTS.md` corto, un `CLAUDE.md` que lo importa y la configuración de los linters. Lo propio del colaborador va en `.craft-ia/collaborator.md`.
- Para las herramientas que no permitan activar plugins por proyecto, la alternativa es copiar las skills al repo (`.agents/skills` y `.claude/skills`), como en la fase 1 de la prueba.

## Por qué

- Solo los repos que eligen usar el kit lo reciben, y solo con los lenguajes que usan.
- Cada cambio vive en un único sitio: lo común en `craft-ia-core` y lo de un lenguaje en su plugin. Todos los plugins están en el mismo repo, así que un cambio que toque dos sigue siendo una sola PR.
- Las skills no se copian a cada repo.
- Lo personal de cada uno sigue siendo personal.

## Consecuencias

- **Cada plugin lleva dos manifiestos.** Claude Code y Copilot usan formatos casi iguales, pero en carpetas distintas (`.claude-plugin/` y la raíz del plugin). Las skills son las mismas. Los dos `marketplace.json` de la raíz de craft-ia (`.claude-plugin/` y `.github/plugin/`) listan los mismos plugins.
- **El script de instalación cambia de papel.** Ya no copia skills: las plantillas de `templates/repository/` traen los ficheros mínimos del repo, y el script queda como alternativa para las herramientas sin plugins por proyecto.
- **En Claude Code, activar puede no ser instalar.** Según la documentación, declarar el plugin en `.claude/settings.json` lo activa, pero cada persona tiene que instalarlo una vez por clon con `claude plugin install <plugin>@craft-ia --scope project`. En la fase 2 de la prueba bastó con confiar en la carpeta (hallazgo 13); queda por confirmar en otra máquina.
- **En Copilot CLI hay que instalar el plugin una vez.** El fichero del repo registra el marketplace, pero no instala el plugin. Una vez instalado, solo se activa en los repos que lo declaran (fase 2 de la prueba, hallazgo 15).
- **Copilot en JetBrains no respeta la activación por repo.** El plugin lo comparten Copilot CLI, VS Code y Rider. La CLI y VS Code solo lo activan en los repos que lo declaran, pero Rider (plugin de Copilot 1.13.1-251 y 1.22.0-261) lo activa en todos los proyectos (fase 2 de la prueba, hallazgo 16). Reportado a GitHub ([#2257](https://github.com/microsoft/copilot-intellij-feedback/issues/2257)). Pendiente de decidir cómo se resuelve.
- **Los plugins `craft-ia-core` y `craft-ia-<stack>` están por construir** a partir de `core/` y `stacks/`. De momento existen el catálogo de normas y un plugin de prueba.
- Sustituye a la decisión 0011 y matiza la 0009: los plugins no se instalan por persona, se activan por proyecto.

## Alternativas descartadas

- **Skills o plugin a nivel de usuario:** influyen en todos los repos de la persona.
- **Copiar las skills en cada repo como vía principal:** funciona (es lo probado en la fase 1), pero duplica ficheros en cada repo y obliga a actualizarlos. Se mantiene solo como alternativa.
- **Un único plugin con todos los lenguajes, que detecta el lenguaje del proyecto:** depende de que la IA lo adivine bien, y cada repo recibiría las normas de todos los lenguajes.
