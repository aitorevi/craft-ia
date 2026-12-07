---
id: NAMING-01
titulo: Los nombres usan el lenguaje del dominio
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Clases, funciones y variables usan los términos del negocio, recogidos en el glosario del colaborador. Un mismo concepto tiene un único nombre en todo el código, y es el que usa el negocio.

## Por qué

Si el código y el negocio hablan igual, los requisitos se entienden sin traducir y los malentendidos se detectan antes. A la IA, el glosario le evita inventar sinónimos.

## Ejemplo

✅ Bien

```
// el negocio habla de "albarán"
albaran = generarAlbaran(pedido)
```

❌ Mal

```
doc = crearDocEntrega(pedido)
// y en otras partes del código: notaEntrega, entrega, albaran2
```
