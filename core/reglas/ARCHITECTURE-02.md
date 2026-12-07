---
id: ARCHITECTURE-02
titulo: Las dependencias externas se aíslan detrás de interfaces propias
nivel: recomendada
verificacion: [test, revision]
estado: activa
---

## Regla

Los servicios externos, las librerías de terceros y las APIs de otros sistemas se usan a través de una interfaz definida por nosotros, con nombres del dominio. Los tipos del tercero no salen de su adaptador.

## Por qué

Un cambio en el tercero solo afecta a su adaptador, y en los tests se puede sustituir por una versión controlada.

## Ejemplo

✅ Bien

```
interfaz PasarelaDePago
  cobrar(importe, tarjeta) -> Resultado<Cobro, CobroRechazado>

adaptador PasarelaDePagoProveedorX implementa PasarelaDePago
```

❌ Mal

```
// dentro del caso de uso
respuesta = sdkProveedorX.createCharge({ amount_cents: ... })
si respuesta.status == "declined" ...
```
