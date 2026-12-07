---
id: ERRORS-04
titulo: Se valida en los bordes y se falla pronto
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Los datos que entran al sistema (peticiones, ficheros, mensajes, respuestas de otros servicios) se validan en cuanto entran, y si no son válidos se rechazan ahí mismo. El dominio trabaja con datos ya válidos.

## Por qué

Validar en el borde evita repetir comprobaciones por todo el código y que un dato inválido avance hasta romper algo lejos de donde entró.

## Ejemplo

✅ Bien

```
entrada:  email = Email.crear(peticion.email)   // falla aquí si no es válido
dominio:  registrarUsuario(email)               // recibe un Email válido
```

❌ Mal

```
dominio:  registrarUsuario(texto)
            si texto no contiene "@" ...        // validación repetida dentro del dominio
```
