---
id: CHANGES-01
titulo: Cambios pequeños y con un solo propósito
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Cada commit y cada PR tienen un único propósito. Los refactors van separados de los cambios de comportamiento.

## Por qué

Un cambio pequeño se revisa de verdad; uno grande se aprueba por cansancio. Separar el refactor permite comprobar que no cambia el comportamiento.

## Ejemplo

✅ Bien

```
commit 1: Extrae el cálculo de impuestos (refactor, sin cambio de comportamiento)
commit 2: Aplica el IVA reducido a los productos de alimentación
```

❌ Mal

```
commit: Cambios varios (impuestos, renombrados, arreglo de un test, formato)
```
