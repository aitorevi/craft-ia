---
id: NAMING-03
title: Functions start with a verb and booleans read as questions
level: recommended
verification: [review]
status: active
---

## Rule

Function names start with a verb that says what they do. Booleans are named as a question that is answered with yes or no.

## Why

The name tells you whether something acts or asks, and avoids confusion such as a `stock` that is sometimes a quantity and sometimes a yes or no.

## Example

✅ Good

```
sendInvoice(invoice)
isOverdue, hasStock, canBeCancelled
```

❌ Bad

```
invoice(invoice)
overdue, stock, cancel        // used as booleans
```
