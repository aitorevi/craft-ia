---
id: NAMING-02
titulo: Los nombres revelan la intención
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Un nombre dice qué es o qué hace sin necesidad de leer su implementación. Sin abreviaturas, sin letras sueltas (salvo en bucles muy cortos) y sin palabras genéricas que no dicen nada, como gestor, util, helper, datos o info.

## Por qué

El código se lee muchas más veces de las que se escribe. Un buen nombre ahorra comentarios y evita malas interpretaciones.

## Ejemplo

✅ Bien

```
diasHastaVencimiento = calcularDiasHastaVencimiento(factura)
```

❌ Mal

```
d = calc(f)
FacturaHelper.procesar(datos)
```
