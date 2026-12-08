# Packs por stack

Un pack traduce las reglas del núcleo a un lenguaje o stack concreto. Son opcionales: un colaborador cuyo stack no tiene pack trabaja solo con el núcleo hasta que se crea el suyo.

Para crear uno, copia `_template/` a `stacks/<stack>/` (por ejemplo `dotnet`, `java` o `typescript`).

Cada pack se publica como un plugin propio, `craft-ia-<stack>`, que los repos de ese lenguaje activan junto a `craft-ia-core` (decisión 0014). El pack no repite las normas del núcleo: las cita por su ID y solo añade cómo se aplican en su lenguaje.

## Contenido

Todo en inglés, porque lo lee la IA, salvo los `README.md`.

- `conventions.md`: cada ID del núcleo y cómo se aplica en el stack, más los comandos de compilar, testear, formatear y lint.
- `examples/`: código real y canónico que la IA debe imitar.
- `enforcement/`: configuración de linters, formateadores y tests de arquitectura que verifican las reglas.

## Reglas propias del stack

Un pack puede añadir reglas que solo tienen sentido en su lenguaje. Usan el mismo formato que las del núcleo, con el nombre del stack como prefijo del ID (por ejemplo `DOTNET-01`).
