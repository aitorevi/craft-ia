# Plantillas

Las capas 3 (colaborador) y 4 (repo) viven en el repo del colaborador, nunca en craft-ia. Estas plantillas se copian allí y se rellenan en inglés, porque las lee la IA. Los términos del dominio sin buena traducción se mantienen en el idioma del negocio y se recogen en el glosario.

- `collaborator/collaborator.md`: contexto, glosario, convenciones propias y restricciones del colaborador.
- `repository/repository.md`: comandos, mapa de la arquitectura y particularidades de un repo concreto.

Ubicación propuesta en el repo del colaborador: una carpeta `.craft-ia/` en la raíz. Se confirmará al diseñar los adaptadores y la sincronización.
