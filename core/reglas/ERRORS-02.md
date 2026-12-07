---
id: ERRORS-02
titulo: Los errores esperados forman parte del contrato
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Se distinguen dos tipos de error:

- Los **esperados** (una validación que no se cumple, un recurso que no existe, una regla de negocio que impide la operación) se declaran en el contrato de la operación, y quien la llama está obligado a tratarlos.
- Los **inesperados** (un fallo de red, un error de programación) se propagan hasta un punto que sabe gestionarlos.

El mecanismo concreto (tipos de resultado, excepciones, códigos de error) lo decide cada pack.

## Por qué

Si un error esperado se trata como inesperado, el flujo normal del negocio queda escondido. Si un inesperado se trata como esperado, se esconde un fallo real.

## Ejemplo

✅ Bien

```
funcion confirmarPedido(pedido) -> Resultado<PedidoConfirmado, SinStock | PedidoVacio>
```

❌ Mal

```
funcion confirmarPedido(pedido) -> PedidoConfirmado
  // puede fallar por falta de stock, pero el contrato no lo dice
```
