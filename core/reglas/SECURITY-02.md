---
id: SECURITY-02
titulo: Toda entrada externa es no confiable
nivel: obligatoria
verificacion: [linter, revision]
estado: activa
---

## Regla

Los datos que vienen de fuera (usuarios, ficheros, otros sistemas) se validan antes de usarse. Nunca se concatenan para construir consultas, comandos, rutas o contenido que se va a mostrar: se usan parámetros o mecanismos de escape.

## Por qué

Concatenar entrada externa abre la puerta a las inyecciones, la causa más habitual de vulnerabilidades graves.

## Ejemplo

✅ Bien

```
bd.consultar("buscar clientes con nombre = ?", [nombre])
```

❌ Mal

```
bd.consultar("buscar clientes con nombre = '" + nombre + "'")
```
