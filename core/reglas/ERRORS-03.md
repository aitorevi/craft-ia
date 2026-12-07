---
id: ERRORS-03
titulo: Los errores se propagan con contexto
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Al propagar un error se añade qué se estaba intentando hacer y con qué identificadores, y se conserva la causa original. El contexto nunca incluye datos sensibles (ver SECURITY-03).

## Por qué

Un "error de conexión" a secas no dice qué operación falló ni sobre qué dato. Y si se pierde la causa original, hay que reproducir el error para entenderlo.

## Ejemplo

✅ Bien

```
propagar ErrorAlEnviarFactura(facturaId: 123, causa: errorOriginal)
```

❌ Mal

```
propagar Error("Algo ha fallado")
```
