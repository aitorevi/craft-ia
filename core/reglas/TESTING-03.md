---
id: TESTING-03
titulo: Un test verifica un solo comportamiento
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Cada test comprueba un único comportamiento y separa con claridad tres partes: preparar, actuar y comprobar. Hay una sola acción por test.

## Por qué

Un test con varios comportamientos puede fallar por varias razones y no dice cuál. La estructura en tres partes permite a cualquiera, persona o IA, entender el test de un vistazo.

## Ejemplo

✅ Bien

```
test "rechaza el pedido cuando no hay stock"
  // preparar
  pedido = pedidoCon(productoSinStock())
  // actuar
  resultado = confirmarPedido(pedido)
  // comprobar
  esperar(resultado).esError(SinStock)
```

❌ Mal

```
test "pedidos"
  resultado1 = confirmarPedido(pedidoValido())
  esperar(resultado1).esCorrecto()
  resultado2 = confirmarPedido(pedidoSinStock())
  esperar(resultado2).esError()
  esperar(enviarFactura(resultado1)).esCorrecto()
```
