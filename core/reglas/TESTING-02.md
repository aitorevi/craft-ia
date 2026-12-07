---
id: TESTING-02
titulo: El nombre del test describe comportamiento y condición
nivel: recomendada
verificacion: [linter, revision]
estado: activa
---

## Regla

El nombre de un test dice qué comportamiento se espera y en qué condición, en lenguaje del dominio. No nombra el método que se prueba ni detalles técnicos. El formato concreto (separadores, prefijos) lo fija cada pack.

## Por qué

Cuando un test falla, su nombre es lo primero que se lee: debe explicar qué ha dejado de funcionar sin abrir el código. Además, los nombres de los tests son la documentación viva del comportamiento.

## Ejemplo

✅ Bien

```
test "rechaza el pedido cuando no hay stock"
test "aplica el descuento a clientes recurrentes"
```

❌ Mal

```
test "testConfirmar"
test "calcularPrecio devuelve valor"
test "test2"
```
