---
id: DESIGN-01
titulo: Funciones pequeñas con una sola responsabilidad
nivel: recomendada
verificacion: [linter, revision]
estado: activa
---

## Regla

Una función hace una sola cosa y trabaja a un único nivel de abstracción. Si para describirla hace falta una "y", probablemente son dos.

## Por qué

Las funciones pequeñas se entienden, se prueban y se reutilizan mejor. Si se mezclan niveles de abstracción, por ejemplo reglas de negocio con detalles de formato o de acceso a datos, hay que leerlo todo para entender una parte.

## Ejemplo

✅ Bien

```
funcion confirmarPedido(pedido)
  comprobarStock(pedido)
  reservarProductos(pedido)
  notificarConfirmacion(pedido)
```

❌ Mal

```
funcion confirmarPedido(pedido)
  para cada linea en pedido.lineas
    stock = bd.consultarStock(linea.producto)
    si stock < linea.cantidad ...
  html = "<p>Pedido " + pedido.id + " confirmado</p>"
  correo.enviar(pedido.cliente.email, html)
```
