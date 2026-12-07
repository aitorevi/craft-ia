# Skills del núcleo

Flujos de trabajo que la IA carga cuando la tarea lo pide: TDD, refactor seguro, revisión de cambios, commits y pull requests…

Siguen el estándar abierto [Agent Skills](https://agentskills.io): una carpeta por skill con un `SKILL.md` y, si hace falta, ejemplos y recursos.

```
skills/
└── <skill-name>/
    ├── SKILL.md
    └── examples/        # opcional
```

## Formato de `SKILL.md`

```markdown
---
name: skill-name
description: When to use it, in the words the team uses when asking for it.
---

Workflow steps…
```

- Se escribe en inglés, porque lo lee la IA.
- `name` va en minúsculas con guiones y coincide con el nombre de la carpeta.
- `description` decide cuándo se activa la skill: escríbela pensando en cómo lo pediría alguien del equipo.
- Las skills del núcleo son agnósticas. Si un paso depende del lenguaje ("ejecuta los tests"), se describe en abstracto y el pack del stack aporta el comando concreto.
- Citan las reglas por ID en lugar de repetirlas.
