---
id: CHANGES-03
titulo: Nada se integra en rojo
nivel: obligatoria
verificacion: [test, linter]
estado: activa
---

## Regla

Antes de integrar un cambio en la rama principal, el código compila, todos los tests pasan y el análisis estático no da errores. Lo comprueba la integración continua, no la buena fe.

## Por qué

Una rama principal en rojo bloquea a todo el equipo y esconde los fallos nuevos detrás del que ya había.

## Ejemplo

✅ Bien

```
PR → integración continua: compila ✔ tests ✔ análisis ✔ → se integra
```

❌ Mal

```
PR → tests ✘ → "falla por algo que no es mío, lo integro igual"
```
