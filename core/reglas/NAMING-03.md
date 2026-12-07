---
id: NAMING-03
titulo: Funciones con verbo y booleanos como pregunta
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Las funciones empiezan por un verbo que dice qué hacen. Los booleanos se nombran como una pregunta que se responde con sí o no.

## Por qué

El nombre anticipa si algo actúa o pregunta, y evita confusiones como un `stock` que unas veces es una cantidad y otras un sí o un no.

## Ejemplo

✅ Bien

```
enviarFactura(factura)
estaVencida, tieneStock, puedeCancelarse
```

❌ Mal

```
factura(factura)
vencida, stock, cancelar      // usados como booleanos
```
