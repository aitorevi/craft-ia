# Catálogo de reglas

Cada regla es un fichero `<ID>.md`, escrito en inglés, con el formato de `_template.md`.

## Identificadores

- Formato: `<CATEGORY>-<NN>`, por ejemplo `ERRORS-02`.
- Las categorías son palabras completas en inglés, sin abreviaturas, para que el ID se entienda sin consultar la tabla.
- Un ID no se reutiliza nunca. Si una regla deja de aplicarse, se marca con `status: retired` y se conserva.

## Campos

| Campo | Valores | Para qué |
|---|---|---|
| `id` | `CATEGORY-NN` | Trazabilidad en reviews, linters y métricas |
| `title` | Frase corta | Resumen de la regla |
| `level` | `mandatory` / `recommended` | Una regla `mandatory` no la sobrescribe ninguna capa |
| `verification` | `linter`, `test`, `review` | Cómo se puede comprobar. Cada pack indica cómo la comprueba en su stack. La meta es que todo lo posible acabe en `linter` o `test` |
| `status` | `active` / `retired` | Las reglas retiradas se conservan para no reutilizar su ID |

Secciones de cada regla: `Rule`, `Why`, `Example` (✅ Good / ❌ Bad) y, si hace falta, `Exceptions`.

## Cómo escribir una buena regla

- Una regla, una idea.
- Enunciado en una o dos frases, en positivo cuando se pueda.
- Comprobable: alguien, o algo, debe poder decir si se cumple o no.
- Con el porqué: la IA aplica mejor una regla cuando entiende su motivo, y las personas la discuten mejor.
- Con un ejemplo bueno y uno malo en pseudocódigo.

## Uso de los IDs

- En las reviews: "incumple ERRORS-02".
- En los packs: cada stack indica cómo aplica y verifica cada ID.
- En las capas de colaborador y repo: para sobrescribir una regla recomendada se cita su ID.

## Categorías

| Categoría | Qué cubre |
|---|---|
| `TESTING` | Qué se prueba, cómo se nombra y cómo se escribe un test |
| `ERRORS` | Cómo se modelan, se propagan y se validan los errores |
| `NAMING` | Cómo se nombra el código |
| `DESIGN` | Código limpio a pequeña escala: funciones, duplicación, simplicidad |
| `ARCHITECTURE` | Dependencias entre las partes del sistema |
| `SECURITY` | Secretos, entradas externas, datos sensibles y dependencias |
| `CHANGES` | Commits, pull requests e integración |
| `AI` | Responsabilidad, confidencialidad y forma de trabajar de los asistentes de IA |

## Índice

Las reglas **mandatory** no se pueden sobrescribir en ninguna capa.

| ID | Regla | Nivel | Verificación |
|---|---|---|---|
| [TESTING-01](TESTING-01.md) | Every behavior change comes with tests | **mandatory** | review |
| [TESTING-02](TESTING-02.md) | Test names describe behavior and condition | recommended | linter, review |
| [TESTING-03](TESTING-03.md) | Each test verifies a single behavior | recommended | review |
| [TESTING-04](TESTING-04.md) | Tests are deterministic and independent | recommended | test, review |
| [TESTING-05](TESTING-05.md) | Fixing a bug starts with a test that reproduces it | recommended | review |
| [TESTING-06](TESTING-06.md) | A test is never weakened to make it pass | **mandatory** | review |
| [ERRORS-01](ERRORS-01.md) | Errors are never swallowed | **mandatory** | linter, review |
| [ERRORS-02](ERRORS-02.md) | Expected errors are part of the contract | recommended | review |
| [ERRORS-03](ERRORS-03.md) | Errors are propagated with context | recommended | review |
| [ERRORS-04](ERRORS-04.md) | Validate at the boundaries and fail fast | recommended | review |
| [NAMING-01](NAMING-01.md) | Names use the domain language | recommended | review |
| [NAMING-02](NAMING-02.md) | Names reveal intent | recommended | review |
| [NAMING-03](NAMING-03.md) | Functions start with a verb and booleans read as questions | recommended | review |
| [NAMING-04](NAMING-04.md) | One language for the code of each repository | recommended | review |
| [DESIGN-01](DESIGN-01.md) | Small functions with a single responsibility | recommended | linter, review |
| [DESIGN-02](DESIGN-02.md) | No dead code, and comments explain why | recommended | linter, review |
| [DESIGN-03](DESIGN-03.md) | Each business rule lives in one place | recommended | review |
| [DESIGN-04](DESIGN-04.md) | The simplest thing that solves the problem | recommended | review |
| [DESIGN-05](DESIGN-05.md) | Side effects are explicit | recommended | review |
| [ARCHITECTURE-01](ARCHITECTURE-01.md) | The domain does not depend on infrastructure | recommended | test, review |
| [ARCHITECTURE-02](ARCHITECTURE-02.md) | External dependencies sit behind our own interfaces | recommended | test, review |
| [ARCHITECTURE-03](ARCHITECTURE-03.md) | The existing architecture is respected | recommended | review |
| [SECURITY-01](SECURITY-01.md) | No secrets in code or logs | **mandatory** | linter, review |
| [SECURITY-02](SECURITY-02.md) | All external input is untrusted | **mandatory** | linter, review |
| [SECURITY-03](SECURITY-03.md) | Logs and errors do not expose sensitive data | **mandatory** | review |
| [SECURITY-04](SECURITY-04.md) | No new dependencies without approval | **mandatory** | review |
| [CHANGES-01](CHANGES-01.md) | Small changes with a single purpose | recommended | review |
| [CHANGES-02](CHANGES-02.md) | Commit messages explain what and why | recommended | linter, review |
| [CHANGES-03](CHANGES-03.md) | Nothing is merged while failing | **mandatory** | test, linter |
| [CHANGES-04](CHANGES-04.md) | A pull request explains what, why and how it was tested | recommended | review |
| [AI-01](AI-01.md) | A person reviews and understands all generated code | **mandatory** | review |
| [AI-02](AI-02.md) | Only approved tools, and only permitted information | **mandatory** | review |
| [AI-03](AI-03.md) | The AI verifies its work before calling it done | recommended | review |
| [AI-04](AI-04.md) | When in doubt, the AI asks | recommended | review |
