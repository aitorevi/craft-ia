---
id: ARCHITECTURE-01
titulo: El dominio no depende de la infraestructura
nivel: recomendada
verificacion: [test, revision]
estado: activa
---

## Regla

La lógica de negocio no conoce bases de datos, frameworks, protocolos de red ni interfaces de usuario. Las dependencias apuntan hacia el dominio: la infraestructura depende del dominio, nunca al revés.

## Por qué

Así el negocio se prueba sin infraestructura, y la tecnología se puede cambiar sin tocar las reglas de negocio.

## Ejemplo

✅ Bien

```
dominio/          Pedido, ConfirmarPedido, interfaz RepositorioDePedidos
infraestructura/  RepositorioDePedidosEnBD implementa RepositorioDePedidos
```

❌ Mal

```
dominio/Pedido
  importa clienteDeBaseDeDatos
  funcion guardar() -> clienteDeBaseDeDatos.insertar(...)
```

## Excepciones

Código heredado en el que no es viable a corto plazo. El código nuevo cumple la regla, y el existente se adapta cuando se toca.
