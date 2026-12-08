# craft-ia

Kit de referencia de la empresa para desarrollar software con IA.

Recoge cómo programamos (código limpio, tests, gestión de errores, arquitectura) en un formato que entienden los asistentes de IA (Copilot, Claude, Codex, Cursor, Junie…), tanto desde la CLI como desde cualquier IDE.

No depende de ningún lenguaje ni herramienta: el núcleo define **qué** acordamos y los packs de cada stack definen **cómo** se aplica.

## Por qué

Un asistente de IA genera código distinto según quién le pregunte y cómo. craft-ia busca que el resultado sea consistente entre personas, herramientas y colaboradores, combinando tres cosas:

- **Instrucciones** que la IA lee siempre: convenciones y reglas.
- **Skills** que la IA carga cuando las necesita: flujos de trabajo con ejemplos.
- **Verificación automática** (linters, tests de arquitectura, CI) para lo que no puede depender de que la IA "se porte bien".

## Capas

| Capa | Dónde vive | Qué contiene |
|---|---|---|
| 1. Núcleo | este repo, `core/` | Principios, catálogo de reglas y skills agnósticas |
| 2. Stack | este repo, `stacks/<stack>/` | Cómo se aplica cada regla en un lenguaje: formato, ejemplos y linters |
| 3. Colaborador | repo del colaborador | Convenciones propias, glosario del dominio y restricciones |
| 4. Repo | cada repositorio | Comandos, mapa de la arquitectura y particularidades |

### Precedencia

- La capa más concreta gana sobre la más general.
- **Excepción:** las reglas del núcleo con `level: mandatory` no se pueden sobrescribir.
- Si una capa sobrescribe una regla recomendada, cita su ID (por ejemplo, `Overrides TESTING-03: …`) para que quede trazado.

### Confidencialidad

Nada específico de un colaborador entra en este repo. Las capas 3 y 4 viven siempre en el repo del colaborador, a partir de las plantillas de `templates/`.

## Idioma

- Todo lo que lee la IA está en **inglés**: reglas, skills, plantillas, convenciones, ejemplos y `AGENTS.md`.
- Los nombres de ficheros y carpetas, también en inglés.
- La documentación para personas (los `README.md`, `docs/` y los resultados de la prueba) está en **español**.

## Cómo se usa

La guía completa está en [`docs/usage.md`](docs/usage.md): cómo se adopta el kit en un repo, qué hace cada persona, el día a día, qué hacer cuando la IA falla y cómo se mantiene el kit.

En resumen: craft-ia publica un plugin común (`craft-ia-core`) y uno por lenguaje (`craft-ia-<stack>`). Cada repo los activa solo para sí mismo y añade unos pocos ficheros a partir de [`templates/repository/`](templates/repository/).

## Decisiones

Las decisiones importantes del kit, con su contexto y su porqué, están en [`docs/decisions/`](docs/decisions/README.md). Antes de cambiar algo de fondo, consúltalas; si una decisión cambia, se escribe una nueva que la sustituye.

## Estructura

```
craft-ia/
├── AGENTS.md                 # instrucciones para la IA que trabaje en este repo
├── .claude-plugin/           # marketplace de plugins para Claude Code
├── .github/plugin/           # marketplace de plugins para Copilot
├── core/                     # capa 1: agnóstica
│   ├── principles.md
│   ├── rules/
│   │   ├── README.md         # formato, IDs, categorías e índice
│   │   └── _template.md
│   └── skills/
├── stacks/                   # capa 2: un pack por lenguaje
│   └── _template/
│       ├── conventions.md
│       ├── examples/
│       └── enforcement/
├── templates/                # capas 3 y 4: se copian al repo del colaborador
│   ├── collaborator/         # → .craft-ia/collaborator.md
│   └── repository/           # AGENTS.md, CLAUDE.md y los ficheros que activan los plugins
├── adapters/                 # qué lee cada herramienta y cómo se activan los plugins
├── docs/
│   ├── usage.md              # guía de uso del kit
│   └── decisions/            # decisiones y su porqué
└── pilot/                    # prueba de compatibilidad con las herramientas
    ├── README.md             # plan de la prueba
    ├── results.md            # qué está probado y qué no
    ├── setup.sh              # crea el proyecto de prueba fuera de este repo
    ├── sandbox/              # proyecto de prueba
    ├── plugin/               # plugin de prueba (fase 2)
    └── phase2/               # ficheros que activan el plugin en el proyecto (fase 2)
```

## Principios de diseño del kit

1. **Núcleo agnóstico.** El núcleo no menciona lenguajes, frameworks ni herramientas. Los ejemplos van en pseudocódigo.
2. **Reglas comprobables.** Cada regla se puede verificar, con una herramienta o en revisión. Si una máquina puede comprobarla, no se deja solo en texto.
3. **Ejemplos antes que prosa.** La IA imita mejor un buen ejemplo que una descripción.
4. **Una fuente, muchos formatos.** Los ficheros que lee cada herramienta (`AGENTS.md`, `copilot-instructions.md`…) se generan desde aquí y no se editan a mano.
5. **Breve lo que se carga siempre.** Lo que la IA lee en cada conversación debe ser corto; el detalle va en skills y documentos que se cargan bajo demanda.

## Estado

En construcción.

- [x] Estructura base y formato de reglas
- [x] Catálogo de reglas del núcleo (primera versión, por afinar)
- [x] Registro de decisiones
- [x] Guía de uso (`docs/usage.md`) y plantillas de los ficheros de cada repo
- [ ] Prueba de compatibilidad con las herramientas (`pilot/`): fases 1 y 2 completas con Copilot y Claude Code (en Rider, el plugin de Copilot se activa en todos los proyectos); fase 2b completa (Copilot lee las skills de `.agents/skills/` y Claude Code no); Gemini en pausa (decisión 0013)
- [ ] Principios
- [ ] Plugin común `craft-ia-core`: skills agnósticas a partir del catálogo
- [ ] Primer plugin de lenguaje (`craft-ia-<stack>`)
- [ ] Ciclo de mejora: skill de feedback, plantilla de issue y casos de prueba (decisión 0015)
- [ ] Skill de documentación en `craft-ia-core`, partiendo de la de Codely
- [ ] Mapa de la arquitectura del `AGENTS.md` como árbol de directorios, como hace Codely
- [ ] Gobierno: mantenimiento, propuestas de cambio y versionado
