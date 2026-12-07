---
id: DESIGN-04
titulo: Lo mínimo para resolver el problema
nivel: recomendada
verificacion: [revision]
estado: activa
---

## Regla

Se implementa lo que pide la tarea, de la forma más sencilla que funcione. No se añaden abstracciones, opciones de configuración ni casos "por si acaso" que nadie ha pedido.

## Por qué

Cada abstracción cuesta al leer y al mantener. Los asistentes de IA tienden a generar más código del necesario, y esta regla lo frena.

## Ejemplo

✅ Bien

```
// tarea: exportar los pedidos a CSV
funcion exportarPedidosCsv(pedidos)
```

❌ Mal

```
// tarea: exportar los pedidos a CSV
interfaz Exportador
clase FabricaDeExportadores
clase ExportadorCsv, ExportadorJson, ExportadorXml   // nadie ha pedido JSON ni XML
```
