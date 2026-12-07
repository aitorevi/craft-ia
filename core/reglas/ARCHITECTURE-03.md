---
id: ARCHITECTURE-03
titulo: Se respeta la arquitectura existente
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Un cambio sigue la estructura, los patrones y las convenciones que ya tiene el repo. Cambiar la arquitectura es una decisión explícita del equipo que queda registrada, por ejemplo en un documento de decisiones, y no un efecto colateral de una tarea.

## Por qué

Mezclar estilos en un mismo repo lo hace más difícil de seguir que cualquiera de los estilos por separado. Los asistentes de IA tienden a aplicar el patrón que conocen en lugar del que usa el repo.

## Ejemplo

✅ Bien

```
// el repo organiza el código por casos de uso
casos-de-uso/ConfirmarPedido
casos-de-uso/CancelarPedido        ← nuevo, mismo patrón
```

❌ Mal

```
casos-de-uso/ConfirmarPedido
servicios/ServicioDePedidos.cancelar   ← patrón nuevo para una sola tarea
```
