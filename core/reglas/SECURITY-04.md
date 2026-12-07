---
id: SECURITY-04
titulo: No se añaden dependencias sin aprobación
nivel: obligatoria
verificacion: [revision]
estado: activa
---

## Regla

Añadir una librería o un paquete nuevo requiere la aprobación explícita de una persona del equipo. Esa persona comprueba que existe, que está mantenido, que su licencia es compatible y que no hay ya algo en el proyecto que resuelva lo mismo.

## Por qué

Cada dependencia es código de terceros que se ejecuta con nuestros permisos. Los asistentes de IA pueden sugerir paquetes que no existen o con nombres casi iguales a los reales, y los atacantes aprovechan ese hueco.

## Ejemplo

✅ Bien

```
PR: "Añade una librería para leer hojas de cálculo"
  motivo, alternativas descartadas, licencia
  aprobada por: <persona del equipo>
```

❌ Mal

```
la IA añade tres paquetes nuevos para formatear una fecha
```
