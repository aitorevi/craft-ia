---
id: CHANGES-04
titulo: La PR explica qué, por qué y cómo se ha probado
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

La descripción de una PR dice qué cambia, por qué y cómo se ha probado, y enlaza la tarea o historia de la que viene.

## Por qué

Quien revisa necesita contexto para revisar bien. Sin él, la revisión se queda en el estilo.

## Ejemplo

✅ Bien

```
Qué: aplica el IVA reducido a los productos de alimentación.
Por qué: cambio normativo de enero (tarea #123).
Cómo se ha probado: tests del cálculo para cada tipo de producto
y prueba manual de un pedido mixto.
```

❌ Mal

```
Lo del IVA
```
