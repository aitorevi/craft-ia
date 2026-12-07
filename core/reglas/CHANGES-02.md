---
id: CHANGES-02
titulo: El mensaje de commit explica qué y por qué
nivel: recomendada
verificacion: [linter, revision]
estado: activa
---

## Regla

El mensaje de un commit resume qué cambia y, cuando no es evidente, por qué. Sigue el formato que haya acordado el colaborador.

## Por qué

El historial es la documentación de por qué el código es como es. Un "arreglos" no le sirve a nadie dentro de seis meses.

## Ejemplo

✅ Bien

```
Reintenta el envío de facturas rechazadas por timeout

El proveedor devuelve timeouts puntuales en horas punta y las
facturas se quedaban sin enviar hasta el día siguiente.
```

❌ Mal

```
fix
cambios
wip
```
