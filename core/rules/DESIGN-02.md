---
id: DESIGN-02
title: No dead code, and comments explain why
level: recommended
verification: [linter, review]
status: active
---

## Rule

Do not leave commented-out code or code that never runs: version history already keeps it. Comments explain why something is done, not what the code does. If the what needs explaining, improve the names instead.

## Why

Commented-out code raises doubts: is it used? can it be deleted? And comments that repeat the code age badly and end up saying something different from what the code does.

## Example

✅ Good

```
// The provider rejects batches of more than 100 invoices
for each batch in split(invoices, 100)
  send(batch)
```

❌ Bad

```
// loops over the invoices and sends them
for each batch in split(invoices, 100)
  send(batch)
// sendAll(invoices)
```
