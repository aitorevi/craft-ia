---
id: SECURITY-01
titulo: Ningún secreto en el código ni en los logs
nivel: obligatoria
verificacion: [linter, revision]
estado: activa
---

## Regla

Contraseñas, claves, tokens y certificados no se escriben en el código, en ficheros de configuración versionados ni en los logs. Se leen de un almacén de secretos o de la configuración del entorno.

## Por qué

Un secreto que llega al historial de versiones se considera filtrado aunque se borre después. Con la IA hay un riesgo más: lo que está en el código acaba en el contexto que se envía a la herramienta.

## Ejemplo

✅ Bien

```
claveApi = configuracion.secreto("PASARELA_PAGO_CLAVE")
```

❌ Mal

```
claveApi = "sk_live_51H8xK..."
log("Conectando con la clave " + claveApi)
```
