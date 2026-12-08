# Cómo se usa craft-ia

Esta guía explica cómo se usa el kit: cómo se adopta en un repo, qué hace cada persona, qué pasa en el día a día, qué hacer cuando la IA falla y cómo se mantiene.

> **Estado:** describe cómo funcionará el kit según las decisiones tomadas. Algunas piezas ya están probadas y otras están por construir o por confirmar. El resumen está al final, en [Qué está probado y qué falta](#qué-está-probado-y-qué-falta).

## Las piezas

```
craft-ia  (este repo: es el marketplace de plugins)
├── craft-ia-core          plugin común: normas y skills para cualquier lenguaje
└── craft-ia-<stack>       un plugin por lenguaje: cómo se aplican las normas en ese lenguaje

Repo de un colaborador que usa el kit
├── AGENTS.md                       lo que la IA lee siempre: comandos, mapa, normas obligatorias y cuándo usar cada skill
├── CLAUDE.md                       una línea, @AGENTS.md, para Claude Code
├── .claude/settings.json           activa los plugins del kit en Claude Code, solo en este repo
├── .github/copilot/settings.json   activa los plugins del kit en Copilot, solo en este repo
├── .craft-ia/collaborator.md       glosario, convenciones y restricciones del colaborador
└── configuración de los linters    la que indica el plugin del lenguaje
```

**Qué lee la IA, y cuándo:**

| Qué | Cuándo |
|---|---|
| `AGENTS.md` | Siempre, al empezar cada conversación |
| Nombre y descripción de cada skill | Siempre (unos 30 tokens por skill) |
| Contenido de una skill | Cuando la tarea lo pide, o cuando el `AGENTS.md` dice que la use |
| `.craft-ia/collaborator.md` | Cuando el `AGENTS.md` le dice que lo lea (dominio, zonas restringidas, información sensible) |
| Linters, tests y CI | En cada build: si algo falla, la IA lee el error y lo corrige |

**Por qué así:** las normas obligatorias van siempre a mano en el `AGENTS.md`, el detalle se carga solo cuando hace falta, y lo que no puede fallar lo comprueban las herramientas (decisiones [0005](decisions/0005-three-levels-of-consistency.md) y [0010](decisions/0010-rules-as-skills.md)). Los plugins se activan por repo y nunca a nivel de usuario, para que el kit no influya en otros proyectos ([0014](decisions/0014-project-scoped-plugin.md)).

## 1. Adoptar el kit en un repo

Se hace **una vez por repo**, normalmente quien lleva el proyecto.

1. **Copia las plantillas.** Copia el contenido de [`templates/repository/`](../templates/repository/) a la raíz del repo.
2. **Elige los plugins.** En `.claude/settings.json` y en `.github/copilot/settings.json`, deja `craft-ia-core` y sustituye `craft-ia-<stack>` por el plugin de cada lenguaje del repo. Por ejemplo, para un repo en .NET con un front en React:
   ```json
   "enabledPlugins": {
     "craft-ia-core@craft-ia": true,
     "craft-ia-dotnet@craft-ia": true,
     "craft-ia-typescript@craft-ia": true
   }
   ```
   Pon lo mismo en los dos ficheros.
3. **Rellena el `AGENTS.md`.** Solo las partes entre `<…>`: qué es el repo, los comandos, el mapa de la arquitectura y sus particularidades. En las líneas de skills, cambia `<stack>` por el lenguaje. **Las normas obligatorias no se tocan**: vienen del kit y ninguna capa las puede cambiar.
4. **Añade el contexto del colaborador.** Copia [`templates/collaborator/collaborator.md`](../templates/collaborator/collaborator.md) a `.craft-ia/collaborator.md` y rellénalo: glosario del dominio, convenciones propias, normas recomendadas que se cambian (citando su ID) y restricciones. Si el colaborador tiene más repos con el kit, copia el que ya existe.
5. **Añade la configuración de los linters** que indica el plugin de cada lenguaje.
6. **Súbelo con una PR**, como cualquier otro cambio.

Todo se escribe en inglés, porque lo lee la IA. Los términos del dominio sin buena traducción se quedan en el idioma del negocio y van al glosario.

## 2. Empezar a trabajar en un repo que ya usa el kit

Se hace **una vez por persona y por repo**. Nada del kit se instala a nivel de usuario.

| Herramienta | Qué hacer |
|---|---|
| **Claude Code** | Abre el repo y acepta que confías en la carpeta. En la prueba, con eso bastó: el plugin se instaló solo. Compruébalo con `/skills`. Si no aparece, instálalo una vez en ese clon con `claude plugin install craft-ia-core@craft-ia --scope project`, y lo mismo con el plugin de cada lenguaje. |
| **Copilot CLI** | Abre el repo y acepta que confías en la carpeta. El marketplace `craft-ia` ya aparece registrado por el fichero del repo, pero el plugin no se instala solo: la primera vez, instálalo desde `/plugin` (pestaña Marketplace) o con `/plugin install craft-ia-core@craft-ia`, y lo mismo con el de cada lenguaje. Se instala una vez para tu usuario, pero **solo se activa en los repos que lo declaran**. Compruébalo con `/skills`. |
| **Copilot en VS Code** | Comparte los plugins con Copilot CLI: si ya lo instalaste allí, no hay que hacer nada. Solo lo activa en los repos que lo declaran. |
| **Copilot en JetBrains (Rider…)** | Ve el plugin instalado con Copilot CLI sin hacer nada más, pero **lo activa en todos los proyectos**, no solo en los que lo declaran (fase 2, hallazgo 16). Reportado a GitHub ([#2257](https://github.com/microsoft/copilot-intellij-feedback/issues/2257)). Pendiente de decidir cómo se resuelve. |
| **Gemini** | En pausa hasta tener licencias de Gemini Code Assist ([0013](decisions/0013-gemini-paused.md)). |

Si alguna herramienta no activa los plugins con el fichero del repo, **no los instales a nivel de usuario** para salir del paso: la alternativa es copiar las skills al repo, en `.agents/skills` y `.claude/skills`.

## 3. El día a día

- **Trabaja como siempre.** La IA lee el `AGENTS.md` y abre las skills cuando la tarea lo pide. En la prueba lo hizo sin que nadie se lo pidiera, con todas las herramientas probadas.
- **Si quieres asegurarte**, pídelo de forma explícita: "Use the testing skill to…".
- **Revisa siempre lo que genera.** Quien integra el código es responsable de él (AI-01).
- **Las normas que más importan las comprueban las herramientas**: linters, tests de arquitectura e integración continua. Si la IA se las salta, el build falla y la IA lo corrige.

## 4. Cuando la IA no hace lo esperado

Cada fallo se convierte en una mejora del kit con un ciclo de cuatro pasos ([0015](decisions/0015-feedback-loop.md)):

1. **Capturar.** Al terminar la conversación en la que falló, usa la skill de feedback (`craft-ia-feedback`). Redacta el informe sin código ni datos del colaborador. Regístralo como issue en craft-ia con su plantilla.
2. **Clasificar.** ¿Falta la norma, es ambigua, la IA no abrió la skill, o la abrió y no la siguió? Eso dice dónde va el arreglo.
3. **Reproducir y arreglar.** Se crea un caso de prueba que reproduce el fallo, se cambia la norma o la skill hasta que pase y el caso se guarda.
4. **Publicar.** PR en craft-ia y versión nueva.

*(La skill de feedback, la plantilla de issue y los casos de prueba están por montar. Mientras tanto, apunta el fallo como issue en craft-ia con la misma información.)*

## 5. Mantener el kit

**Dónde va cada cambio:**

| Si cambias… | Tocas… |
|---|---|
| Una norma o skill común | Solo `craft-ia-core` (a partir de `core/`) |
| Cómo se hace algo en un lenguaje | Solo el plugin de ese lenguaje (a partir de `stacks/<stack>/`) |
| Una norma nueva que se comprueba con herramientas | El core y la configuración de linters de cada lenguaje que la compruebe |

Los plugins de lenguaje **no copian las normas**: las citan por su ID y solo añaden el "cómo". Todos los plugins viven en este repo, así que cualquier cambio es una sola PR.

**Añadir una norma:** nuevo fichero en `core/rules/` con la plantilla, entrada en el índice y, si cambia lo que la IA debe hacer, actualizar la skill de su categoría. Un ID nunca se reutiliza.

**Añadir un lenguaje:** copiar `stacks/_template/` a `stacks/<stack>/`, rellenarlo, publicarlo como plugin `craft-ia-<stack>` (con sus dos manifiestos) y añadirlo a los dos `marketplace.json` de la raíz.

**Decisiones:** cualquier cambio de fondo se registra en [`docs/decisions/`](decisions/README.md). Una decisión aceptada no se edita: se escribe otra que la sustituye.

*(El versionado y el gobierno del kit, es decir, quién lo mantiene y cómo se aprueban los cambios, están por decidir.)*

## Qué está probado y qué falta

| Pieza | Estado |
|---|---|
| Copilot (Rider, VS Code y CLI) y Claude Code leen el `AGENTS.md` | ✅ Probado (fase 1) |
| Usan una skill del repo sin que se lo pidan y aplican sus normas | ✅ Probado (fase 1) |
| Con el mismo modelo y la misma skill, el resultado es casi igual en todas las herramientas | ✅ Probado (fase 1) |
| Plugin activado solo en un proyecto, y que no aparece fuera | ✅ Claude Code, Copilot CLI y VS Code (fase 2) |
| Activación por repo en Copilot para JetBrains | ❌ Rider activa el plugin en todos los proyectos (fase 2, hallazgo 16) |
| Copilot ve las skills con solo `.agents/skills/`, y Claude Code no | ✅ Probado (fase 2b) |
| Plugins `craft-ia-core` y `craft-ia-<stack>` | ⬜ Por construir. Hoy existen el catálogo de normas (`core/rules/`) y un plugin de prueba |
| Skill de feedback, plantilla de issue y casos de prueba | ⬜ Por montar ([0015](decisions/0015-feedback-loop.md)) |
| Versionado y gobierno | ⬜ Por decidir |
| Gemini | ⏸️ En pausa ([0013](decisions/0013-gemini-paused.md)) |

El detalle de cada prueba está en [`pilot/results.md`](../pilot/results.md).
