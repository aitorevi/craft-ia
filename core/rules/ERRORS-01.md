---
id: ERRORS-01
title: Errors are never swallowed
level: mandatory
verification: [linter, review]
status: active
---

## Rule

A caught error is handled, propagated with context or logged. It is never ignored.

## Why

A swallowed error turns a visible failure into corrupted data or into strange behavior that shows up much later and far from its cause.

## Example

✅ Good

```
try
  save(order)
catch error
  raise OrderSaveFailed(order.id, cause: error)
```

❌ Bad

```
try
  save(order)
catch error
  // do nothing
```
