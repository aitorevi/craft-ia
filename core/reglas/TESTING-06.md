---
id: TESTING-06
titulo: Un test no se debilita para que pase
nivel: obligatoria
verificacion: [revision]
estado: activa
---

## Regla

Un test no se borra, no se desactiva ni se rebaja para que pase. Si el comportamiento esperado ha cambiado de verdad, el test se modifica de forma explícita y el motivo se explica en el commit o en la PR.

## Por qué

Un test en rojo es información, y hacerlo pasar quitándole exigencia esconde el problema. Es una tentación habitual de los asistentes de IA cuando no consiguen arreglar el código.

## Ejemplo

✅ Bien

```
test "aplica el descuento a clientes recurrentes" → falla
→ se corrige calcularPrecio()
```

❌ Mal

```
test "aplica el descuento a clientes recurrentes" → falla
→ se marca el test como ignorado
→ o se cambia esperar(precio).es(90) por esperar(precio).noEsNulo()
```
