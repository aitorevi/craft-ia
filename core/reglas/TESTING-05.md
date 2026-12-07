---
id: TESTING-05
titulo: Un error corregido empieza por un test que lo reproduce
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Antes de corregir un error se escribe un test que falla por ese error. La corrección termina cuando ese test pasa.

## Por qué

Así se comprueba que se ha entendido el error, que la corrección lo resuelve y que, si vuelve, alguien se enterará.

## Ejemplo

✅ Bien

```
1. test "no duplica el cobro al reintentar el pago"  → falla
2. se corrige reintentarPago()
3. el test pasa
```

❌ Mal

```
1. se corrige reintentarPago()
2. "lo he probado a mano y ya funciona"
```
