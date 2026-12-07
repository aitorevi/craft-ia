---
id: SECURITY-03
titulo: Los logs y errores no exponen datos sensibles
nivel: obligatoria
verificacion: [revision]
estado: activa
---

## Regla

Los logs, los mensajes de error y las trazas no incluyen datos personales, datos de pago ni secretos: se registran identificadores, no contenidos. Los errores que ve el usuario no muestran detalles internos.

## Por qué

Los logs se copian, se comparten y se guardan durante años con menos protección que la base de datos. Y los detalles internos de un error le dan pistas a un atacante.

## Ejemplo

✅ Bien

```
log("Pago rechazado", pedidoId: 123)
el usuario ve: "No se ha podido completar el pago"
```

❌ Mal

```
log("Pago rechazado", tarjeta: cliente.numeroDeTarjeta, email: cliente.email)
el usuario ve: "Error en ServicioDePago línea 87: timeout conectando a 10.0.3.4"
```
