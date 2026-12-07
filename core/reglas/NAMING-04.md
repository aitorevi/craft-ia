---
id: NAMING-04
titulo: Un solo idioma en el código de cada repo
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Cada repo usa un único idioma para los nombres del código, el que acuerde el colaborador. Los términos del dominio sin una buena traducción se mantienen en el idioma del negocio y se recogen en el glosario.

## Por qué

Mezclar idiomas obliga a recordar en qué idioma está cada cosa y crea duplicados, como `cliente` y `customer` para lo mismo.

## Ejemplo

✅ Bien

```
// repo en inglés
customer.placeOrder(cart)
```

❌ Mal

```
// repo en inglés
customer.realizarPedido(carrito)
```
