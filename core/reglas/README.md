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
| `verificacion` | `linter`, `test`, `revision` | Cómo se comprueba hoy. La meta es que todo lo posible acabe en `linter` o `test` |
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

> Pendiente de definir.
