---
id: ERRORS-01
titulo: Los errores nunca se silencian
nivel: obligatoria
verificacion: [linter, revision]
estado: activa
---

## Regla

Un error capturado se gestiona, se propaga con contexto o se registra. Nunca se ignora.

## Por qué

Un error silenciado convierte un fallo visible en un dato corrupto o en un comportamiento extraño que aparece mucho después y lejos de su causa.

## Ejemplo

✅ Bien

```
intentar
  guardar(pedido)
capturar error
  propagar ErrorAlGuardarPedido(pedido.id, causa: error)
```

❌ Mal

```
intentar
  guardar(pedido)
capturar error
  // no hacer nada
```
