# Catálogo de reglas

Cada regla es un fichero `<ID>.md` con el formato de `_plantilla.md`.

## Identificadores

- Formato: `<CATEGORY>-<NN>`, por ejemplo `ERRORS-02`.
- Las categorías son palabras completas en inglés, sin abreviaturas, para que el ID se entienda sin consultar la tabla.
- Un ID no se reutiliza nunca. Si una regla deja de aplicarse, se marca con `estado: retirada` y se conserva.

## Campos

| Campo | Valores | Para qué |
|---|---|---|
| `id` | `CATEGORY-NN` | Trazabilidad en reviews, linters y métricas |
| `titulo` | Frase corta | Resumen de la regla |
| `nivel` | `obligatoria` / `recomendada` | Una regla obligatoria no la sobrescribe ninguna capa |
| `verificacion` | `linter`, `test`, `revision` | Cómo se puede comprobar. Cada pack indica cómo la comprueba en su stack. La meta es que todo lo posible acabe en `linter` o `test` |
| `estado` | `activa` / `retirada` | Las reglas retiradas se conservan para no reutilizar su ID |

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
| `CHANGES` | Commits, PRs e integración |
| `AI` | Responsabilidad, confidencialidad y forma de trabajar de los asistentes de IA |

## Índice

Las reglas **obligatorias** no se pueden sobrescribir en ninguna capa.

| ID | Regla | Nivel | Verificación |
|---|---|---|---|
| [TESTING-01](TESTING-01.md) | Todo cambio de comportamiento se acompaña de tests | **obligatoria** | revisión |
| [TESTING-02](TESTING-02.md) | El nombre del test describe comportamiento y condición | recomendada | linter, revisión |
| [TESTING-03](TESTING-03.md) | Un test verifica un solo comportamiento | recomendada | revisión |
| [TESTING-04](TESTING-04.md) | Los tests son deterministas e independientes | recomendada | test, revisión |
| [TESTING-05](TESTING-05.md) | Un error corregido empieza por un test que lo reproduce | recomendada | revisión |
| [TESTING-06](TESTING-06.md) | Un test no se debilita para que pase | **obligatoria** | revisión |
| [ERRORS-01](ERRORS-01.md) | Los errores nunca se silencian | **obligatoria** | linter, revisión |
| [ERRORS-02](ERRORS-02.md) | Los errores esperados forman parte del contrato | recomendada | revisión |
| [ERRORS-03](ERRORS-03.md) | Los errores se propagan con contexto | recomendada | revisión |
| [ERRORS-04](ERRORS-04.md) | Se valida en los bordes y se falla pronto | recomendada | revisión |
| [NAMING-01](NAMING-01.md) | Los nombres usan el lenguaje del dominio | recomendada | revisión |
| [NAMING-02](NAMING-02.md) | Los nombres revelan la intención | recomendada | revisión |
| [NAMING-03](NAMING-03.md) | Funciones con verbo y booleanos como pregunta | recomendada | revisión |
| [NAMING-04](NAMING-04.md) | Un solo idioma en el código de cada repo | recomendada | revisión |
| [DESIGN-01](DESIGN-01.md) | Funciones pequeñas con una sola responsabilidad | recomendada | linter, revisión |
| [DESIGN-02](DESIGN-02.md) | Sin código muerto; los comentarios explican el porqué | recomendada | linter, revisión |
| [DESIGN-03](DESIGN-03.md) | Cada regla de negocio está en un solo sitio | recomendada | revisión |
| [DESIGN-04](DESIGN-04.md) | Lo mínimo para resolver el problema | recomendada | revisión |
| [DESIGN-05](DESIGN-05.md) | Los efectos secundarios son explícitos | recomendada | revisión |
| [ARCHITECTURE-01](ARCHITECTURE-01.md) | El dominio no depende de la infraestructura | recomendada | test, revisión |
| [ARCHITECTURE-02](ARCHITECTURE-02.md) | Las dependencias externas se aíslan detrás de interfaces propias | recomendada | test, revisión |
| [ARCHITECTURE-03](ARCHITECTURE-03.md) | Se respeta la arquitectura existente | recomendada | revisión |
| [SECURITY-01](SECURITY-01.md) | Ningún secreto en el código ni en los logs | **obligatoria** | linter, revisión |
| [SECURITY-02](SECURITY-02.md) | Toda entrada externa es no confiable | **obligatoria** | linter, revisión |
| [SECURITY-03](SECURITY-03.md) | Los logs y errores no exponen datos sensibles | **obligatoria** | revisión |
| [SECURITY-04](SECURITY-04.md) | No se añaden dependencias sin aprobación | **obligatoria** | revisión |
| [CHANGES-01](CHANGES-01.md) | Cambios pequeños y con un solo propósito | recomendada | revisión |
| [CHANGES-02](CHANGES-02.md) | El mensaje de commit explica qué y por qué | recomendada | linter, revisión |
| [CHANGES-03](CHANGES-03.md) | Nada se integra en rojo | **obligatoria** | test, linter |
| [CHANGES-04](CHANGES-04.md) | La PR explica qué, por qué y cómo se ha probado | recomendada | revisión |
| [AI-01](AI-01.md) | Una persona revisa y entiende todo el código generado | **obligatoria** | revisión |
| [AI-02](AI-02.md) | Solo herramientas aprobadas y solo información permitida | **obligatoria** | revisión |
| [AI-03](AI-03.md) | La IA verifica su trabajo antes de darlo por terminado | recomendada | revisión |
| [AI-04](AI-04.md) | Ante la duda, la IA pregunta | recomendada | revisión |
