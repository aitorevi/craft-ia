---
id: TESTING-04
titulo: Los tests son deterministas e independientes
nivel: recomendada
verificacion: [test, revision]
estado: activa
---

## Regla

Un test da siempre el mismo resultado. No depende del orden de ejecución, de otros tests, de la fecha u hora actual, de valores aleatorios ni de servicios externos reales.

## Por qué

En un test que falla a veces se deja de confiar, y acaba ignorado. Las dependencias ocultas (el reloj, la red, los datos compartidos) son la causa habitual.

## Ejemplo

✅ Bien

```
reloj = relojFijo("2026-01-15 10:00")
servicio = ServicioDeFacturas(reloj)
esperar(servicio.vencimiento(factura)).es("2026-02-14")
```

❌ Mal

```
servicio = ServicioDeFacturas()          // usa la hora real
esperar(servicio.vencimiento(factura)).es(hoy() + 30 dias)
```

## Excepciones

Los tests de integración o de extremo a extremo que necesitan servicios reales. Van separados de los unitarios y marcados como tales.
