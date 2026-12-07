---
id: DESIGN-03
titulo: Cada regla de negocio está en un solo sitio
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Una regla de negocio se implementa una sola vez. Dos trozos de código que se parecen pero representan reglas distintas no se unifican solo por parecerse.

## Por qué

Si una regla está repetida, cambiarla obliga a encontrar todas las copias, y basta con olvidar una para tener un error. Y unificar lo que solo se parece por casualidad acopla cosas que van a evolucionar por separado.

## Ejemplo

✅ Bien

```
politica = PoliticaDeDescuento()
precioEnTienda = politica.aplicar(cliente, importe)
precioEnApp    = politica.aplicar(cliente, importe)
```

❌ Mal

```
// en la tienda
si cliente.pedidos > 5 entonces importe * 0.9
// en la app
si cliente.pedidos >= 5 entonces importe * 0.9   // ya no coinciden
```
