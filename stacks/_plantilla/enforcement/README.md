# Enforcement

Configuración que verifica las reglas sin depender de la IA: linters, formateadores y tests de arquitectura.

- Cada regla configurada indica, en un comentario, el ID que verifica.
- Los mensajes de error deben decir cómo arreglarlo: la IA los lee y se corrige sola.
- Cuando una regla pase a verificarse aquí, actualiza su campo `verificacion` en el núcleo o en el pack.
