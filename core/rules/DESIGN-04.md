---
id: DESIGN-04
title: The simplest thing that solves the problem
level: recommended
verification: [review]
status: active
---

## Rule

Implement what the task asks for, in the simplest way that works. Do not add abstractions, configuration options or "just in case" scenarios that nobody asked for.

## Why

Every abstraction has a cost in reading and maintenance. AI assistants tend to generate more code than needed, and this rule holds that back.

## Example

✅ Good

```
// task: export orders to CSV
function exportOrdersToCsv(orders)
```

❌ Bad

```
// task: export orders to CSV
interface Exporter
class ExporterFactory
class CsvExporter, JsonExporter, XmlExporter   // nobody asked for JSON or XML
```
