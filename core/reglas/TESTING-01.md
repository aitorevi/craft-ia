---
id: TESTING-01
titulo: Todo cambio de comportamiento se acompaña de tests
nivel: obligatoria
verificacion: [revision]
estado: activa
---

## Regla

Si un cambio añade o modifica comportamiento, incluye tests que lo verifican. Un cambio sin tests nuevos ni modificados explica por qué no los necesita, por ejemplo un refactor que ya cubren los tests existentes.

## Por qué

Los tests son la prueba de que el comportamiento es el esperado y de que seguirá siéndolo. Con código generado por IA hacen todavía más falta: la IA escribe código plausible, no necesariamente correcto.

## Ejemplo

✅ Bien

```
cambio: aplicar descuento a clientes recurrentes
  + calcularPrecio aplica el descuento si cliente.esRecurrente()
  + test "aplica el descuento a un cliente recurrente"
  + test "no aplica descuento a un cliente nuevo"
```

❌ Mal

```
cambio: aplicar descuento a clientes recurrentes
  + calcularPrecio aplica el descuento si cliente.esRecurrente()
  (sin tests)
```

## Excepciones

Pruebas de concepto desechables que no se integran en la rama principal.
