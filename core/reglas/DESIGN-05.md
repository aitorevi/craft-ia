---
id: DESIGN-05
titulo: Los efectos secundarios son explícitos
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Una función que parece una consulta no modifica nada. Las operaciones que cambian datos, escriben en disco, llaman a otros servicios o envían mensajes lo dicen en su nombre y se concentran en los bordes. La lógica de negocio se mantiene sin efectos secundarios siempre que se pueda, y se prefiere crear datos nuevos a modificar los existentes.

## Por qué

Un efecto oculto provoca errores difíciles de rastrear y complica los tests. La lógica sin efectos se prueba sin tener que preparar nada alrededor.

## Ejemplo

✅ Bien

```
total = calcularTotal(pedido)                 // solo calcula
pedidoConDescuento = pedido.conDescuento(10)  // devuelve uno nuevo
repositorio.guardar(pedidoConDescuento)       // el efecto se ve
```

❌ Mal

```
total = calcularTotal(pedido)   // además guarda el pedido y envía un correo
```
