# Catálogo de reglas

Cada regla es un fichero `<ID>.md` con el formato de `_plantilla.md`.

## Identificadores

- Formato: `<CATEGORÍA>-<NN>`, por ejemplo `ERR-02`.
- Un ID no se reutiliza nunca. Si una regla deja de aplicarse, se marca con `estado: retirada` y se conserva.

## Campos

| Campo | Valores | Para qué |
|---|---|---|
| `id` | `CAT-NN` | Trazabilidad en reviews, linters y métricas |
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

- En las reviews: "incumple ERR-02".
- En los packs: cada stack indica cómo aplica y verifica cada ID.
- En las capas de colaborador y repo: para sobrescribir una regla recomendada se cita su ID.

## Categorías

| Prefijo | Categoría | Qué cubre |
|---|---|---|
| `TEST` | Tests | Qué se prueba, cómo se nombra y cómo se escribe un test |
| `ERR` | Errores | Cómo se modelan, se propagan y se validan los errores |
| `NOM` | Nombres | Cómo se nombra el código |
| `DIS` | Diseño | Código limpio a pequeña escala: funciones, duplicación, simplicidad |
| `ARQ` | Arquitectura | Dependencias entre las partes del sistema |
| `SEG` | Seguridad | Secretos, entradas externas, datos sensibles y dependencias |
| `CAM` | Cambios | Commits, PRs e integración |
| `IA` | Trabajo con IA | Responsabilidad, confidencialidad y forma de trabajar de los asistentes |

## Índice

Las reglas **obligatorias** no se pueden sobrescribir en ninguna capa.

| ID | Regla | Nivel | Verificación |
|---|---|---|---|
| [TEST-01](TEST-01.md) | Todo cambio de comportamiento se acompaña de tests | **obligatoria** | revisión |
| [TEST-02](TEST-02.md) | El nombre del test describe comportamiento y condición | recomendada | linter, revisión |
| [TEST-03](TEST-03.md) | Un test verifica un solo comportamiento | recomendada | revisión |
| [TEST-04](TEST-04.md) | Los tests son deterministas e independientes | recomendada | test, revisión |
| [TEST-05](TEST-05.md) | Un error corregido empieza por un test que lo reproduce | recomendada | revisión |
| [TEST-06](TEST-06.md) | Un test no se debilita para que pase | **obligatoria** | revisión |
| [ERR-01](ERR-01.md) | Los errores nunca se silencian | **obligatoria** | linter, revisión |
| [ERR-02](ERR-02.md) | Los errores esperados forman parte del contrato | recomendada | revisión |
| [ERR-03](ERR-03.md) | Los errores se propagan con contexto | recomendada | revisión |
| [ERR-04](ERR-04.md) | Se valida en los bordes y se falla pronto | recomendada | revisión |
| [NOM-01](NOM-01.md) | Los nombres usan el lenguaje del dominio | recomendada | revisión |
| [NOM-02](NOM-02.md) | Los nombres revelan la intención | recomendada | revisión |
| [NOM-03](NOM-03.md) | Funciones con verbo y booleanos como pregunta | recomendada | revisión |
| [NOM-04](NOM-04.md) | Un solo idioma en el código de cada repo | recomendada | revisión |
| [DIS-01](DIS-01.md) | Funciones pequeñas con una sola responsabilidad | recomendada | linter, revisión |
| [DIS-02](DIS-02.md) | Sin código muerto; los comentarios explican el porqué | recomendada | linter, revisión |
| [DIS-03](DIS-03.md) | Cada regla de negocio está en un solo sitio | recomendada | revisión |
| [DIS-04](DIS-04.md) | Lo mínimo para resolver el problema | recomendada | revisión |
| [DIS-05](DIS-05.md) | Los efectos secundarios son explícitos | recomendada | revisión |
| [ARQ-01](ARQ-01.md) | El dominio no depende de la infraestructura | recomendada | test, revisión |
| [ARQ-02](ARQ-02.md) | Las dependencias externas se aíslan detrás de interfaces propias | recomendada | test, revisión |
| [ARQ-03](ARQ-03.md) | Se respeta la arquitectura existente | recomendada | revisión |
| [SEG-01](SEG-01.md) | Ningún secreto en el código ni en los logs | **obligatoria** | linter, revisión |
| [SEG-02](SEG-02.md) | Toda entrada externa es no confiable | **obligatoria** | linter, revisión |
| [SEG-03](SEG-03.md) | Los logs y errores no exponen datos sensibles | **obligatoria** | revisión |
| [SEG-04](SEG-04.md) | No se añaden dependencias sin aprobación | **obligatoria** | revisión |
| [CAM-01](CAM-01.md) | Cambios pequeños y con un solo propósito | recomendada | revisión |
| [CAM-02](CAM-02.md) | El mensaje de commit explica qué y por qué | recomendada | linter, revisión |
| [CAM-03](CAM-03.md) | Nada se integra en rojo | **obligatoria** | test, linter |
| [CAM-04](CAM-04.md) | La PR explica qué, por qué y cómo se ha probado | recomendada | revisión |
| [IA-01](IA-01.md) | Una persona revisa y entiende todo el código generado | **obligatoria** | revisión |
| [IA-02](IA-02.md) | Solo herramientas aprobadas y solo información permitida | **obligatoria** | revisión |
| [IA-03](IA-03.md) | La IA verifica su trabajo antes de darlo por terminado | recomendada | revisión |
| [IA-04](IA-04.md) | Ante la duda, la IA pregunta | recomendada | revisión |
