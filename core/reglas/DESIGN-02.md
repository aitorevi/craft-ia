---
id: DESIGN-02
titulo: Sin código muerto; los comentarios explican el porqué
nivel: recomendada
verificacion: [linter, revision]
estado: activa
---

## Regla

No se deja código comentado ni código que nunca se ejecuta: el historial de versiones ya lo guarda. Los comentarios explican por qué se hace algo, no qué hace el código. Si hace falta explicar el qué, se mejoran los nombres.

## Por qué

El código comentado genera dudas: ¿se usa?, ¿se puede borrar? Y los comentarios que repiten el código envejecen mal y acaban diciendo algo distinto de lo que hace.

## Ejemplo

✅ Bien

```
// El proveedor rechaza lotes de más de 100 facturas
para cada lote en dividir(facturas, 100)
  enviar(lote)
```

❌ Mal

```
// recorre las facturas y las envía
para cada lote en dividir(facturas, 100)
  enviar(lote)
// enviarTodas(facturas)
```
